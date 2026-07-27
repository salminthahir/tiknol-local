## 6.3 Implementasi Kode Program

Implementasi kode program merupakan realisasi logika bisnis dari rancangan *class diagram* pada **Bab 5**, **Sub-bab 5.3**. Bagian ini menyajikan potongan kode (*source code*) inti yang menopang fungsi utama sistem absensi dan mekanisme keamanan berlapis sesuai **Tabel 4.1**. Seluruh kode ditulis menggunakan bahasa *TypeScript* pada kerangka kerja *Next.js* (*App Router*). Sesuai fokus penelitian, potongan kode yang dibahas dibatasi pada modul absensi, autentikasi, keamanan berlapis, dan pencatatan *audit log* untuk pencegahan *fraud*. Penyusunan sub-bab mengikuti urutan lapisan validasi pada **Tabel 4.1**, dilengkapi dengan modul pendukung berupa *audit log*, *anti-replay*, dan koreksi absensi.

### 6.3.1 Implementasi Enkripsi PIN

**Kode Program 6.1** merupakan implementasi modul enkripsi PIN yang merealisasikan *method* `hashPin()` dan `verifyPin()` pada kelas **AuthService** (**Tabel 5.4**). Modul ini menggunakan algoritma *bcrypt* dengan *salt rounds* sebanyak 10 untuk memenuhi kebutuhan non-fungsional privasi data **TNABS_NF_08** pada **Tabel 4.6**. PIN milik Manajer dan Admin tidak pernah disimpan dalam bentuk teks asli, melainkan dalam bentuk *hash* satu arah. Verifikasi dilakukan dengan `bcrypt.compare()` yang membandingkan PIN masukan dengan *hash* tersimpan tanpa pernah mendekripsinya. Potongan kode modul enkripsi PIN dapat dilihat pada **Kode Program 6.1** (*Implementasi: lib/hash.ts*).

Kode Program 6.1 Implementasi Enkripsi PIN dengan bcrypt

```typescript
import * as bcrypt from 'bcryptjs';

const SALT_ROUNDS = 10;

// Meng-hash PIN menggunakan bcrypt
export async function hashPin(pin: string): Promise<string> {
    return bcrypt.hash(pin, SALT_ROUNDS);
}

// Memverifikasi PIN terhadap hash tersimpan
export async function verifyPin(pin: string, hash: string): Promise<boolean> {
    if (!pin || !hash) return false;
    return bcrypt.compare(pin, hash);
}
```

Fungsi `hashPin()` pada **Kode Program 6.1** dipanggil saat data Manajer atau Admin dibuat melalui use case 4.5.8 (Tambah Karyawan), sedangkan `verifyPin()` dipanggil saat proses login Portal Manajemen melalui use case 4.5.2 seperti yang tercantum pada **Gambar 4.1**. Penggunaan *salt* pada *bcrypt* memastikan dua PIN yang sama menghasilkan *hash* berbeda sehingga tahan terhadap serangan *rainbow table*.

### 6.3.2 Implementasi Manajemen Sesi

**Kode Program 6.2** merupakan implementasi modul manajemen sesi yang merealisasikan rancangan kelas **ManagementSession** dan **StaffSession** pada **Tabel 5.5**. Modul ini menggunakan *JSON Web Token* (JWT) melalui pustaka *jose* dengan algoritma *HS256* dan masa berlaku 24 jam. Token yang dihasilkan disimpan pada *cookie* terpisah untuk masing-masing jalur autentikasi: `staff_session` untuk Karyawan dan `super_admin_session` untuk Admin/Manajer dan Super Admin. Pemilihan nama *cookie* `super_admin_session` didasarkan pada jalur autentikasi yang sama untuk Admin/Manajer maupun Super Admin pada Portal Manajemen, namun pembedaan kedua peran dilakukan melalui klaim `role` pada *payload* JWT. Potongan kode modul manajemen sesi dapat dilihat pada **Kode Program 6.2** (*Implementasi: lib/managementSession.ts, lib/session.ts*).

Kode Program 6.2 Implementasi Penandatanganan dan Verifikasi Sesi JWT

