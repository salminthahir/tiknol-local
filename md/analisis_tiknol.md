# 📋 Analisis Project: Tiknol Reserve Web (`nol.coffee`)

> Analisis dilakukan pada: **2026-05-12**  
> Scope: **System Management & Absensi** (tidak termasuk POS & Payment)

---

## 1. 🎯 Fungsi Aplikasi

**Tiknol Reserve Web** adalah sistem manajemen operasional multi-cabang untuk kedai kopi (**Nol Coffee**). Aplikasinya bersifat full-stack — menggabungkan antarmuka pelanggan, staf, dan admin dalam satu codebase Next.js.

### Modul Utama (High Level):

| Modul | Fungsi |
|---|---|
| **System Management** | Manajemen cabang, karyawan, hak akses, dan pengaturan sistem |
| **Absensi (Attendance)** | Clock In/Out karyawan berbasis GPS + foto + device fingerprint |
| **POS & Order** | Kasir, menu, order, pembayaran (di luar scope analisis ini) |
| **Revenue Analytics** | Dashboard laporan penjualan per cabang & rentang waktu |
| **Voucher** | Manajemen diskon/promo per cabang |
| **Public Ordering** | Halaman order pelanggan via QR/link |

---

## 2. 🛠️ Tech Stack

### Frontend
| Teknologi | Versi | Kegunaan |
|---|---|---|
| **Next.js** | `^15.5.12` | Framework utama (App Router) |
| **React** | `19.0.0` | UI rendering |
| **TypeScript** | `^5` | Type safety |
| **Tailwind CSS** | `^4` | Styling utility |
| **Framer Motion** | `^12.29.2` | Animasi UI |
| **Lucide React** | `^0.562.0` | Icon library |
| **Recharts** | `^3.7.0` | Grafik revenue/analytics |
| **next-themes** | `^0.4.6` | Dark/Light mode |
| **driver.js** | `^1.4.0` | Guided tour/onboarding |
| **qrcode.react** | `^4.2.0` | Generate QR Code |
| **next-pwa** | `^5.6.0` | Progressive Web App support |

### Backend / Infrastruktur
| Teknologi | Versi | Kegunaan |
|---|---|---|
| **Prisma ORM** | `^5.10.2` | Database ORM |
| **PostgreSQL** | Local / Supabase | Database utama |
| **Supabase JS** | `^2.91.0` | Storage (foto absensi, upload produk) |
| **@fingerprintjs/fingerprintjs** | `^5.0.1` | Device fingerprinting untuk absensi |
| **midtrans-client** | `^1.4.3` | Payment gateway (QRIS/DEBIT) |
| **clsx + tailwind-merge** | latest | Utility class merging |

### Testing
| Teknologi | Kegunaan |
|---|---|
| **Jest** | Unit testing |
| **ts-jest** | TypeScript support untuk Jest |

### Payment (Pendukung)
| Teknologi | Kegunaan |
|---|---|
| **Midtrans** | QRIS/Debit online payment |
| **Duitku** | Payment gateway alternatif |

---

## 3. 🏗️ Arsitektur Aplikasi

### Route Groups (Next.js App Router)

```
app/
├── (auth)/           → Halaman login staf & admin
├── (management)/     → Dashboard super-admin & manager
│   └── super-admin/  → Semua halaman manajemen (sidebar layout)
├── (public)/         → Halaman publik (order, menu, tiket)
├── (staff)/          → Halaman staf (POS, absensi, kitchen)
│   ├── attendance/   → Halaman absensi karyawan
│   └── admin/        → POS, menu, pos-history
└── api/              → Semua API Route (server-side)
```

### Arsitektur Multi-Branch

```
Branch (Cabang)
  ├── Employee[] (Karyawan utama cabang ini)
  ├── Attendance[] (Log absensi per cabang)
  ├── Shift[] (Log shift kasir)
  ├── Order[] (Transaksi per cabang)
  └── ProductBranch[] (Produk + harga khusus per cabang)

Employee
  ├── branchId (Home Branch)
  ├── isGlobalAccess (Bisa akses semua cabang)
  └── EmployeeAccess[] (Akses tambahan ke cabang lain)
```

