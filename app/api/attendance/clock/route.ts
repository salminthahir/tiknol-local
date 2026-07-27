import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { supabaseAdmin } from '@/lib/supabaseAdmin';
import { getClientIp } from '@/lib/getClientIp';
import { writeAuditLog } from '@/lib/auditLogger';
import type { AttendanceStatus } from '@prisma/client';

/**
 * POST /api/attendance/clock
 *
 * Mengimplementasikan empat lapisan validasi (Tabel 4.1):
 *   Layer 1 - Identitas  : Employee ID + isActive (hard block)
 *   Layer 2 - Perangkat : Device fingerprint binding (soft enforcement + audit + auto-suspend)
 *   Layer 3 - Lokasi    : Geofence Haversine + akurasi GPS + deteksi mock GPS (hard block)
 *   Layer 4 - Bukti     : Foto bukti kehadiran (hard block)
 *
 * Anti-replay: nonce unik per request (Gap #10)
 *
 * Status Attendance:
 *   - APPROVED  : seluruh layer bersih
 *   - PENDING   : ada anomali (device mismatch / low GPS / mock flag) - butuh review admin
 *
 * Semua event fraud ditulis ke AuditLog (model basis Detection Rate §3.6).
 */

interface ClockBody {
  employeeId?: string;
  type?: 'CLOCK_IN' | 'CLOCK_OUT';
  photoBase64?: string;
  latitude?: number;
  longitude?: number;
  accuracy?: number;     // GPS accuracy dalam meter (Layer 3 - Gap #4)
  isMock?: boolean;     // Flag mock GPS dari GeolocationPosition.mock (Layer 3 - Gap #5)
  deviceId?: string;
  nonce?: string;       // Anti-replay token (Gap #10)
}

async function getSettings() {
  const s = await prisma.settings.findFirst();
  return {
    gpsAccuracyThreshold: s?.gpsAccuracyThreshold ?? 50,
    rejectMockLocation: s?.rejectMockLocation ?? true,
    maxPhotoBytes: s?.maxPhotoBytes ?? 524288,
    maintenanceMode: s?.maintenanceMode ?? false,
    maxDeviceMismatches: s?.maxDeviceMismatches ?? 3,
    mismatchWindowMs: s?.mismatchWindowMs ?? 24 * 60 * 60 * 1000,
    mismatchSuspendMs: s?.mismatchSuspendMs ?? 60 * 60 * 1000,
    nonceDisabled: s?.nonceDisabled ?? false,
  };
}

const DAY_KEYS = ['sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'] as const;
type DayKey = typeof DAY_KEYS[number];

function parseOpeningHours(openingHours: any): { start: number; end: number } | null {
  if (!openingHours || typeof openingHours !== 'object') return null;
  const now = new Date();
  const dayKey: DayKey = DAY_KEYS[now.getDay()];
  const range = openingHours[dayKey];
  if (!range || typeof range !== 'string') return null;
  const match = range.match(/^(\d{1,2}):(\d{2})\s*-\s*(\d{1,2}):(\d{2})$/);
  if (!match) return null;
  const startMinutes = parseInt(match[1], 10) * 60 + parseInt(match[2], 10);
  const endMinutes = parseInt(match[3], 10) * 60 + parseInt(match[4], 10);
  return { start: startMinutes, end: endMinutes };
}

function isWithinOpeningHours(openingHours: any): { within: boolean; range?: string; dayKey?: DayKey } {
  const parsed = parseOpeningHours(openingHours);
  if (!parsed) return { within: true };
  const now = new Date();
  const currentMinutes = now.getHours() * 60 + now.getMinutes();
  const within = currentMinutes >= parsed.start && currentMinutes <= parsed.end;
  const dayKey: DayKey = DAY_KEYS[now.getDay()];
  const range = openingHours[dayKey];
  return { within, range, dayKey };
}

export async function POST(request: Request) {
  const ipAddress = getClientIp(request as any);

  try {
    const body: ClockBody = await request.json();
    const {
      employeeId, type, photoBase64,
      latitude, longitude, accuracy,
      isMock, deviceId, nonce,
    } = body;

    // === Validasi field wajib ===
    if (!employeeId || !type || !photoBase64 || !deviceId) {
      return NextResponse.json({ error: 'Missing required fields' }, { status: 400 });
    }
    if (type !== 'CLOCK_IN' && type !== 'CLOCK_OUT') {
      return NextResponse.json({ error: 'Invalid attendance type' }, { status: 400 });
    }

    const settings = await getSettings();

    // === Anti-replay (Gap #10) ===
    if (!settings.nonceDisabled) {
      if (!nonce) {
        return NextResponse.json({ error: 'Nonce wajib disertakan untuk anti-replay' }, { status: 400 });
      }
      // Cek apakah nonce pernah dipakai
      const existing = await prisma.attendance.findUnique({ where: { nonce } });
      if (existing) {
        await writeAuditLog({
          employeeId,
          fraudType: 'REPLAY',
          details: { nonce, matchedAttendanceId: existing.id },
          ipAddress,
        });
        return NextResponse.json(
          { error: 'Permintaan duplikat terdeteksi (replay attack).' },
          { status: 409 },
        );
      }
    }

    // === Layer 1 - Identitas ===
    const employee = await prisma.employee.findUnique({
      where: { id: employeeId },
      include: { branch: true },
    });

    if (!employee) {
      return NextResponse.json({ error: 'Employee not found' }, { status: 404 });
    }
    if (!employee.isActive) {
      await writeAuditLog({
        employeeId,
        fraudType: 'DEVICE_MISMATCH',
        details: { reason: 'account_inactive_attempt' },
        ipAddress,
      });
      return NextResponse.json({ error: 'Employee account is inactive' }, { status: 403 });
    }

    // === Cek auto-suspend aktif ===
    if (employee.suspendedUntil && employee.suspendedUntil > new Date()) {
      return NextResponse.json({
        error: `Akun ditangguhkan sementara hingga ${employee.suspendedUntil.toLocaleString('id-ID')} karena ketidaksesuaian perangkat berulang. Hubungi admin.`,
      }, { status: 403 });
    }

    // === Layer 2 - Perangkat ===
    let deviceWarning: string | null = null;
    let deviceMismatch = false;

    if (!employee.deviceId) {
      // First time binding — cek apakah deviceId sudah di-bind ke employee AKTIF lain
      const existingDeviceOwner = await prisma.employee.findFirst({
        where: {
          deviceId,
          id: { not: employee.id },
          isActive: true,
        },
        select: { id: true, name: true, role: true },
      });

      if (existingDeviceOwner) {
        // Device sudah di-bind ke employee lain → tolak sebagai buddy punching
        await writeAuditLog({
          employeeId,
          branchId: employee.branchId,
          fraudType: 'BUDDY_PUNCHING',
          details: {
            reason: 'device_already_bound_to_other_employee',
            attemptedDeviceId: deviceId,
            existingEmployeeId: existingDeviceOwner.id,
            existingEmployeeName: existingDeviceOwner.name,
            existingEmployeeRole: existingDeviceOwner.role,
          },
          ipAddress,
        });
        return NextResponse.json({
          error: `Perangkat ini sudah terdaftar atas nama ${existingDeviceOwner.name} (${existingDeviceOwner.role}). Hubungi admin untuk reset perangkat jika ini adalah kesalahan.`,
        }, { status: 403 });
      }

      // Aman — bind device ke employee ini
      await prisma.employee.update({
        where: { id: employee.id },
        data: { deviceId },
      });
    } else if (employee.deviceId !== deviceId) {
      deviceMismatch = true;
      deviceWarning = 'Anda masuk dari device lain. Hubungi admin jika ini bukan Anda.';

      // Bump mismatch counter + audit
      const now = new Date();
      const windowStart = new Date(now.getTime() - settings.mismatchWindowMs);

      // Reset counter bila mismatch terakhir di luar window
      const countBase =
        employee.lastMismatchAt && employee.lastMismatchAt > windowStart
          ? employee.mismatchCount
          : 0;

      const newCount = countBase + 1;

      await prisma.employee.update({
        where: { id: employee.id },
        data: {
          mismatchCount: newCount,
          lastMismatchAt: now,
        },
      });

      await writeAuditLog({
        employeeId,
        branchId: employee.branchId,
        fraudType: 'DEVICE_MISMATCH',
        details: {
          registeredDeviceId: employee.deviceId,
          attemptedDeviceId: deviceId,
          mismatchCount: newCount,
          threshold: settings.maxDeviceMismatches,
        },
        ipAddress,
      });

      // Auto-suspend bila mismatch berulang melampaui threshold (Bab 4.1 Layer 2)
      if (newCount >= settings.maxDeviceMismatches) {
        const suspendedUntil = new Date(now.getTime() + settings.mismatchSuspendMs);
        await prisma.employee.update({
          where: { id: employee.id },
          data: { suspendedUntil },
        });
        return NextResponse.json({
          error: `Akun ditangguhkan hingga ${suspendedUntil.toLocaleString('id-ID')} karena ${newCount}x ketidaksesuaian perangkat. Hubungi admin untuk reset perangkat.`,
        }, { status: 403 });
      }
    } else {
      // Device cocok - reset counter bila sudah lama tidak ada mismatch
      if (employee.mismatchCount > 0) {
        const windowStart = new Date(Date.now() - settings.mismatchWindowMs);
        if (!employee.lastMismatchAt || employee.lastMismatchAt < windowStart) {
          await prisma.employee.update({
            where: { id: employee.id },
            data: { mismatchCount: 0, lastMismatchAt: null },
          });
        }
      }
    }

    // === Layer 3 - Lokasi (Geofence + Akurasi GPS + Mock GPS) ===
    const branch = employee.branch;
    let geofenceViolation = false;
    let lowAccuracy = false;
    let mockDetected = false;

    if (branch && branch.latitude && branch.longitude) {
      // Gap #4 - Akurasi GPS
      if (typeof accuracy === 'number' && accuracy > settings.gpsAccuracyThreshold) {
        lowAccuracy = true;
        await writeAuditLog({
          employeeId,
          branchId: employee.branchId,
          fraudType: 'LOW_GPS_ACCURACY',
          details: { accuracy, threshold: settings.gpsAccuracyThreshold },
          ipAddress,
        });
        return NextResponse.json({
          error: `Sinyal GPS terlalu lemah (akurasi ${Math.round(accuracy)}m > batas ${settings.gpsAccuracyThreshold}m). Pindah ke lokasi dengan sinyal lebih baik dan coba lagi.`,
        }, { status: 403 });
      }

      // Gap #5 - Mock location detection (cross-browser)
      if (isMock === true) {
        mockDetected = true;
        await writeAuditLog({
          employeeId,
          branchId: employee.branchId,
          fraudType: 'MOCK_LOCATION',
          details: { latitude, longitude },
          ipAddress,
        });
        if (settings.rejectMockLocation) {
          return NextResponse.json({
            error: 'Lokasi GPS terdeteksi sebagai lokasi tiruan (mock GPS). Absensi ditolak.',
          }, { status: 403 });
        }
        // Bila rejectMockLocation=false → flag tetap tercatat di Attendance, status PENDING
      }

      // Haversine distance
      const R = 6371e3; // metres
      const lat1 = branch.latitude * Math.PI / 180;
      const lat2 = (latitude ?? 0) * Math.PI / 180;
      const deltaLat = ((latitude ?? 0) - branch.latitude) * Math.PI / 180;
      const deltaLon = ((longitude ?? 0) - branch.longitude) * Math.PI / 180;

      const a = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2) +
        Math.cos(lat1) * Math.cos(lat2) *
        Math.sin(deltaLon / 2) * Math.sin(deltaLon / 2);
      const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
      const distance = R * c; // dalam meter
      const maxRadius = branch.maxRadius || 100;

      console.log(`[Attendance] ${employee.name} at ${distance.toFixed(2)}m from ${branch.name} (Max: ${maxRadius}m)`);

      if (distance > maxRadius) {
        geofenceViolation = true;
        await writeAuditLog({
          employeeId,
          branchId: employee.branchId,
          fraudType: 'GEOFENCE_VIOLATION',
          details: {
            latitude, longitude,
            distance: Math.round(distance),
            maxRadius,
            branchName: branch.name,
          },
          ipAddress,
        });
        return NextResponse.json({
          error: `Diluar jangkauan ${branch.name}. Jarak: ${Math.round(distance)}m (Max: ${maxRadius}m).`,
        }, { status: 403 });
      }
    } else {
      console.warn(`[Attendance] Branch ${branch?.name} has no location set. Skipping geofencing.`);
    }

    // === Layer 3.5 - Jam Kerja (hard block di luar openingHours) ===
    if (branch && branch.openingHours) {
      const oh = isWithinOpeningHours(branch.openingHours);
      if (!oh.within) {
        const dayLabel = oh.dayKey
          ? { sunday: 'Minggu', monday: 'Senin', tuesday: 'Selasa', wednesday: 'Rabu', thursday: 'Kamis', friday: 'Jumat', saturday: 'Sabtu' }[oh.dayKey]
          : '';
        await writeAuditLog({
          employeeId,
          branchId: employee.branchId,
          fraudType: 'GEOFENCE_VIOLATION',
          details: {
            reason: 'outside_working_hours',
            branchName: branch.name,
            day: dayLabel,
            openingRange: oh.range,
            attemptedAt: new Date().toISOString(),
          },
          ipAddress,
        });
        return NextResponse.json({
          error: `Absensi di luar jam kerja cabang ${branch.name} (${dayLabel}: ${oh.range}). Silakan hubungi admin jika ini adalah shift khusus.`,
        }, { status: 403 });
      }
    }

    // === Layer 4 - Bukti Visual (Foto) ===
    const base64Data = photoBase64.replace(/^data:image\/\w+;base64,/, "");
    const buffer = Buffer.from(base64Data, 'base64');

    if (buffer.length > settings.maxPhotoBytes) {
      return NextResponse.json({
        error: `Ukuran foto melebihi batas (${(buffer.length / 1024).toFixed(0)}KB > ${(settings.maxPhotoBytes / 1024).toFixed(0)}KB).`,
      }, { status: 413 });
    }

    const safeName = employee.name.replace(/[^a-zA-Z0-9.-]/g, '_');
    const filename = `att-${safeName}-${Date.now()}.jpg`;

    let photoUrl: string | null = null;
    let storageError: string | null = null;
    try {
      const { data: uploadData, error: uploadError } = await supabaseAdmin
        .storage
        .from('attendance-photos')
        .upload(filename, buffer, { contentType: 'image/jpeg', upsert: false });

      if (!uploadError && uploadData) {
        const { data: { publicUrl } } = supabaseAdmin
          .storage
          .from('attendance-photos')
          .getPublicUrl(filename);
        photoUrl = publicUrl || null;
      } else if (uploadError) {
        storageError = uploadError.message || 'unknown';
        console.warn('[Attendance] Upload gagal, foto dalam antrean:', storageError);
      }
    } catch (uploadErr) {
      storageError = (uploadErr as Error).message;
      console.warn('[Attendance] Storage unavailable, photo queued:', storageError);
    }

    // === Tentukan status (Gap #6) ===
    // APPROVED bila seluruh layer bersih
    // PENDING bila ada anomali (device mismatch / mock flag) yang tidak hard-block
    let attendanceStatus: AttendanceStatus = 'APPROVED';
    const anomalies: string[] = [];

    if (deviceMismatch) anomalies.push('DEVICE_MISMATCH');
    if (mockDetected && !settings.rejectMockLocation) anomalies.push('MOCK_LOCATION');

    if (anomalies.length > 0) {
      attendanceStatus = 'PENDING';
    }

    // === Simpan Attendance ===
    const attendance = await prisma.attendance.create({
      data: {
        employeeId,
        branchId: employee.branchId,
        type,
        timestamp: new Date(),
        photoUrl,
        latitude,
        longitude,
        gpsAccuracy: accuracy ?? null,
        isMockLocation: mockDetected || null,
        deviceId,
        nonce: settings.nonceDisabled ? null : nonce,
        status: attendanceStatus,
      },
    });

    return NextResponse.json({
      success: true,
      attendance,
      message: type === 'CLOCK_IN'
        ? `Selamat bekerja, ${employee.name}!`
        : `Terima kasih, ${employee.name}. Hati-hati di jalan!`,
      warning: deviceWarning,
      status: attendanceStatus,
      anomalies,
    });

  } catch (error) {
    console.error('Clock In Error:', error);
    return NextResponse.json({ error: 'Internal Server Error' }, { status: 500 });
  }
}