```typescript
import { SignJWT, jwtVerify } from 'jose';

// Menandatangani sesi manajemen menjadi JWT
export async function signManagementSession(
    payload: ManagementSessionPayload
): Promise<string> {
    return new SignJWT({ ...payload, type: 'management' })
        .setProtectedHeader({ alg: 'HS256' })
        .setIssuedAt()
        .setExpirationTime('24h')
        .setAudience('titiknol-reserve')
        .setIssuer('titiknol-auth')
        .sign(SECRET_KEY);
}

// Memverifikasi token sesi manajemen
export async function verifyManagementSession(
    token: string
): Promise<ManagementSessionPayload | null> {
    try {
        const { payload } = await jwtVerify(token, SECRET_KEY, {
            clockTolerance: 60,
            audience: 'titiknol-reserve',
            issuer: 'titiknol-auth',
        });
        if (payload.type !== 'management') return null;
        // ... pemetaan payload ke ManagementSessionPayload
    } catch (error) {
        return null;
    }
}
```

*Payload* sesi manajemen pada **Kode Program 6.2** memuat atribut `accessibleBranchIds` yang menjadi dasar pembatasan akses berbasis cabang (*branch-scoped*). Atribut ini diverifikasi pada level kueri basis data melalui kelas **ManagementSession** sehingga Admin/Manajer hanya dapat mengakses data cabang yang dikelolanya sesuai kebutuhan **TNABS_NF_08** pada **Tabel 4.6** dan mekanisme yang dijelaskan pada **Bagian 4.6.2**.

### 6.3.3 Implementasi Penguncian Akun Anti-*Brute Force*

**Kode Program 6.3** merupakan implementasi penguncian akun (*account lockout*) setelah lima kali percobaan PIN gagal secara berurutan, merealisasikan alur alternatif A1 pada **Tabel 4.9**. Setiap upaya login dicatat ke tabel *LoginAttempt* (**Tabel 6.8**), dan ketika jumlah upaya gagal dari *IP* yang sama dalam *window* 15 menit mencapai ambang `Settings.maxLoginAttempts`, sistem mengembalikan status HTTP 423 (*Locked*) dengan *header* `Retry-After`. Sistem juga menulis *AuditLog* dengan `fraudType` `BRUTE_FORCE` (**Tabel 6.7**) untuk dipantau oleh Super Admin. Potongan kode penguncian akun dapat dilihat pada **Kode Program 6.3** (*Implementasi: app/api/auth/super-admin/login/route.ts — bagian logika lockout; lib/getClientIp.ts untuk ekstraksi IP klien; lib/rateLimiter.ts + middleware.ts sebagai lapisan luar anti-DDoS*).

Kode Program 6.3 Implementasi Penguncian Akun Anti-Brute Force

```typescript
const since = new Date(Date.now() - lockoutDurationMs);
const recentFailures = await prisma.loginAttempt.count({
    where: {
        ipAddress: ipAddress,
        success: false,
        attemptedAt: { gt: since },
    },
});

if (recentFailures >= maxLoginAttempts) {
    // Akun terkunci - tulis AuditLog ACCOUNT_LOCKED
    await writeAuditLog({
        fraudType: 'ACCOUNT_LOCKED',
        ipAddress,
        details: {
            failedAttempts: recentFailures,
            windowMs: lockoutDurationMs,
        },
    });

    return NextResponse.json({
        message: `Akun terkunci selama 15 menit karena percobaan login berulang`,
        retryAfter: retryAfterSec,
        remainingAttempts: 0,
    }, {
        status: 423,
        headers: { 'Retry-After': String(retryAfterSec) },
    });
}
```