### Database Models (Fokus: Management & Absensi)

```
Branch          → Data master cabang (geofencing, jam operasional)
Employee        → Data karyawan (PIN, role, device binding)
EmployeeAccess  → Junction table akses multi-cabang
Attendance      → Log absensi (foto, GPS, timestamp server)
Settings        → Pengaturan global (hanya adminName yang tersisa)
```

---

## 4. 🔐 Sistem Autentikasi

### Dua Jalur Sesi (Cookie-Based)

```
Cookie: super_admin_session  → Admin & Manager (dashboard management)
Cookie: staff_session        → Staff (POS, Absensi)
```

### Session Payload

**`super_admin_session`**
```json
{
  "userId": "EMP-001",
  "name": "Nama Admin",
  "role": "ADMIN" | "MANAGER",
  "branchId": "branch_id | null",
  "branchName": "Nama Cabang | null",
  "accessibleBranchIds": ["id1", "id2"]
}
```

**`staff_session`**
```json
{
  "userId": "EMP-XXX",
  "name": "Nama Staf",
  "role": "STAFF" | "MANAGER",
  "isStaff": true,
  "branchId": "branch_id",
  "branchName": "Nama Cabang",
  "isGlobalAccess": false,
  "additionalAccess": [{ "branchId": "...", "branchName": "..." }]
}
```

> [!WARNING]
> Session disimpan sebagai JSON plain-text di cookie `httpOnly`. Tidak ada enkripsi/signing (JWT). Rentan terhadap manipulasi jika ada XSS yang lolos, meskipun `httpOnly` mencegah akses JavaScript langsung.

---

## 5. 🛡️ Middleware Proteksi

**File:** `middleware.ts`

```
Matcher: /super-admin/:path*, /admin/:path*, /api/admin/:path*
```

### Flow Middleware:

```
Request masuk
  ↓
[1] /menu + ?order_id  → Redirect ke /ticket/:id
  ↓
[2] /super-admin/*
    ├── Tidak ada cookie super_admin_session → Redirect /super-admin/login
    └── Ada cookie + akses login page → Redirect ke /super-admin/dashboard
  ↓
[3] /admin/* atau /api/admin/*
    ├── Tidak ada staff_session & super_admin_session → 401 / Redirect /login
    └── Ada session + ada ?branchId di query
        ├── isGlobalAccess → Lolos
        ├── session.branchId === targetBranchId → Lolos
        ├── session.additionalAccess termasuk branchId → Lolos
        └── Tidak cocok → 403 / Redirect /unauthorized
```

> [!NOTE]
> Middleware hanya cek **keberadaan cookie** untuk `/super-admin`, tidak memvalidasi isi cookie. Validasi isi dilakukan di API handler via `getManagementSession()`.

---

## 6. 📡 Audit API Flow: System Management

### 6.1 Branch Management

#### `GET /api/admin/branches`
```
Auth Check → getManagementSession()
  ↓ ADMIN → Ambil semua branch
  ↓ MANAGER → Ambil branch sesuai allowedBranchIds (home + extra)
  ↓ Return: Branch[]
```

#### `POST /api/admin/branches`
```
Auth Check → harus ADMIN (Super Admin only)
  ↓ Validasi: code & name wajib ada
  ↓ prisma.branch.create({ code, name, address, phone, lat, lon, maxRadius, isActive, openingHours })
  ↓ Return: Branch baru | 400 jika code duplikat (P2002)
```

#### `PUT /api/admin/branches/[id]`
```
Auth Check → harus ADMIN
  ↓ Update semua field branch: code, name, address, phone, lat, lon, maxRadius, isActive, openingHours
  ↓ Return: Branch terupdate
```

#### `DELETE /api/admin/branches/[id]`
```
Auth Check → harus ADMIN
  ↓ prisma.branch.delete({ id })
  ↓ Return: { success: true } | 400 jika ada relasi aktif (P2003)
```

#### `GET /api/branches` *(Public — tanpa auth)*
```
Ambil semua branch aktif (isActive: true)
  ↓ Return: Branch[] (tanpa data sensitif, hanya id, name, address, phone, lat, lon, openingHours)
```

---

### 6.2 Employee Management

#### `GET /api/admin/employees`
```
Auth Check → getManagementSession()
  ↓ ADMIN:
      ?branchId → filter by branchId
      tanpa branchId → semua employee
  ↓ MANAGER:
      ?branchId (dalam akses) → filter by branchId
      tanpa branchId → hanya employee di allowedBranchIds
      Note: MANAGER tidak bisa lihat role ADMIN
  ↓ Include: branch info, accessibleBranches, _count.attendances
  ↓ Return: Employee[]
```

#### `POST /api/admin/employees`
```
Auth Check → getManagementSession()
  ↓ Validasi role restrictions:
      MANAGER tidak bisa buat role ADMIN
      MANAGER hanya bisa assign ke allowedBranch
      MANAGER tidak bisa set isGlobalAccess atau accessibleBranchIds
  ↓ Validasi: branchId wajib ada & valid di DB
  ↓ Generate ID sekuensial: ambil lastEmployee WHERE id LIKE 'EMP-%' ORDER BY id DESC
      → Increment: EMP-001, EMP-002, ...
  ↓ prisma.employee.create({
        id: newId, name, whatsapp, pin, role, branchId,
        isGlobalAccess, accessibleBranches: { create: [...branchIds] }
    })
  ↓ Return: Employee baru (201)
```

> [!CAUTION]
> **Bug Potensial:** Generate ID sekuensial dengan `findFirst ORDER BY id DESC` bisa race condition jika ada 2 request bersamaan. Bisa menghasilkan ID duplikat → insert gagal.

#### `PATCH /api/admin/employees`
```
Auth Check → getManagementSession()
  ↓ Parsing action dari body: RESET_DEVICE | TOGGLE_STATUS | UPDATE_ACCESS | UPDATE_PROFILE
  ↓
  [RESET_DEVICE]
    → updateData = { deviceId: null }
    
  [TOGGLE_STATUS]
    → Ambil isActive saat ini → toggle (!current.isActive)
    
  [UPDATE_ACCESS] (Super Admin only)
    → Validasi branchId baru
    → updateData = { branchId, isGlobalAccess }
    → accessibleBranches: { deleteMany: {}, create: [...newBranchIds] }
    
  [UPDATE_PROFILE]
    → updateData = { name, whatsapp, role, branchId, pin? }
    → Jika ada perubahan ID (oldId → id baru):
        Cek apakah ID baru sudah ada
        Set updateData.id = id baru
  ↓ prisma.employee.update({ where: { id: targetId }, data: updateData })
  ↓ Return: Employee terupdate
```

#### `DELETE /api/admin/employees`
```
Auth Check → getManagementSession()
  ↓ Validasi: id wajib ada
  ↓ MANAGER: cek employee dalam allowedBranch, tidak bisa hapus ADMIN
  ↓ prisma.employee.delete({ id })
      → Cascade: EmployeeAccess & Attendance ikut terhapus (skema onDelete: Cascade)
  ↓ Return: { success: true }
```

---

### 6.3 Settings Management

#### `GET /api/admin/settings`
```
Auth Check → Super Admin only
  ↓ prisma.settings.findFirst()
  ↓ Return: Settings | { adminName: 'Super Admin' } jika belum ada
```

#### `POST /api/admin/settings`
```
Auth Check → Super Admin only
  ↓ Body: { adminName }
  ↓ Upsert logic:
      Ada record → prisma.settings.update()
      Belum ada → prisma.settings.create()
  ↓ Return: Settings terupdate
```

> [!NOTE]
> Model Settings sudah dipersempit. Field seperti `storeName`, `storeAddress`, `latitude/longitude` dipindah ke model Branch. Settings hanya menyimpan `adminName` global.

---

## 7. 📡 Audit API Flow: Absensi (Attendance)

### 7.1 Staff: Cek Status Absensi Hari Ini

#### `GET /api/attendance/status?employeeId=EMP-XXX`
```
Validasi: employeeId wajib ada
  ↓ prisma.employee.findUnique({ id: employeeId })
      → 404 jika tidak ada
      → 403 jika isActive = false
  ↓ Hitung startOfDay & endOfDay (server time, TODAY)
  ↓ prisma.attendance.findFirst({
        WHERE: { employeeId, timestamp: { gte: startOfDay, lt: endOfDay } }
        ORDER: timestamp DESC
    })
  ↓ Tentukan status:
      Tidak ada record → "NOT_CLOCKED_IN"
      Record terakhir = CLOCK_IN → "CLOCKED_IN"
      Record terakhir = CLOCK_OUT → "CLOCKED_OUT"
  ↓ Return: { status, lastClockIn, serverTime }
```

---

### 7.2 Staff: Clock In / Clock Out

#### `POST /api/attendance/clock`

**Request Body:**
```json
{
  "employeeId": "EMP-001",
  "type": "CLOCK_IN" | "CLOCK_OUT",
  "photoBase64": "data:image/jpeg;base64,...",
  "deviceId": "fingerprint-hash",
  "latitude": -6.2088,
  "longitude": 106.8456
}
```

**Flow Lengkap:**

```
[1] Validasi Input
    ↓ Cek: employeeId, type, photoBase64, deviceId wajib ada
    ↓ prisma.employee.findUnique({ id, include: { branch } })
        → 404 jika tidak ada
        → 403 jika isActive = false

[2] Device Fingerprint Check
    ↓ employee.deviceId === null
        → Bind device: prisma.employee.update({ deviceId })
    ↓ employee.deviceId !== deviceId
        → ALLOW tapi set deviceWarning (tidak block!)
        → Warning: "Anda masuk dari device lain. Hubungi admin..."

[3] Validasi Geofencing (Branch-Based)
    ↓ Ambil branch.latitude, branch.longitude, branch.maxRadius
    ↓ Hitung jarak (Haversine Formula)
    ↓ Jarak > maxRadius → 403 "Diluar jangkauan {branch.name}. Jarak: Xm (Max: Ym)"
    ↓ Branch belum punya koordinat → Skip geofencing (log warning)

[4] Upload Foto ke Supabase Storage
    ↓ Bersihkan header base64 (data:image/jpeg;base64,)
    ↓ Convert ke Buffer
    ↓ Filename: att-{safeName}-{timestamp}.jpg
    ↓ supabaseAdmin.storage.from('attendance-photos').upload(filename, buffer)
        → 500 jika upload gagal
    ↓ Get public URL dari Supabase

[5] Simpan Record ke Database
    ↓ prisma.attendance.create({
          employeeId,
          branchId: employee.branchId,  ← denormalized dari employee
          type,
          timestamp: new Date(),        ← SERVER TIME (tidak dari client)
          photoUrl,
          latitude, longitude,
          deviceId,
          status: 'APPROVED'            ← Auto-approve
      })

[6] Return Response
    ↓ { success: true, attendance, message, warning? }
```

---

### 7.3 Admin: Rekap Absensi Per Tanggal

#### `GET /api/admin/attendance?date=YYYY-MM-DD`

```
Auth Check → getManagementSession()
  ↓ ADMIN → Akses semua cabang
  ↓ MANAGER → Hanya allowedBranchIds
  ↓ Validasi: date parameter wajib ada
  ↓ Hitung startOfDay (00:00:00) & endOfDay (23:59:59) dari date param
  ↓ Build whereClause:
      { timestamp: { gte: startOfDay, lte: endOfDay } }
      + jika MANAGER: { branchId: { in: allowedBranchIds } }
  ↓ prisma.attendance.findMany({
        where: whereClause,
        include: { employee: { select: { name, role } } },
        orderBy: { timestamp: 'desc' }
    })
  ↓ Return: Attendance[] (dengan nama & role karyawan)
```

---

## 8. 🔄 Flow Absensi Karyawan (End-to-End)

```
Staff buka /attendance
  │
  ├─ LocalStorage ada tiknol_employee_id?
  │     ├─ YA → fetch GET /api/attendance/status?employeeId=EMP-XXX
  │     │         → Set status: NOT_CLOCKED_IN | CLOCKED_IN | CLOCKED_OUT
  │     └─ TIDAK → Tampil form login (input Employee ID)
  │                  → POST EmpID ke /api/attendance/status (verifikasi)
  │                  → Simpan ke LocalStorage jika valid
  │
  ├─ Tekan tombol MASUK / PULANG
  │     → Buka kamera (CameraCapture component)
  │     → Ambil foto (Base64)
  │
  └─ handleClockAction(photoBase64)
        │
        ├─ [Step 1] getDeviceFingerprint() → FingerprintJS hash
        ├─ [Step 2] navigator.geolocation.getCurrentPosition()
        └─ [Step 3] POST /api/attendance/clock
                      → Validasi employee & device
                      → Cek geofencing
                      → Upload foto ke Supabase
                      → Simpan record
                      → Return success/error + warning
```

---

## 9. 🔄 Flow Login Management (End-to-End)

```
Admin/Manager buka /super-admin/login
  │
  └─ Input PIN → POST /api/auth/super-admin/login
        │
        ├─ Cari employee WHERE pin = PIN AND role IN (ADMIN, MANAGER) AND isActive = true
        │     → Jika ketemu: set sessionData dari DB
        ├─ Tidak ketemu → Cek PIN === MASTER_PIN (env: SUPER_ADMIN_PIN)
        │     → Jika cocok: set sessionData hard-coded ADMIN
        └─ Jika tidak ada yang cocok → 401 Invalid Credentials
        │
        └─ Set Cookie: super_admin_session = JSON.stringify(sessionData)
              httpOnly: true, maxAge: 86400 (1 hari)
```

---

## 10. 🌍 Environment Variables

| Variable | Kegunaan | Status |
|---|---|---|
| `DATABASE_URL` | Koneksi PostgreSQL (dengan pooling) | ✅ Local aktif |
| `DIRECT_URL` | Koneksi langsung untuk Prisma migrate | ✅ Local aktif |
| `NEXT_PUBLIC_SUPABASE_URL` | Supabase project URL | ⚠️ Di-comment (cloud backup) |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Supabase anon key | ⚠️ Di-comment |
| `SUPABASE_SERVICE_ROLE_KEY` | Supabase admin untuk upload storage | ⚠️ Di-comment |
| `MIDTRANS_SERVER_KEY` | Midtrans server key (Sandbox) | ✅ Ada |
| `MIDTRANS_CLIENT_KEY` | Midtrans client key (Sandbox) | ✅ Ada |
| `SUPER_ADMIN_PIN` | PIN master login admin | ❌ Tidak ada di .env (default '000000') |
| `DUITKU_MERCHANT_KEY` | Duitku payment gateway | ✅ Ada |
| `DUITKU_SANDBOX` | Mode sandbox Duitku | ✅ `"true"` |

> [!CAUTION]
> **Kritis:** `SUPER_ADMIN_PIN` tidak di-set di `.env`. Default fallback `'000000'` sangat berbahaya di production! Pastikan set PIN yang kuat sebelum deploy.

> [!CAUTION]
> **Kritis:** Supabase credentials di-comment. Upload foto absensi akan gagal di environment saat ini karena `supabaseAdmin` tidak akan punya valid credentials.

---

## 11. 🔍 Temuan & Rekomendasi

### ⚠️ Keamanan

| # | Temuan | Risiko | Rekomendasi |
|---|---|---|---|
| 1 | Session cookie tidak di-sign/encrypt | Medium | Gunakan JWT signed (jose/jsonwebtoken) atau NextAuth |
| 2 | `SUPER_ADMIN_PIN` default `'000000'` | **Tinggi** | Wajib set di `.env` sebelum production |
| 3 | Supabase credentials di-comment | **Tinggi** | Aktifkan kembali atau siapkan alternatif storage lokal |
| 4 | Device mismatch hanya **warning**, tidak block | Low | Pertimbangkan opsi "lock after X mismatch" untuk keamanan lebih |
| 5 | Login staf hanya pakai Employee ID (tanpa password/PIN) | Medium | Tambahkan PIN verifikasi untuk login staf ke absensi |

### 🐛 Bug / Masalah Potensial

| # | Temuan | Dampak |
|---|---|---|
| 1 | **Race condition** generate Employee ID | Duplikat ID jika 2 request POST bersamaan |
| 2 | Waktu server untuk absensi pakai `new Date()` tanpa timezone info | Bisa inkonsisten jika server beda timezone dengan user |
| 3 | `Settings` model hampir kosong (hanya `adminName`) | Tidak berguna banyak, bisa diganti state di memory |
| 4 | Tidak ada pagination di `GET /api/admin/employees` | Bisa lambat jika karyawan banyak |

### ✅ Yang Sudah Bagus

- **Geofencing per cabang** sudah bekerja dengan Haversine formula
- **Branch-based access control** di API layer sudah konsisten
- **Server timestamp** untuk absensi (tidak pakai waktu client)
- **Denormalized `branchId`** di tabel Attendance untuk query performance
- **Cascade delete** di relasi EmployeeAccess & Attendance sudah dikonfigurasi
- **Middleware** melindungi semua route `/api/admin/*` secara menyeluruh
- **PWA support** untuk halaman absensi (bisa di-install di HP)

---

## 12. 📁 Struktur File Kunci

```
app/
├── api/
│   ├── auth/
│   │   ├── super-admin/login/route.ts    → Login admin/manager (PIN-based)
│   │   ├── super-admin/logout/route.ts   → Logout admin
│   │   ├── staff/login/route.ts          → Login staf (EmployeeID-based)
│   │   └── staff/logout/route.ts         → Logout staf
│   ├── attendance/
│   │   ├── clock/route.ts               → POST: Clock in/out karyawan
│   │   └── status/route.ts              → GET: Cek status absensi hari ini
│   ├── admin/
│   │   ├── attendance/route.ts           → GET: Rekap absensi (auth required)
│   │   ├── branches/route.ts             → GET+POST cabang
│   │   ├── branches/[id]/route.ts        → PUT+DELETE cabang by ID
│   │   ├── employees/route.ts            → GET+POST+PATCH+DELETE karyawan
│   │   └── settings/route.ts            → GET+POST pengaturan global
│   └── branches/route.ts                → GET cabang aktif (public)
├── (management)/super-admin/
│   ├── layout.tsx                        → Sidebar layout + session provider
│   ├── attendance/page.tsx              → Halaman rekap absensi (UI)
│   ├── employees/page.tsx               → Halaman manajemen karyawan (UI)
│   ├── branches/page.tsx                → Halaman manajemen cabang (UI)
│   └── settings/page.tsx               → Halaman pengaturan sistem (UI)
├── (staff)/attendance/page.tsx           → Halaman absensi karyawan (UI)
├── middleware.ts                          → Auth & branch access protection
├── lib/
│   ├── managementSession.ts             → Helper: parse & validate session admin
│   ├── prisma.ts                        → Prisma client singleton
│   ├── supabaseAdmin.ts                 → Supabase admin client
│   └── fingerprint.ts                   → Device fingerprint helper
└── prisma/schema.prisma                  → Skema database lengkap
```
