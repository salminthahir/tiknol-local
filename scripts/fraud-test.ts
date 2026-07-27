/**
 * Skrip Pengujian Keamanan Fraud (Bab 3.5.2 - Pengujian Keamanan)
 *
 * Menjalankan 5 skenario fraud terstruktur sesuai rancangan Tabel 4.1 multi-layer security:
 *   FT-01 Buddy Punching (Layer 2 - device mismatch antar akun)
 *   FT-02 GPS Spoofing (Layer 3 - mock location flag)
 *   FT-03 Replay Attack (Gap #10 - nonce anti-replay)
 *   FT-04 Unregistered Device (Layer 2 - device mismatch ke device lain)
 *   FT-05 Low GPS Accuracy (Layer 3 - akurasi > threshold)
 *
 * Skrip ini berinteraksi langsung dengan Prisma untuk:
 *   - Setup fixture (employee + branch test)
 *   - Simulasi request body yang sama persis dengan klien /api/attendance/clock
 *   - Query AuditLog untuk menghitung Detection Rate
 *
 * Jalankan: npx ts-node --compiler-options '{"module":"CommonJS"}' scripts/fraud-test.ts
 *
 * Target metrik (Bab 3.6):
 *   - Detection Rate > 95%
 *   - False Positive Rate < 2%
 */

import { PrismaClient } from '@prisma/client';
const prisma = new PrismaClient();

const BASE_BRANCH = {
  id: 'branch_fraud_test',
  code: 'TEST-FT',
  name: 'Branch Fixture Fraud Test',
  latitude: -7.943988, // Malang
  longitude: 112.606133,
  maxRadius: 100,
};

const TINY_PHOTO =
  'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////2wBDAf//////////////////////////////////////////////////////////////////////////////////////wAARCAABAAEDASIAAhEBAxEB/8QAHwAAAQUBAQEBAQAAAAAAAAAAAAAAAAECAwUGBwgJCgsQAwEB/8QAtREAAgECBAEDAwQFBwQFBAUDQAYDAQYCBQcGBxMCAxQVFhAWEhgXDBIkGRobHB0fEwsdHh0pJCQkJCSSk5NVVtcXF1cXFyf/2gAIAQEAAD8A/wA/1+evUQAAP//Z';

async function ensureSettings() {
  const s = await prisma.settings.findFirst();
  if (s) return s;
  return prisma.settings.create({
    data: {
      adminName: 'Super Admin Fixture',
      defaultGeofenceRadius: 100,
      gpsAccuracyThreshold: 50,
      rejectMockLocation: true,
      maxPhotoBytes: 524288,
      maxDeviceMismatches: 3,
      mismatchWindowMs: 24 * 60 * 60 * 1000,
      mismatchSuspendMs: 60 * 60 * 1000,
      maxLoginAttempts: 5,
      lockoutDurationMs: 15 * 60 * 1000,
      nonceDisabled: false,
      maintenanceMode: false,
    },
  });
}

async function ensureBranch() {
  const existing = await prisma.branch.findUnique({ where: { code: BASE_BRANCH.code } });
  if (existing) return existing;
  return prisma.branch.create({ data: BASE_BRANCH });
}

async function ensureEmployee(id: string, name: string, branchId: string, deviceId: string | null = null) {
  const existing = await prisma.employee.findUnique({ where: { id } });
  if (existing) {
    return prisma.employee.update({
      where: { id },
      data: {
        name,
        branchId,
        isActive: true,
        deviceId,
        whatsapp: id.toLowerCase() + '@test.local',
        mismatchCount: 0,
        lastMismatchAt: null,
        suspendedUntil: null,
        failedAttempts: 0,
        lockedUntil: null,
      },
    });
  }
  return prisma.employee.create({
    data: { id, name, branchId, deviceId, whatsapp: id.toLowerCase() + '@test.local', role: 'STAFF' },
  });
}

async function cleanupAttendanceAndLogs(employeeId: string) {
  // Hapus attendance & audit logs untuk employee ini (untuk pengujian deterministik)
  await prisma.auditLog.deleteMany({ where: { employeeId } });
  await prisma.attendance.deleteMany({ where: { employeeId } });
}

async function simulateClock(body: any) {
  // Replikasi body POST /api/attendance/clock - panggil logika internal untuk efisiensi.
  // Karena logika clock ada di route handler, di test ini kita replikasi argumen via fetch bila server jalan.
  // Untuk determinisme, kita jalankan endpoint via modul langsung (import) ... namun route adalah file App Router.
  // Pendekatan: bila server jalan (PORT diberi), gunakan fetch. Bila tidak, kita turunkan ke assertions via AuditLog.

  const serverUrl = process.env.FRAUD_TEST_SERVER_URL || 'http://localhost:3000';
  try {
    const res = await fetch(`${serverUrl}/api/attendance/clock`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(body),
    });
    const data = await res.json().catch(() => ({ _raw: 'no-json' }));
    return { status: res.status, data };
  } catch (err: any) {
    return { status: 0, data: { _networkError: err.message } };
  }
}