Penguncian akun pada **Kode Program 6.3** beroperasi pada dua lapisan secara berurutan: pertama, penghitung upaya gagal per *IP* di tabel *LoginAttempt* memberikan pembatasan presisi; kedua, *rate limiter in-memory* pada `lib/rateLimiter.ts` yang diinjeksikan via `middleware.ts` menjadi pertahanan luar anti-DDoS. Pemisahan keduanya memungkinkan penguncian per-akun tetap dipertahankan bahkan setelah *server* dimulai ulang, karena tabel *LoginAttempt* bersifat persisten pada basis data. Pada login berhasil, kolom `failedAttempts` pada *Employee* di-*reset* kembali ke nol. Ekstraksi `ipAddress` sendiri dilakukan oleh *helper* `getClientIp()` di `lib/getClientIp.ts` yang membaca *header* `x-forwarded-for`, `x-real-ip`, atau `x-vercel-forwarded-for` agar benar pada lingkungan proxy/CDN.

### 6.3.4 Implementasi Layer 3a — Validasi Lokasi Geofencing (*Haversine*)

**Kode Program 6.4** merupakan implementasi *formula Haversine* yang merealisasikan *method* `checkGeofence()` pada kelas **GeofencingService** (**Tabel 5.5**). Formula ini menghitung jarak antara koordinat GPS karyawan dengan koordinat *geofence* cabang yang tersimpan pada tabel *Branch* (**Tabel 6.3**). Jika jarak melebihi `branch.maxRadius`, sistem menolak absensi dan menulis *AuditLog* `GEOFENCE_VIOLATION` (**Tabel 6.7**) sesuai validasi Layer 3 (Lokasi) pada **Tabel 4.1**. Potongan kode validasi lokasi dapat dilihat pada **Kode Program 6.4** (*Implementasi: app/api/attendance/clock/route.ts:231-264*).

Kode Program 6.4 Implementasi Validasi Geofencing dengan Formula Haversine

```typescript
const branch = employee.branch;
if (branch && branch.latitude && branch.longitude) {
    const R = 6371e3; // radius bumi dalam meter
    const lat1 = branch.latitude * Math.PI / 180;
    const lat2 = (latitude ?? 0) * Math.PI / 180;
    const deltaLat = ((latitude ?? 0) - branch.latitude) * Math.PI / 180;
    const deltaLon = ((longitude ?? 0) - branch.longitude) * Math.PI / 180;

    const a = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2) +
        Math.cos(lat1) * Math.cos(lat2) *
        Math.sin(deltaLon / 2) * Math.sin(deltaLon / 2);
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    const distance = R * c; // jarak dalam meter

    const maxRadius = branch.maxRadius || 100;
    if (distance > maxRadius) {
        await writeAuditLog({
            employeeId,
            branchId: employee.branchId,
            fraudType: 'GEOFENCE_VIOLATION',
            details: { distance: Math.round(distance), maxRadius, branchName: branch.name },
            ipAddress,
        });
        return NextResponse.json({
            error: `Diluar jangkauan ${branch.name}. Jarak: ${Math.round(distance)}m (Max: ${maxRadius}m).`,
        }, { status: 403 });
    }
}
```

Konstanta `R` pada **Kode Program 6.4** bernilai 6.371.000 meter yang merupakan radius rata-rata bumi. Hasil perhitungan `distance` dibandingkan dengan `maxRadius` cabang (default 100 meter sesuai **Tabel 6.3**) untuk menentukan apakah karyawan berada dalam area absensi yang valid, memenuhi kebutuhan fungsional **TNABS_F_34** pada **Tabel 4.5**. *Audit log* `GEOFENCE_VIOLATION` ditulis untuk setiap pelanggaran sehingga metrik *Detection Rate* pada **Bab 3.6** dapat dihitung dari basis data.

### 6.3.5 Implementasi Layer 3b — Filter Akurasi GPS

**Kode Program 6.5** merupakan implementasi filter akurasi GPS yang memenuhi rancangan **Bab 4.1** Layer 3 paragraf kedua: "sistem hanya menerima data lokasi dengan tingkat akurasi yang memadai". Akurasi GPS (`position.coords.accuracy`) dikirim oleh *client* ke *server* sebagai bagian dari *body* `POST /api/attendance/clock`, kemudian dibandingkan dengan `Settings.gpsAccuracyThreshold` (default 50 meter). Bila akurasi melebihi ambang batas, sistem menolak absensi dengan status 403 dan menulis *AuditLog* `LOW_GPS_ACCURACY`. Potongan kode filter akurasi GPS dapat dilihat pada **Kode Program 6.5** (*Implementasi: app/api/attendance/clock/route.ts:198-211*).

Kode Program 6.5 Implementasi Filter Akurasi GPS

```typescript
// Layer 3 - Filter akurasi GPS
if (typeof accuracy === 'number' && accuracy > settings.gpsAccuracyThreshold) {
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
```

Filter akurasi GPS pada **Kode Program 6.5** bekerja *sebelum* perhitungan *Haversine* pada **Kode Program 6.4** karena akurasi yang buruk membuat hasil perhitungan jarak tidak dapat dipercaya. Ambang batas `gpsAccuracyThreshold` bersifat dapat dikonfigurasi oleh Super Admin melalui use case 4.5.20 (Edit Pengaturan Global) sehingga sistem dapat menyesuaikan ketelitian dengan kondisi lapangan kafe yang memiliki interferensi GPS dalam ruangan.

### 6.3.6 Implementasi Layer 3c — Deteksi Mock GPS

**Kode Program 6.6** merupakan implementasi deteksi *mock location* yang memanfaatkan atribut `GeolocationPosition.mock` pada *Geolocation API* peramban modern. Atribut ini tersedia pada Google Chrome (*desktop* dan *Android*) serta Microsoft Edge, namun tidak pada Mozilla Firefox dan Safari iOS — keterbatasan ini telah dideklarasikan pada **Bab 1.5** batasan masalah. Klien mengirim *flag* `isMock` ke *server*, dan *server* membandingkannya dengan `Settings.rejectMockLocation`. Bila *flag* bernilai *true* dan *reject* aktif, sistem menolak absensi dengan *AuditLog* `MOCK_LOCATION`. Potongan kode deteksi *mock GPS* dapat dilihat pada **Kode Program 6.6** (*Implementasi: app/api/attendance/clock/route.ts:213-228*).

Kode Program 6.6 Implementasi Deteksi Mock GPS

```typescript
// Layer 3 - Deteksi mock location (cross-browser)
if (isMock === true) {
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
}
```

Mekanisme pada **Kode Program 6.6** memberikan pertahanan terhadap aplikasi *fake GPS* seperti *Mock GPS Location* pada *Android* yang merupakan vektor *GPS spoofing* paling umum. Pada peramban yang tidak mendukung `position.mock`, *flag* `isMock` akan bernilai `undefined` sehingga *branch logika* tidak tereksekusi, dan absensi tetap diproses — lapisan keamanan lain (Layer 2 *device fingerprint*, Layer 4 foto bukti, Layer 3 Haversine) tetap aktif sebagai cadangan sesuai filosofi *defense-in-depth* pada **Bab 2.6**.

### 6.3.7 Implementasi Layer 2 — Validasi Perangkat dan Auto-Suspend

**Kode Program 6.7** merupakan implementasi validasi perangkat yang merealisasikan *method* `verifyDevice()` pada kelas **DeviceFingerprintService** (**Tabel 5.5**) dan Layer 2 (Perangkat) pada **Tabel 4.1**. Pada absensi pertama karyawan, sidik perangkat *FingerprintJS* diikat ke atribut `employee.deviceId`. Pada absensi berikutnya, bila sidik perangkat berbeda, sistem tetap mengizinkan absensi namun menulis *AuditLog* `DEVICE_MISMATCH` dan menambah penghitung `mismatchCount`. Bila ketidaksesuaian terjadi tiga kali dalam *window* 24 jam, akun ditangguhkan sementara selama satu jam melalui atribut `suspendedUntil` sesuai rancangan **Bab 4.1** Layer 2 paragraf kedua: "Apabila ketidaksesuaian perangkat terjadi berulang kali dalam waktu singkat, akun karyawan akan ditangguhkan sementara". Potongan kode validasi perangkat dan auto-suspend dapat dilihat pada **Kode Program 6.7** (*Implementasi: app/api/attendance/clock/route.ts:120-189*).

Kode Program 6.7 Implementasi Validasi Perangkat dengan Auto-Suspend

```typescript
let deviceMismatch = false;
if (!employee.deviceId) {
    // Absensi pertama - bind device
    await prisma.employee.update({
        where: { id: employee.id },
        data: { deviceId },
    });
} else if (employee.deviceId !== deviceId) {
    deviceMismatch = true;
    const now = new Date();
    const windowStart = new Date(now.getTime() - settings.mismatchWindowMs);
    const countBase = employee.lastMismatchAt && employee.lastMismatchAt > windowStart
        ? employee.mismatchCount : 0;
    const newCount = countBase + 1;

    await prisma.employee.update({
        where: { id: employee.id },
        data: { mismatchCount: newCount, lastMismatchAt: now },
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

    // Auto-suspend bila mismatch berulang melampaui threshold
    if (newCount >= settings.maxDeviceMismatches) {
        const suspendedUntil = new Date(now.getTime() + settings.mismatchSuspendMs);
        await prisma.employee.update({
            where: { id: employee.id },
            data: { suspendedUntil },
        });
        return NextResponse.json({
            error: `Akun ditangguhkan hingga ${suspendedUntil.toLocaleString('id-ID')} karena ${newCount}x ketidaksesuaian perangkat.`,
        }, { status: 403 });
    }
}
```

Mekanisme *soft enforcement* pada **Kode Program 6.7** menyeimbangkan keamanan dengan kelancaran operasional: karyawan yang mengganti perangkat karena ponsel rusak atau hilang tetap dapat melakukan absensi sementara, sementara upaya *buddy punching* kronik akan otomatis memicu penangguhan. Pengaturan ulang ikatan perangkat dilakukan oleh Admin melalui use case 4.5.11 (Reset Perangkat Karyawan) sebagaimana terlihat pada **Gambar 4.1**, yang mengosongkan `deviceId` dan mereset `mismatchCount` ke nol.

### 6.3.8 Implementasi Anti-Replay Attack

**Kode Program 6.8** merupakan implementasi *anti-replay* yang mencegah pengiriman ulang *request* absensi valid yang telah berhasil sebelumnya — vektor serangan yang diidentifikasi pada **Bab 2.5**. Setiap *request* `POST /api/attendance/clock` diwajibkan menyertakan `nonce` unik yang dibangkitkan *client* menggunakan `crypto.randomUUID()`. *Server* menyimpan `nonce` pada kolom `Attendance.nonce` yang memiliki *constraint* unik (`@@unique([nonce])` pada **Tabel 6.6**). Bila *request* dengan `nonce` yang sama dikirim ulang, *constraint unik* akan menolak penyimpanan dan sistem mengembalikan status HTTP 409 (*Conflict*) disertai *AuditLog* `REPLAY`. Potongan kode anti-replay dapat dilihat pada **Kode Program 6.8** (*Implementasi: app/api/attendance/clock/route.ts:73-92*).

Kode Program 6.8 Implementasi Anti-Replay dengan Nonce Unik

```typescript
if (!settings.nonceDisabled) {
    if (!nonce) {
        return NextResponse.json({ error: 'Nonce wajib disertakan untuk anti-replay' }, { status: 400 });
    }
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
```

Mekanisme pada **Kode Program 6.8** berlaku untuk seluruh *request clock-in* dan *clock-out* sehingga *attacker* tidak dapat menggandakan entri absensi sah dengan memutar ulang *request* sebelumnya. Pemilihan `crypto.randomUUID()` dipertimbangkan karena menghasilkan UUID v4 kryptografis acak yang memiliki probabilitas tabrakan sangat rendah, sehingga memenuhi kebutuhan *uniqueness* tanpa memerlukan *state sharing* antar *instance server*.

### 6.3.9 Implementasi Pencatatan Absensi dengan Logika Status Dinamis

**Kode Program 6.9** merupakan implementasi alur pencatatan absensi yang merealisasikan *method* `clockIn()` dan `clockOut()` pada kelas **AttendanceService** (**Tabel 5.4**). Setelah seluruh lapisan validasi pada **Tabel 4.1** lolos (atau ditandai sebagai anomali *soft*), sistem menentukan nilai `status` absensi secara dinamis: `APPROVED` bila seluruh lapisan bersih, atau `PENDING` bila terdapat anomali *device mismatch* atau *flag mock location* non-strict. `timestamp` menggunakan `new Date()` (waktu *server*) untuk mencegah manipulasi waktu sesuai kebutuhan **TNABS_F_31** dan **TNABS_F_32** pada **Tabel 4.5**. Potongan kode pencatatan absensi dapat dilihat pada **Kode Program 6.9** (*Implementasi: app/api/attendance/clock/route.ts:304-333*).

Kode Program 6.9 Implementasi Pencatatan Absensi dengan Status Dinamis

```typescript
// Tentukan status absensi
let attendanceStatus: 'APPROVED' | 'PENDING' = 'APPROVED';
const anomalies: string[] = [];

if (deviceMismatch) anomalies.push('DEVICE_MISMATCH');
if (mockDetected && !settings.rejectMockLocation) anomalies.push('MOCK_LOCATION');

if (anomalies.length > 0) {
    attendanceStatus = 'PENDING';
}

// Simpan catatan absensi dengan waktu server
const attendance = await prisma.attendance.create({
    data: {
        employeeId,
        branchId: employee.branchId,
        type,                                   // CLOCK_IN atau CLOCK_OUT
        timestamp: new Date(),                  // Waktu Server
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
```

Logika pada **Kode Program 6.9** membuat `AttendanceStatus` tidak lagi bersifat *hardcoded* `APPROVED`, melainkan ditentukan oleh kondisi aktual lapisan validasi — merealisasikan rancangan enum `PENDING/APPROVED/REJECTED/CORRECTED` pada **Tabel 5.10** secara penuh. Catatan dengan status `PENDING` dapat ditindaklanjuti oleh Admin/Super Admin melalui *use case* koreksi absensi pada **Bagian 6.3.10** sehingga *workflow* lengkap dari `PENDING` ke `APPROVED`/`REJECTED`/`CORRECTED` tersedia secara end-to-end.

### 6.3.10 Implementasi Audit Log dan Koreksi Absensi

**Kode Program 6.10** merupakan dua implementasi pendukung yang saling melengkapi: (a) *helper* `writeAuditLog()` yang menjadi dasar perhitungan metrik *Detection Rate* pada **Bab 3.6** dengan menyimpan setiap *event fraud* ke tabel *AuditLog* (**Tabel 6.7**), serta (b) *endpoint* `PATCH /api/admin/attendance/[id]` yang memungkinkan Admin/Super Admin mengoreksi catatan absensi berstatus `PENDING` menjadi `CORRECTED` atau `REJECTED` disertai catatan, sekaligus menandai *AuditLog* terkait sebagai `resolved=true`. Potongan kode *audit log* dan koreksi absensi dapat dilihat pada **Kode Program 6.10** (*Implementasi 6.10a: lib/auditLogger.ts — parameter `ipAddress` diisi via lib/getClientIp.ts; 6.10b: app/api/admin/attendance/[id]/route.ts*).

Kode Program 6.10a Implementasi Helper Tulis Audit Log

```typescript
export async function writeAuditLog(params: WriteAuditParams) {
    const log = await prisma.auditLog.create({
        data: {
            employeeId: params.employeeId ?? null,
            branchId: params.branchId ?? null,
            attendanceId: params.attendanceId ?? null,
            fraudType: params.fraudType,
            details: params.details ?? null,
            ipAddress: params.ipAddress ?? null,
        },
    });
    // Bump lastFraudAt untuk analitik
    if (params.employeeId) {
        await prisma.employee.update({
            where: { id: params.employeeId },
            data: { lastFraudAt: new Date() },
        }).catch(() => {});
    }
    return log;
}
```

Kode Program 6.10b Implementasi Endpoint Koreksi Absensi

```typescript
export async function PATCH(request: Request, { params }: { params: Promise<{ id: string }> }) {
    const { id } = await params;
    const session = await getManagementSession();
    if (!session) return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });

    const { status, notes } = await request.json();
    if (!['PENDING', 'APPROVED', 'REJECTED', 'CORRECTED'].includes(status)) {
        return NextResponse.json({ error: 'Invalid status' }, { status: 400 });
    }

    // Verifikasi scope cabang: Super Admin semua, Admin hanya cabang yang dikelola
    const record = await prisma.attendance.findUnique({ where: { id }, select: { branchId: true } });
    if (!isSuperAdmin(session)) {
        const allowedBranchIds = getAllowedBranchIds(session);
        if (!allowedBranchIds.includes(record.branchId)) {
            return NextResponse.json({ error: 'Forbidden: di luar cakupan cabang Anda' }, { status: 403 });
        }
    }

    const updated = await prisma.attendance.update({
        where: { id },
        data: { status, notes: notes ?? undefined },
    });

    // Resolve AuditLog terkait
    await prisma.auditLog.updateMany({
        where: { attendanceId: id, resolved: false },
        data: { resolved: true, resolvedAt: new Date(), resolvedBy: session.userId, resolutionNotes: notes },
    });

    return NextResponse.json({ success: true, attendance: updated });
}
```

*Helper* `writeAuditLog()` pada **Kode Program 6.10a** dipanggil dari seluruh titik deteksi anomali pada kode program 6.3–6.9 — termasuk *brute force login*, *device mismatch*, *geofence violation*, *low GPS accuracy*, *mock location*, dan *replay attack*. Penambahan kolom `lastFraudAt` pada *Employee* memungkinkan pemantauan pola *fraud* per karyawan. *Endpoint* `PATCH` pada **Kode Program 6.10b** memastikan bahwa *workflow* koreksi tidak hanya mengubah `AttendanceStatus` tetapi juga memberikan *audit trail* lengkap melalui *flag* `resolved` pada *AuditLog*, sehingga metrik *Detection Rate* pada **Bab 3.6** dapat berhubungan silang dengan catatan tindak lanjut oleh Admin/Super Admin.

### 6.3.11 Implementasi Device Fingerprinting (Client-side)

**Kode Program 6.11** merupakan implementasi *device fingerprinting* di sisi klien menggunakan pustaka *FingerprintJS*. Modul ini bertanggung jawab untuk menghasilkan sidik perangkat unik (*visitorId*) yang dikirimkan ke *server* pada setiap *request* absensi. Sidik perangkat ini kemudian diverifikasi oleh mekanisme Layer 2 pada **Kode Program 6.7** untuk mendeteksi potensi *buddy punching* atau *device mismatch*. *Fallback* disediakan apabila *FingerprintJS* gagal dimuat, dengan menghasilkan *random id* sebagai cadangan. Potongan kode *device fingerprinting* dapat dilihat pada **Kode Program 6.11**.

Kode Program 6.11 Implementasi Device Fingerprinting dengan FingerprintJS

```typescript
import FingerprintJS from '@fingerprintjs/fingerprintjs';

export const getDeviceFingerprint = async (): Promise<string> => {
    try {
        const fp = await FingerprintJS.load();
        const result = await fp.get();
        return result.visitorId;
    } catch (error) {
        console.error('Failed to get fingerprint:', error);
        return 'unknown-device-' + Math.random().toString(36).substring(7);
    }
};
```

Fungsi `getDeviceFingerprint()` pada **Kode Program 6.11** dipanggil oleh halaman absensi karyawan (**Kode Program 6.13** pada **Sub-bab 6.4.10**) sebelum mengirim *request* `POST /api/attendance/clock`. *VisitorId* yang dihasilkan bersifat unik dan stabil untuk setiap perangkat browser, sehingga memungkinkan sistem untuk mengikat (*bind*) perangkat pada absensi pertama karyawan dan mendeteksi perubahan perangkat pada absensi berikutnya. Potongan kode komponen UI (kamera dan halaman absensi karyawan) yang menggunakan *helper* ini dibahas pada **Sub-bab 6.4.9** dan **6.4.10** dalam bagian implementasi antarmuka.

