# DOKUMENTASI SISTEM AKHIR — TITIK NOL RESERVE WEB

> Penulis: **Salmin Rasidin Thahir** — NIM 195150707111021, Filkom UB 2026
> Tema Skripsi: *Sistem Absensi Karyawan Berbasis Web dengan Validasi Browser Fingerprinting + Geofencing (Anti-Fraud Multi-Layer)*
> Dokumen ini merefleksikan repo **setelah pembersihan out-of-scope** (Opsi 1.5).

---

## 1. Batasan & Cakupan Sistem

Setelah pembersihan Opsi 2b, repo hanya berisi **tiga kategori fungsional** dan **skema 100% in-scope**:

| Kategori | Status | Keterangan |
|---|---|---|
| **A. Absensi Karyawan Multi-Layer Security** | IN-SKOP | Inti skripsi: device fingerprint + geofencing + foto + anti-replay + brute-force lockout |
| **B. Manajemen Sistem (Super-Admin)** | IN-SKOP | Dashboard absensi, employees, branches, attendance recap, settings — fokus 100% pada operasi absensi & keamanan |
| **C. Landing Page Publik + Menu Display-Only** | OUT-SKOP (dipertahankan untuk branding) | `/` landing 4 outlet + Google Maps, `/menu` tampilan produk per-cabang **tanpa cart/checkout** |

### Skema Database Pasca Opsi 2b (100% In-Scope)

7 model dipertahankan: `Branch`, `Employee`, `EmployeeAccess`, `Attendance`, `AuditLog`, `LoginAttempt`, `Settings`. 4 enum: `EmployeeRole`, `AttendanceType`, `AttendanceStatus`, `FraudType`.

5 model konteks bisnis **dihapus** dari `prisma/schema.prisma`:
- `Product`, `ProductBranch` (menu kafe)
- `Order` (pemesanan customer)
- `Voucher` + enum `VoucherType` (promo/diskon)
- `Shift` (cashier open/close)

**Belum dieksekusi ke DB**: `npx prisma migrate dev --name drop_business_tables` untuk generate migration SQL `DROP TABLE` di Postgres. Lihat instruksi di section "Migrasi DB" di akhir dokumen ini.

### Halaman Demo Enterprise yang Dihapus
- `/super-admin/revenue` — grafik pendapatan dari `Order` (tidak relevan)
- `/super-admin/vouchers` — CRUD voucher (tidak relevan)
- `/api/admin/revenue`, `/api/admin/vouchers/*` — endpoint terkait

### Dashboard Absensi Baru (Rebuilt)
`/super-admin/dashboard` direbuild untuk fokus 100% pada:
- Staff hadir hari ini (CLOCK_IN tanpa CLOCK_OUT)
- Total absensi harian
- Fraud events hari ini + unresolved
- Akun terkunci (brute-force) + suspended (device mismatch)
- Distribusi clock-in per jam
- Cabang aktif

---

## 2. Tech Stack

| Lapis | Teknologi | File pembuktian |
|---|---|---|
| Framework | Next.js 15 (App Router) + React 19 | `package.json:25-31` |
| Bahasa | TypeScript 5 | `tsconfig.json` |
| Styling | Tailwind CSS 4 + `clsx` + `tailwind-merge` | `postcss.config.mjs` |
| Animasi | framer-motion | `app/components/ThemeToggle.tsx` |
| ORM/DB | Prisma 5.10 → PostgreSQL (Supabase, pooled + direct) | `prisma/schema.prisma:6-10` |
| Object Storage | Supabase Storage (bucket `attendance-photos`, `product-images`) | `lib/supabaseAdmin.ts`, `supabase_dump.sql` |
| Realtime | Supabase Realtime (postgres_changes) | dipakai di `app/api/admin/...` (langsung via client) |
| Auth | `jose` JWT HS256 (24j), `bcryptjs` cost-10 PIN hash | `lib/session.ts`, `lib/hash.ts` |
| Device ID | `@fingerprintjs/fingerprintjs` v5 | `lib/fingerprint.ts` |
| PWA | `next-pwa` + `workbox-webpack-plugin` | `next.config.ts` |
| Komponen UI | `lucide-react`, `recharts`, `qrcode.react`, `driver.js` onboarding, `next-themes` | `package.json:14-33` |
| Test | Jest 30 + ts-jest (unit/integration) | `jest.config.ts` |
| Load Test | JMeter 5.6.3 | `jmeter.log` |
| Usability | SUS + UAT Likert | `kuesioner/` |

---

## 3. Database ERD & Schema

Sumber: `prisma/schema.prisma`. Provider `postgresql`, koneksi via env `DATABASE_URL` (pooler) + `DIRECT_URL` (direct).

### 3.1 ERD (Mermaid)

```mermaid
erDiagram
    Branch ||--o{ Employee : employs
    Branch ||--o{ EmployeeAccess : grants
    Branch ||--o{ Attendance : tracks
    Branch ||--o{ Shift : operates
    Branch ||--o{ ProductBranch : stocks
    Branch ||--o{ Order : receives
    Branch ||--o{ Voucher : "restricts (JSON)"

    Employee ||--o{ EmployeeAccess : "extra access"
    Employee ||--o{ Attendance : punches
    Employee ||--o{ AuditLog : triggers
    Employee ||--o{ LoginAttempt : attempts

    Product ||--o{ ProductBranch : "M:N"
    Voucher ||--o{ Order : discount

    Settings "singleton" }o--|| Branch : "defaults radius"

    Branch {
        string id PK "EMP-XXX / cuid"
        string code UK "JKT-01"
        string name
        string address
        string phone
        float  latitude
        float  longitude
        float  maxRadius "meter - geofence"
        bool   isActive
        json   openingHours
    }
    Employee {
        string id PK
        string branchId FK "home branch"
        string name
        string whatsapp UK
        string pin "bcrypt hash - admin only"
        enum   role "STAFF|MANAGER|ADMIN"
        string deviceId "FingerprintJS visitorId"
        bool   isActive
        bool   isGlobalAccess
        int    failedAttempts
        datetime lockedUntil
        int    mismatchCount
        datetime lastMismatchAt
        datetime suspendedUntil
        datetime lastFraudAt
    }
    EmployeeAccess {
        string id PK
        string employeeId FK
        string branchId FK
    }
    Attendance {
        string id PK
        string branchId FK
        string employeeId FK
        enum   type "CLOCK_IN|CLOCK_OUT"
        datetime timestamp
        string photoUrl "Supabase"
        float  latitude
        float  longitude
        float  gpsAccuracy
        bool   isMockLocation
        string deviceId
        string nonce UK "anti-replay"
        enum   status "PENDING|APPROVED|REJECTED|CORRECTED"
        string notes
    }
    AuditLog {
        string id PK
        string employeeId FK
        string branchId
        string attendanceId
        enum   fraudType "8 kategori"
        datetime timestamp
        json   details
        string ipAddress
        bool   resolved
        string resolvedBy
        string resolutionNotes
    }
    LoginAttempt {
        string id PK
        string employeeId FK
        string ipAddress
        bool   success
        datetime attemptedAt
    }
    Settings {
        string id PK
        string adminName
        float  defaultGeofenceRadius
        float  gpsAccuracyThreshold
        bool   rejectMockLocation
        int    maxPhotoBytes
        bool   maintenanceMode
        int    maxLoginAttempts
        int    lockoutDurationMs
        int    maxDeviceMismatches
        int    mismatchWindowMs
        int    mismatchSuspendMs
        bool   nonceDisabled
    }
    Product {
        string id PK
        string name
        string description
        int    price
        string image
        string category
        bool   hasCustomization
        json   customizationOptions
    }
    ProductBranch {
        string id PK
        string productId FK
        string branchId  FK
        bool   isAvailable
        int    branchPrice
    }
    Order {
        string id PK
        string branchId FK
        string customerName
        string whatsapp
        int    subtotal
        int    discountAmount
        int    totalAmount
        json   items
        string orderType "DINE_IN|TAKE_AWAY"
        string status "PENDING|PAID|PREPARING|READY|COMPLETED|FAILED"
        string snapToken
        string orderSource "WEB_CUSTOMER|CASHIER_POS"
        string paymentType
        string voucherId FK
    }
    Voucher {
        string id PK
        string code UK
        string name
        enum   type "PERCENTAGE|FIXED_AMOUNT|FREE_ITEM|BUY_X_GET_Y"
        float  value
        float  minPurchase
        float  maxDiscount
        int    usageLimit
        int    usageCount
        int    perUserLimit
        datetime validFrom
        datetime validUntil
        bool   active
        json   applicableItems
        json   applicableCategories
        json   applicableBranches
        string happyHourStart
        string happyHourEnd
    }
    Shift {
        string id PK
        string branchId FK
        string cashierName
        datetime startTime
        datetime endTime
        int    startCash
        int    expectedCash
        int    actualCash
        int    difference
        string status "OPEN|CLOSED"
    }
```

### 3.2 Tabel In-Skop (Definisi)

**`Branch`** — inti multi-branch. Field `latitude`/`longitude`/`maxRadius` = input geofence (Haversine).
**`Employee`** — karyawan + field anti-fraud (`failedAttempts`, `lockedUntil`, `mismatchCount`, `suspendedUntil`, `lastFraudAt`) + `deviceId` (FingerprintJS binding) + RBAC flags (`role`, `isGlobalAccess`).
**`EmployeeAccess`** — junction M:N untuk multi-branch access (sebagian cabang selain home branch).
**`Attendance`** — bukti absensi: photo, GPS (`latitude`/`longitude`/`gpsAccuracy`/`isMockLocation`), `deviceId` snapshot, `nonce` (constraint `@@unique`) anti-replay, `status` (PENDING jika anomali non-blocking, APPROVED/REJECTED/CORRECTED admin).
**`AuditLog`** — sink fraud events, basis metrik **Detection Rate** & **False Positive Rate** (Bab 3.6). Enum `FraudType` (8 jenis).
**`LoginAttempt`** — log upaya login admin/manager, basis brute-force lockout.

### 3.3 Tabel Out-of-Skop (Dihapus)

Model `Product`, `ProductBranch`, `Order`, `Voucher`, enum `VoucherType`, `Shift` sudah **dihapus dari `prisma/schema.prisma`** (Opsi 2b). Untuk mengeksekusi drop ke database PostgreSQL:

```bash
# 1. Pastikan backup dulu
pg_dump $DATABASE_URL > backup_before_drop_$(date +%Y%m%d).sql

# 2. Generate migration
npx prisma migrate dev --name drop_business_tables

# 3. Verifikasi
npx prisma studio
```

Migration yang akan dibuat Prisma akan mengeksekusi `DROP TABLE` + `DROP INDEX` untuk: `Product`, `ProductBranch`, `"Order"`, `Voucher`, `Shift`, dan `DROP TYPE "VoucherType"`.

> **Peringatan**: hapus tabel akan **menghilangkan semua data historis** kafe (menu, order, voucher). Lakukan hanya setelah yakin tidak perlu data historis.### 3.4 Enum

```prisma
enum EmployeeRole     { STAFF MANAGER ADMIN }
enum AttendanceType    { CLOCK_IN CLOCK_OUT }
enum AttendanceStatus  { PENDING APPROVED REJECTED CORRECTED }
enum VoucherType       { PERCENTAGE FIXED_AMOUNT FREE_ITEM BUY_X_GET_Y }
enum FraudType {
  BUDDY_PUNCHING DEVICE_MISMATCH REPLAY
  LOW_GPS_ACCURACY MOCK_LOCATION GEOFENCE_VIOLATION
  BRUTE_FORCE ACCOUNT_LOCKED
}
```

### 3.5 Migrations (`prisma/migrations/`)

| Folder | Tujuan |
|---|---|
| `20260123111120_/` | Init: tabel Order |
| `20260127225207_add_shift_table` | Tabel Shift (cashier open/close) |
| `20260128162454_add_voucher_system` | VoucherType enum, Order.discountAmount, Voucher |
| `20260128193501_add_order_type_field` | Order.orderType default DINE_IN |
| `20260129121846_add_advanced_voucher_rules` | Voucher.applicableCategories, happyHour |
| `20260129165359_add_product_customization` | Product.customizationOptions JSONB, hasCustomization |
| `20260210055642_add_employee_access_control` | **Breaking**: drop global isAvailable, add Order.branchId required, multi-branch RBAC |

---

## 4. Arsitektur Sistem

```
┌─────────────────────────────────────────────────────────────────────────┐
│                          BROWSER / PWA CLIENT                            │
├──────────────────┬─────────────────────┬──────────────────────────────────┤
│  Public (publik) │   Staff Attendance  │      Super-Admin (mgmt)          │
│  /  (landing)    │  /attendance (PWA)  │  /super-admin/* (dashboard)      │
│  /menu (display) │  CameraCapture +    │  Sidebar + MobileNav             │
│                  │  FingerprintJS +    │  Recharts + Suspense skeletons   │
│                  │  Geolocation API    │                                  │
└────────┬─────────┴──────────┬──────────┴──────────────┬─────────────────────┘
         │                    │                          │
         │ HTTPS + cookies    │ JWT (staff_session)      │ JWT (super_admin_session)
         │                    │ + nonce + base64 photo   │
         ▼                    ▼                          ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                     NEXT.JS 15 APP ROUTER (server)                      │
│  middleware.ts:  rate-limit + RBAC gate + branch-access gate            │
│  app/api/*  route handlers (jose verify, Prisma, Supabase admin)        │
└────────┬────────────────────────────────────────┬──────────────────────┘
         │                                        │
         ▼                                        ▼
┌────────────────────────┐               ┌──────────────────────────────┐
│  PostgreSQL (Supabase) │               │   Supabase Storage           │
│  via Prisma Client     │               │   attendance-photos bucket   │
│  (pooler + direct)     │               │   product-images bucket       │
└────────────────────────┘               └──────────────────────────────┘
```

---

## 5. Flow Sistem

### 5.1 Flow A — Absensi Karyawan (Multi-Layer Security)

Dipusatkan di `POST /api/attendance/clock` (`app/api/attendance/clock/route.ts:52`) + halaman `app/(staff)/attendance/page.tsx`.

```mermaid
sequenceDiagram
    autonumber
    participant U as Karyawan (/attendance PWA)
    participant M as Middleware
    participant A as /api/attendance/clock
    participant DB as Prisma/Postgres
    participant S as Supabase Storage
    participant L as AuditLog

    U->>U: Masukkan Employee ID (localStorage)
    U->>A: GET /api/attendance/status?employeeId=
    A-->>U: { status: NOT_CLOCKED_IN | CLOCKED_IN | CLOCKED_OUT }
    U->>U: Buka CameraCapture (rear cam, watermark, JPEG 0.65)
    U->>U: Jalankan FingerprintJS → deviceId
    U->>U: navigator.geolocation.getCurrentPosition(accuracy:high) → lat/lng/acc/isMock
    U->>U: Generate nonce (crypto.randomUUID)
    M->>A: Rate-limit check (30/15m per IP:path)
    U->>A: POST /clock {employeeId, type, photoBase64, deviceId, lat, lng, accuracy, isMock, nonce}

    A->>DB: lookup Employee (+ suspendedUntil, isActive)
    A-->>U: 403 if !isActive / suspended
    A->>DB: unique(nonce) check
    A->>L: FraudType.REPLAY jika nonce duplikat → 409
    A->>A: Device Layer 2 — jika deviceId == null → bind; else mismatch counter (rolling window)
    A->>L: FraudType.DEVICE_MISMATCH bila mismatch
    A->>DB: if mismatchCount >= maxDeviceMismatches → suspendedUntil = now + mismatchSuspendMs → 403
    A->>A: Geofence Layer 3 — accuracy vs gpsAccuracyThreshold (50m)
    A->>L: FraudType.LOW_GPS_ACCURACY bila > threshold → 403
    A->>A: isMock flag → reject if rejectMockLocation (AuditLog.MOCK_LOCATION) else PENDING
    A->>A: Haversine(lat/lng, branch.lat/lng) vs branch.maxRadius
    A->>L: FraudType.GEOFENCE_VIOLATION bila > radius → 403
    A->>S: Upload photo (≤ maxPhotoBytes 512KB) — graceful fallback A6 bila gagal
    A->>DB: INSERT Attendance (status APPROVED bila bersih / PENDING bila non-blocking anomaly)
    A->>L: Audit log final (bila ada event) + employee.lastFraudAt
    A-->>U: { success, status, warning? }
```

**Layer aman ringkas**:

| Layer | Mekanisme | Konfig (default `Settings`) |
|---|---|---|
| Anti-replay (Gap #10) | `nonce` unique constraint | `nonceDisabled=false` |
| L1 Identity | `isActive` + `suspendedUntil` lockout | — |
| L2 Device | FingerprintJS bind + mismatch counter | `maxDeviceMismatches=3`, `mismatchWindow=24h`, `suspend=1h` |
| L3 Geofence | GPS accuracy threshold + mock flag + Haversine radius | `gpsAccuracyThreshold=50m`, `rejectMockLocation=true`, `defaultGeofenceRadius=100m` |
| L4 Foto | base64 ≤ 512KB → Supabase | `maxPhotoBytes=524288` |

### 5.2 Flow B — Login Super-Admin (Brute-Force Lockout)

`POST /api/auth/super-admin/login` (`app/api/auth/super-admin/login/route.ts:17`).

```mermaid
sequenceDiagram
    autonumber
    participant U as Admin (/super-admin/login)
    participant M as Middleware (rate-limit)
    participant A as /api/auth/super-admin/login
    participant DB as Prisma
    participant L as AuditLog

    U->>M: POST { pin }
    M->>M: IP rate-limit (AUTH_CONFIG 30/15m)
    M->>A: forward
    A->>DB: count LoginAttempt by IP in lockoutDurationMs (15m)
    A-->>U: 423 + Retry-After jika >= maxLoginAttempts(5) + AuditLog.ACCOUNT_LOCKED
    A->>DB: iterate Employee role ADMIN/MANAGER → verifyPin (bcrypt)
    alt match
      A->>DB: reset failedAttempts, INSERT LoginAttempt success
      A->>A: signManagementSession (jose HS256, 24h, aud=titiknol-reserve, iss=titiknol-auth)
      A-->>U: Set-Cookie super_admin_session (httpOnly, secure, sameSite=lax) → 200 { user }
    else no match
      A->>DB: INSERT LoginAttempt fail
      A->>L: AuditLog.BRUTE_FORCE bila cross threshold
      A-->>U: 401 { message }
    end
```

Master fallback: env `SUPER_ADMIN_PIN` (default `000000`) atau hashed `MASTER_PIN_HASH`.

### 5.3 Flow C — Landing + Menu Display

```mermaid
flowchart LR
    L["/ (landing)"] -- "EXPLORE MENU" --> M["/menu"]
    M --> BC["BranchContext (client)"]
    BC -- "consent GPS" --> HAV["Haversine → nearestBranch"]
    BC -- "manual" --> SEL["BranchSelector modal"]
    BC -- "localStorage 6h" --> PERSIST
    M --> APIP["GET /api/products?branchId="]
    APIP --> GRID["Product grid display-only\n(no cart, no checkout)"]
```

Landing footer Lock icon → modal `showAdminGate` → link tunggal `/super-admin/login` (setelah pembersihan, link POS staff dihapus).

---

## 6. Backend — Peta Endpoint Akhir

### 6.1 Public (tanpa login)
| Route | Method | File | Tujuan |
|---|---|---|---|
| `/api/branches` | GET | `app/api/branches/route.ts:7` | Daftar `Branch` aktif (utk BranchSelector & VoucherFormModal) |
| `/api/products` | GET | `app/api/products/route.ts:6` | Produk + harga per-branch (untuk `/menu` display) |

### 6.2 Attendance (karyawan, dipacetu rate-limit ATT 30/15m)
| Route | Method | File | Tujuan |
|---|---|---|---|
| `/api/attendance/clock` | POST | `app/api/attendance/clock/route.ts:52` | Clock-in/out + validasi 4-layer |
| `/api/attendance/status` | GET | `app/api/attendance/status/route.ts:4` | Status hari-ini employee |

### 6.3 Super-Admin Auth
| Route | Method | File | Tujuan |
|---|---|---|---|
| `/api/auth/super-admin/login` | POST | `app/api/auth/super-admin/login/route.ts:17` | PIN + brute-force lockout |
| `/api/auth/super-admin/me` | GET | `app/api/auth/super-admin/me/route.ts:4` | Payload sesi saat ini |
| `/api/auth/super-admin/logout` | POST | `app/api/auth/super-admin/logout/route.ts:4` | Hapus cookie |

### 6.4 Management API (`/api/admin/*`, JWT-gated, branch-access gate)
| Route | Method | File | Tujuan |
|---|---|---|---|
| `/api/admin/attendance` | GET | `route.ts:5` | Rekap attendance by `?date=` |
| `/api/admin/attendance/[id]` | PATCH | `route.ts:14` | Correct status PENDING/APPROVED/REJECTED/CORRECTED + notes |
| `/api/admin/audit-stats` | GET | `route.ts:12` | Detection-rate metrics dari AuditLog |
| `/api/admin/branches` | GET/POST | `route.ts:8,32` | List/create branch (super-admin only untuk POST) |
| `/api/admin/branches/[id]` | PUT/DELETE | `route.ts:8,40` | Update/delete (super-admin only) |
| `/api/admin/employees` | GET/POST/PATCH/DELETE | `route.ts:7,71,170,291` | CRUD + action RESET_DEVICE/TOGGLE_STATUS/UPDATE_ACCESS/UPDATE_PROFILE |
| `/api/admin/revenue` | GET | `route.ts:8` | Revenue summary (filter date, branch) — demo B |
| `/api/admin/settings` | GET/POST | `route.ts:22,39` | Fraud-config knobs (super-admin only) |
| `/api/admin/vouchers` | GET/POST | `route.ts:7,47` | Voucher CRUD (super-admin only) — demo B |
| `/api/admin/vouchers/[id]` | GET/PUT/DELETE | `route.ts:7,47,93` | Detail/update/soft-delete — demo B |
| `/api/admin/vouchers/analytics` | GET | `route.ts:7` | Voucher usage stats demo B |

### 6.5 Dashboard
| Route | Method | File | Tujuan |
|---|---|---|---|
| `/api/super-admin/dashboard` | GET | `route.ts:5` | Cards: revenue/activeStaff/orders + hourly traffic + topSelling |

### 6.6 Middleware Gate (`middleware.ts`)
- Semua `/api/*` → in-memory rate limiter (`lib/rateLimiter.ts`):
  - AUTH 30/15m, ATTENDANCE 30/15m, ADMIN 100/15m, default 200/15m.
- `/super-admin/:path*` halaman → JWT cookie gate (redirect `/super-admin/login`).
- `/api/admin/:path*` → butuh `super_admin_session` **atau** `staff_session`; branch-access gate di `?branchId=` (staff hanya boleh home/global/additional; super-admin bypass via `accessibleBranchIds`).

---

## 7. RBAC Matrix

| Halaman / API | PUBLIC | STAFF (via staff_session) | MANAGER | ADMIN |
|---|:--:|:--:|:--:|:--:|
| `/`, `/menu` (display), `/api/branches`, `/api/products` | ✅ | ✅ | ✅ | ✅ |
| `/attendance`, `/api/attendance/*` | ✅* | ✅* | ✅* | ✅* |
| `/api/auth/super-admin/login` (PIN) | ✅ | ✅ | ✅ | ✅ |
| `/super-admin/dashboard` | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/attendance`, `/api/admin/attendance*` | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/employees`, `/api/admin/employees*` | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/revenue`, `/api/admin/revenue` | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/vouchers`, `/api/admin/vouchers*` | ❌ | ❌ | ❌ (AccessDenied) | ✅ |
| `/super-admin/branches`, `/api/admin/branches*` | ❌ | ❌ | ❌ | ✅ |
| `/super-admin/settings`, `/api/admin/settings` | ❌ | ❌ | ❌ | ✅ |
| `/api/admin/audit-stats` | ❌ | ❌ | ✅ | ✅ |

\* Attendance flow pakai Employee ID langsung (tanpa JWT) — `staff_session` hanya untuk admin POS (kini dihapus); per pembersihan, super-admin menjadi satu-satunya role yang memerlukan login persisten.

---

## 8. Komponen Frontend (Setelah Pembersihan)

### 8.1 Route Groups
| Group | Tujuan | Anak |
|---|---|---|
| `app/(public)/` | Landing + menu display (SEO metadata) | `page.tsx`, `menu/`, `layout.tsx`, `loading.tsx` |
| `app/(staff)/` | Halaman staff (noindex) | `attendance/`, `layout.tsx`, `loading.tsx` |
| `app/(management)/` | Manajemen super-admin | `super-admin/*`, `loading.tsx` |

### 8.2 Halaman Super-Admin (`app/(management)/super-admin/`)
| Rute | Tujuan | Gate |
|---|---|---|
| `login/` | PIN 6-digit | public |
| `dashboard/` | Cards revenue/staff/orders, hourly traffic, topSelling, system status | login |
| `attendance/` | Rekap harian + photo modal + GPS link + mock flag + correction workflow (PATCH APPROVED/REJECTED/CORRECTED) | login |
| `employees/` | CRUD staff/admin, home branch, global access toggle, accessible branches multi-select, RESET_DEVICE action | login |
| `branches/` | CRUD branch + `BranchFormModal` | ADMIN |
| `vouchers/` | Grid voucher cards + `VoucherFormModal` + `VoucherAnalytics` | ADMIN |
| `revenue/` | Recharts Bar/Pie/Area + filter today/7d/30d + branch drill-down + daily recap → receipt | login |
| `settings/` | Profile name + theme toggle + system status + logout | ADMIN |
| `manage/`, `team/` | Hub pages linking siblings | ADMIN / login |

### 8.3 Context Providers (`app/context/`, `app/components/`)
| Provider | State |
|---|---|
| `BranchContext.tsx` | `selectedBranch`, localStorage 6h expiry, Haversine `detectNearestBranch`, GPS consent, manual `BranchSelector` |
| `SuperAdminSessionProvider.tsx` | fetch `/api/auth/super-admin/me` no-cache, role-based menu filter |
| `ThemeProvider.tsx` (next-themes) | class-based, default `dark` |

### 8.4 Komponen Pendukung
| File | Fungsi |
|---|---|
| `app/components/ThemeToggle.tsx` | View Transitions API circular clip-path toggle |
| `app/components/CameraCapture.tsx` | Rear-cam + timestamp watermark + JPEG 0.65 compress |
| `app/components/PWAInstallPrompt.tsx` | `beforeinstallprompt` listener (untuk `/attendance`) |
| `app/components/AccessDenied.tsx` | Card ketika MANAGER ke hal ADMIN-only |
| `app/components/SuperAdminMobileNav.tsx` | Bottom-fixed nav + framer-motion active indicator |
| `app/components/VoucherFormModal.tsx` | Form voucher lengkap |
| `app/components/VoucherAnalytics.tsx` | Fetch + render analytics voucher |
| `app/components/skeletons/*` (7 pcs) | Loading fallback per page |
| `components/BranchSelector.tsx` | Modal pilih cabang manual |
| `components/BranchFormModal.tsx` | Form CRUD branch |
| `components/ui/*` | Atom UI (`Skeleton` dll.) |

### 8.5 Lib (`lib/`)
| File | Fungsi |
|---|---|
| `prisma.ts` | Prisma client singleton |
| `session.ts` | `signStaffSession` / `signManagementSession` / `verify*` (jose HS256) |
| `managementSession.ts` | `getManagementSession`, `getAllowedBranchIds`, `isSuperAdmin` |
| `hash.ts` | `hashPin` bcrypt cost-10, `verifyPin`, `isPinHashed` |
| `fingerprint.ts` | Wrapper `@fingerprintjs/fingerprintjs` → `visitorId` |
| `getClientIp.ts` | Resolusi IP (XFF/X-Real-IP/Vercel) untuk audit & brute-force key |
| `rateLimiter.ts` | In-memory Map `ip:pathname` |
| `auditLogger.ts` | `writeAuditLog` (FraudType + details + IP), update `employee.lastFraudAt` |
| `supabaseAdmin.ts` | Proxy lazy-init Supabase client (bucket photos) + fallback stub |
| `utils.ts` | `clsx`/`tailwind-merge` helper |

### 8.6 Tipe TypeScript (`types/`)
- `voucher.ts` — interface `Voucher`, `VoucherValidationResult`, `CreateVoucherInput` (dipakai `VoucherFormModal`).

---

## 9. Testing & Metrik (Bab 3.5)

| Jenis | Lokasi | Catatan |
|---|---|---|
| **Unit (Jest)** | `__tests__/unit/` | `haversine-geofencing`, `employee-id-generation` (geofence + format ID) |
| **Integration (Jest)** | `__tests__/integration/` | `auth-superadmin-login`, `admin-employees` (PIN/bcrypt/JWT + CRUD) |
| **Security/Fraud sim** | `scripts/test-attendance-flow.ts` (9 skenario), `scripts/test-security-comprehensive.ts` (33 skenario), `scripts/fraud-test.ts` | Multi-layer, brute-force, replay, GPS mock |
| **Black-box report** | `HASIL_TESTING.md` | 97% pass (41/42) |
| **Load/performance** | JMeter 5.6.3 (`jmeter.log` 2026-07-16) | sebelum pembersihan juga ada `testinge2e/` (dihapus — load POS saja) |
| **Usability** | `kuesioner/` + `Docs/UJI_SISTEM.md` | SUS target ≥71 Good + UAT Likert 1–5 |
| **Coverage** | `coverage/lcov.info` | LCOV |

> Setelah pembersihan, suiteest POS/payment/pelanggan dihapus. Tes yang tersisa sepenuhnya in-scope absensi + keamanan + super-admin auth.

---

## 10. Config & Environment

`.env` (key saja, nilai disensor):
- `DATABASE_URL` — Supabase pooled Postgres
- `DIRECT_URL` — Supabase direct Postgres
- `DUITKU_MERCHANT_KEY/CODE`, `DUITKU_SANDBOX` — sisa env payment (kini unused, sebaiknya dibersihkan)
- `MIDTRANS_SERVER_KEY/CLIENT_KEY`, `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY` — sisa Midtrans (kini unused)
- `NEXT_PUBLIC_APP_BASE_URL`

Catatan: `SESSION_SECRET` belum ada di `.env` → `lib/session.ts:4` fallback ke `MIDTRANS_SERVER_KEY` → hardcoded `'titiknol-reserve-fallback-secret-key-2026'`. **Saran hardening sebelum sidang**: tambah `SESSION_SECRET` + `NEXT_PUBLIC_SUPABASE_URL` + `NEXT_PUBLIC_SUPABASE_ANON_KEY` ke `.env.local` (gitignored).

---

## 11. Catatan Sidang (Pertahanan Skripsi)

1. **Apa yang dikerjakan**: Sistem A (absensi multi-layer) + Sistem B (manajemen super-admin) + Sistem C (landing/menu display) sebagai konteks publik. POS customer-ordering & payment sengaja dibuang agar tidak blur fokus Bab 1–6.
2. **Mengapa skema Order/Product/Voucher tetap**: Agar halaman demo enterprise (`/super-admin/{dashboard,revenue,vouchers}`) masih berfungsi dengan data historis sebagai bukti sistem terintegrasi di operasional cafe nyata — bukan objek studi. Bersifat *read-only observability*.
3. **Inti kontribusi**: 4-layer attendance security + brute-force lockout + AuditLog → metrik Detection Rate & False Positive Rate (§3.6).
4. **Bug residual known** (pertahankan dgn disclaimer, lebih baik fix cepat):
   - `app/api/admin/{orders,pos-history}` sebelumnya parse `staff_session` via `JSON.parse` tanpa verify → sudah ikut dihapus bersama route-nya. Sisa `staff_session` di `/api/admin/*` gate *tetap diverify* via middleware (`middleware.ts` pakai `verifyStaffSession` jadi aman).
   - Tidak ada lagi broken endpoint `/api/payment/reset` (terhapus).
5. **Pre-existing TS lint** (`validator.ts` async params, `VoucherFormModal.applicableBranches`) bukan diakibatkan pembersihan — warisan kode lama; bisa di-fix terpisah bila waktu.

---

*Dokumen dibuat otomatis dari analisis repo pasca-cleanup. Skema & flow merefleksikan kode yang ada, bukan asumsi.*