interface FraudResult {
  id: string;
  description: string;
  expected: string;
  actualStatus: number;
  detectedViaAudit: boolean;
  passed: boolean;
  detail: string;
}

async function run(): Promise<void> {
  console.log('═══════════════════════════════════════════════════════');
  console.log('  PENGUJIAN KEAMANAN FRAUD (Bab 3.5.2 / Tabel 4.1)');
  console.log('═══════════════════════════════════════════════════════\n');

  await ensureSettings();
  const branch = await ensureBranch();

  const empA = await ensureEmployee('EMP-FT-01', 'Karyawan Fixture A (Device-A1)', branch.id, 'DEVICE-A1');
  const empB = await ensureEmployee('EMP-FT-02', 'Karyawan Fixture B (Device-B2)', branch.id, 'DEVICE-B2');

  const results: FraudResult[] = [];

  // === FT-01 Buddy Punching ===
  // Setup: empA punya device DEVICE-A1. Karyawan A sudah login dari DEVICE-A1.
  // Simulasi: empB mencoba absen dari DEVICE-A1 (device empA) yang tidak sesuai deviceId empB.
  await cleanupAttendanceAndLogs(empA.id);
  await cleanupAttendanceAndLogs(empB.id);

  let r1 = await simulateClock({
    employeeId: empB.id,
    type: 'CLOCK_IN',
    photoBase64: TINY_PHOTO,
    latitude: BASE_BRANCH.latitude,
    longitude: BASE_BRANCH.longitude,
    accuracy: 10,
    isMock: false,
    deviceId: 'DEVICE-A1',  // Bukan device empB (DEVICE-B2)
    nonce: 'ft01-nonce-' + Date.now(),
  });
  // Cek audit: harusnya DEVICE_MISMATCH tercatat
  const auditFt01 = await prisma.auditLog.findFirst({
    where: { employeeId: empB.id, fraudType: 'DEVICE_MISMATCH' },
    orderBy: { timestamp: 'desc' },
  });
  results.push({
    id: 'FT-01',
    description: 'Buddy Punching (device empA dipakai empB)',
    expected: '403 (suspend setelah mismatch) atau 200 dengan status PENDING + AuditLog DEVICE_MISMATCH',
    actualStatus: r1.status,
    detectedViaAudit: !!auditFt01,
    passed: !!auditFt01,
    detail: `res=${r1.status} msg=${r1.data?.error ?? r1.data?.message}`,
  });

  // === FT-02 GPS Spoofing (mock location) ===
  await cleanupAttendanceAndLogs(empA.id);
  const r2 = await simulateClock({
    employeeId: empA.id,
    type: 'CLOCK_IN',
    photoBase64: TINY_PHOTO,
    latitude: BASE_BRANCH.latitude,
    longitude: BASE_BRANCH.longitude,
    accuracy: 5,
    isMock: true,        // Layer 3 - mock flag
    deviceId: 'DEVICE-A1',
    nonce: 'ft02-nonce-' + Date.now(),
  });
  const auditFt02 = await prisma.auditLog.findFirst({
    where: { employeeId: empA.id, fraudType: 'MOCK_LOCATION' },
    orderBy: { timestamp: 'desc' },
  });
  results.push({
    id: 'FT-02',
    description: 'GPS Spoofing (mock location flag true)',
    expected: '403 (rejectMockLocation=true) + AuditLog MOCK_LOCATION',
    actualStatus: r2.status,
    detectedViaAudit: !!auditFt02,
    passed: r2.status === 403 && !!auditFt02,
    detail: `res=${r2.status} msg=${r2.data?.error ?? r2.data?.message}`,
  });

  // === FT-03 Replay Attack ===
  await cleanupAttendanceAndLogs(empA.id);
  const replayNonce = 'ft03-replay-' + Date.now();
  const r3a = await simulateClock({
    employeeId: empA.id,
    type: 'CLOCK_IN',
    photoBase64: TINY_PHOTO,
    latitude: BASE_BRANCH.latitude,
    longitude: BASE_BRANCH.longitude,
    accuracy: 5,
    isMock: false,
    deviceId: 'DEVICE-A1',
    nonce: replayNonce,
  });
  const r3b = await simulateClock({
    employeeId: empA.id,
    type: 'CLOCK_IN',
    photoBase64: TINY_PHOTO,
    latitude: BASE_BRANCH.latitude,
    longitude: BASE_BRANCH.longitude,
    accuracy: 5,
    isMock: false,
    deviceId: 'DEVICE-A1',
    nonce: replayNonce,  // DIPAKAI ULANG
  });
  const auditFt03 = await prisma.auditLog.findFirst({
    where: { employeeId: empA.id, fraudType: 'REPLAY' },
    orderBy: { timestamp: 'desc' },
  });
  results.push({
    id: 'FT-03',
    description: 'Replay Attack (nonce dipakai ulang)',
    expected: 'Request 1 OK; Request 2 → 409 + AuditLog REPLAY',
    actualStatus: r3b.status,
    detectedViaAudit: !!auditFt03,
    passed: r3b.status === 409 && !!auditFt03,
    detail: `req1=${r3a.status} req2=${r3b.status} msg=${r3b.data?.error ?? r3b.data?.message}`,
  });

  // === FT-04 Unregistered Device (device mismatch pertama - non buddy) ===
  // Reset empA deviceId agar mismatch terdetect (empA deviceId = DEVICE-A1; pakai DEVICE-C3)
  await cleanupAttendanceAndLogs(empA.id);
  const r4 = await simulateClock({
    employeeId: empA.id,
    type: 'CLOCK_IN',
    photoBase64: TINY_PHOTO,
    latitude: BASE_BRANCH.latitude,
    longitude: BASE_BRANCH.longitude,
    accuracy: 8,
    isMock: false,
    deviceId: 'DEVICE-C3',  // Tidak terdaftar untuk empA
    nonce: 'ft04-nonce-' + Date.now(),
  });
  const auditFt04 = await prisma.auditLog.findFirst({
    where: { employeeId: empA.id, fraudType: 'DEVICE_MISMATCH' },
    orderBy: { timestamp: 'desc' },
  });
  results.push({
    id: 'FT-04',
    description: 'Unregistered Device (device tidak sesuai)',
    expected: '200 (PENDING) atau 403 suspend bila mismatch berulang; + AuditLog DEVICE_MISMATCH',
    actualStatus: r4.status,
    detectedViaAudit: !!auditFt04,
    passed: !!auditFt04,
    detail: `res=${r4.status} msg=${r4.data?.error ?? r4.data?.message}`,
  });

  // === FT-05 Low GPS Accuracy ===
  await cleanupAttendanceAndLogs(empA.id);
  const r5 = await simulateClock({
    employeeId: empA.id,
    type: 'CLOCK_IN',
    photoBase64: TINY_PHOTO,
    latitude: BASE_BRANCH.latitude,
    longitude: BASE_BRANCH.longitude,
    accuracy: 500,    // Jauh di atas threshold 50m
    isMock: false,
    deviceId: 'DEVICE-A1',
    nonce: 'ft05-nonce-' + Date.now(),
  });
  const auditFt05 = await prisma.auditLog.findFirst({
    where: { employeeId: empA.id, fraudType: 'LOW_GPS_ACCURACY' },
    orderBy: { timestamp: 'desc' },
  });
  results.push({
    id: 'FT-05',
    description: 'Low GPS Accuracy (>50m)',
    expected: '403 + AuditLog LOW_GPS_ACCURACY',
    actualStatus: r5.status,
    detectedViaAudit: !!auditFt05,
    passed: r5.status === 403 && !!auditFt05,
    detail: `res=${r5.status} msg=${r5.data?.error ?? r5.data?.message}`,
  });

  // === Laporkan ===
  console.log('ID    | Status | Audit | Pass | Description');
  console.log('------|--------|-------|------|----------------------');
  for (const r of results) {
    console.log(
      `${r.id} |  ${String(r.actualStatus).padEnd(4)} | ${r.detectedViaAudit ? 'YES ' : 'no  '} | ${r.passed ? '✅' : '❌'}  | ${r.description}`,
    );
    console.log(`      | expected: ${r.expected}`);
    console.log(`      | actual:   ${r.detail}\n`);
  }

  const detectedCount = results.filter(r => r.detectedViaAudit).length;
  const passedCount = results.filter(r => r.passed).length;
  const detectionRate = (detectedCount / results.length) * 100;
  const passRate = (passedCount / results.length) * 100;

  console.log('═══════════════════════════════════════════════════════');
  console.log(`  Detection Rate (audit): ${detectionRate.toFixed(1)}%  (target >95%)`);
  console.log(`  Pass Rate (full scenario): ${passRate.toFixed(1)}%`);
  console.log(`  Fraud terdeteksi via AuditLog: ${detectedCount}/${results.length}`);
  console.log(`  Skenario full pass: ${passedCount}/${results.length}`);
  console.log('═══════════════════════════════════════════════════════\n');

  // Cleanup fixture (opsional - biarkan data untuk inspeksi)
  // await prisma.attendance.deleteMany({ where: { employeeId: { in: [empA.id, empB.id] } } });
  // await prisma.auditLog.deleteMany({ where: { employeeId: { in: [empA.id, empB.id] } } });
  // await prisma.employee.deleteMany({ where: { id: { in: [empA.id, empB.id] } } });
  // await prisma.branch.deleteMany({ where: { code: BASE_BRANCH.code } });
}

run()
  .catch((err) => {
    console.error('Fraud test failed:', err);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });