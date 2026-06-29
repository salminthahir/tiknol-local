# ANALISA KOMPREHENSIF PROJECT TIKNOL-RESERVE-WEB

**Project:** Sistem Absensi & Manajemen Karyawan Titik Nol Coffee
**Tech Stack:** Next.js 15.5.12 (App Router) + Prisma 5.10.2 + PostgreSQL + FingerprintJS 5.0.1 + Supabase Storage
**Analyzed:** 2026-06-09 via SSH (ale@100.104.4.110)
**Source Code Path:** ~/Work/Projects/tiknol-local/tiknol-reserve-web

---

## DAFTAR ISI

1. [Database Schema](#1-database-schema)
2. [Arsitektur Autentikasi & Otorisasi](#2-arsitektur-autentikasi--otorisasi)
3. [Middleware Protection](#3-middleware-protection)
4. [API Endpoints — Sistem Absensi](#4-api-endpoints--sistem-absensi)
5. [API Endpoints — Sistem Manajemen](#5-api-endpoints--sistem-manajemen)
6. [Device Fingerprinting (Browser Fingerprinting)](#6-device-fingerprinting-browser-fingerprinting)
7. [Geofencing](#7-geofencing)
8. [Multi-Branch Architecture](#8-multi-branch-architecture)
9. [Frontend Pages & Flow](#9-frontend-pages--flow)
10. [Tech Stack Inventory](#10-tech-stack-inventory)
11. [Relasi Antar Komponen](#11-relasi-antar-komponen)

---

## 1. DATABASE SCHEMA

### 1.1 Tabel Branch (Cabang)

| Field | Type | Constraint | Keterangan |
|-------|------|-----------|------------|
| id | String | @id @default(cuid()) | Primary key auto-generated |
| code | String | @unique | Kode cabang (e.g. "JKT-01", "BDG-01") |
| name | String | — | Nama cabang (e.g. "Nol Coffee Jakarta Pusat") |
| address | String? | optional | Alamat lengkap |
| phone | String? | optional | Nomor telepon cabang |
| latitude | Float | @default(0) | Koordinat GPS untuk geofencing |
| longitude | Float | @default(0) | Koordinat GPS untuk geofencing |
| maxRadius | Float | @default(100) | Radius geofence dalam **meter** |
| isActive | Boolean | @default(true) | Status operasional cabang |
| openingHours | Json? | optional | Jam operasional per-hari (e.g. `{"monday":"08:00-22:00"}`) |
| createdAt | DateTime | @default(now()) | — |
| updatedAt | DateTime | @updatedAt | — |

**Relasi:**
- `employees` → Employee[] (home branch)
- `accessibleEmployees` → EmployeeAccess[] (junction table)
- `attendances` → Attendance[]
- `orders` → Order[]
- `shifts` → Shift[]
- `productBranches` → ProductBranch[]

**Indexes:** Tidak ada index eksplisit selain `@unique` pada `code`.

---

### 1.2 Tabel Employee (Karyawan)

| Field | Type | Constraint | Keterangan |
|-------|------|-----------|------------|
| id | String | @id | **Manual Sequential** (EMP-001, EMP-002, ...) — bukan auto-generate |
| branchId | String | FK → Branch | Home branch assignment |
| name | String | — | Nama lengkap |
| whatsapp | String | @unique | Nomor WhatsApp (unique identifier alternatif) |
| pin | String? | optional | PIN 4-6 digit untuk login Admin/Manager (plaintext) |
| role | EmployeeRole | @default(STAFF) | Enum: STAFF, MANAGER, ADMIN |
| deviceId | String? | optional | FingerprintJS visitorId — bound saat first clock-in |
| isActive | Boolean | @default(true) | Status aktif/nonaktif |
| isGlobalAccess | Boolean | @default(false) | Akses ke SEMUA cabang jika true |
| createdAt | DateTime | @default(now()) | — |
| updatedAt | DateTime | @updatedAt | — |

**Relasi:**
- `branch` → Branch (home branch)
- `accessibleBranches` → EmployeeAccess[] (cabang tambahan)
- `attendances` → Attendance[]

**Indexes:** `@@index([branchId, role])`

**Enum EmployeeRole:**
```
STAFF     → Karyawan biasa, akses attendance + POS staff
MANAGER   → Manajer cabang, akses admin terbatas per-branch
ADMIN     → Super Admin, akses penuh seluruh sistem
```

---

### 1.3 Tabel EmployeeAccess (Junction Table Multi-Branch)

| Field | Type | Constraint | Keterangan |
|-------|------|-----------|------------|
| id | String | @id @default(cuid()) | — |
| employeeId | String | FK → Employee (onDelete: Cascade) | — |
| branchId | String | FK → Branch (onDelete: Cascade) | — |
| createdAt | DateTime | @default(now()) | — |

**Constraint:** `@@unique([employeeId, branchId])` — satu karyawan hanya bisa punya satu record per branch.
**Indexes:** `@@index([employeeId])`, `@@index([branchId])`

---

### 1.4 Tabel Attendance (Absensi)

| Field | Type | Constraint | Keterangan |
|-------|------|-----------|------------|
| id | String | @id @default(cuid()) | Auto-generated |
| branchId | String | FK → Branch | **Denormalized** — branch ID saat clock in/out |
| employeeId | String | FK → Employee (onDelete: Cascade, onUpdate: Cascade) | — |
| type | AttendanceType | Enum | CLOCK_IN atau CLOCK_OUT |
| timestamp | DateTime | @default(now()) | **Server time** — BUKAN client time |
| photoUrl | String? | optional | URL foto bukti dari Supabase Storage |
| latitude | Float? | optional | Koordinat GPS saat absensi |
| longitude | Float? | optional | Koordinat GPS saat absensi |
| deviceId | String? | optional | Device fingerprint saat punch |
| status | AttendanceStatus | @default(PENDING) | Status validasi |
| notes | String? | optional | Catatan admin untuk koreksi |
| createdAt | DateTime | @default(now()) | — |

**Indexes:** `@@index([branchId, timestamp])`, `@@index([employeeId, timestamp])`

**Enum AttendanceType:**
```
CLOCK_IN   → Masuk kerja
CLOCK_OUT  → Pulang kerja
```

**Enum AttendanceStatus:**
```
PENDING    → Menunggu review admin (jika anomali terdeteksi)
APPROVED   → Disetujui
REJECTED   → Ditolak
CORRECTED  → Admin melakukan koreksi manual
```

**CATATAN PENTING:** Saat ini semua attendance otomatis `APPROVED` — belum ada flow review/approval yang ter-implementasi di backend. Lihat Bagian 4.1 baris kode: `status: 'APPROVED' // Auto-approve for now`.

---

### 1.5 Entity Relationship Diagram (ERD)

```
┌─────────────┐       ┌──────────────────┐       ┌─────────────┐
│   Branch     │       │  EmployeeAccess  │       │  Employee    │
│─────────────│       │──────────────────│       │─────────────│
│ id (PK)      │◄──┐  │ id (PK)          │  ┌──►│ id (PK)      │
│ code (UQ)    │   │  │ employeeId (FK)──│──┘   │ branchId(FK)─│──┐
│ name         │   └──│─branchId (FK)    │      │ name         │  │
│ latitude     │      │                  │      │ whatsapp(UQ) │  │
│ longitude    │      │ @@unique(emp,br) │      │ pin          │  │
│ maxRadius    │      └──────────────────┘      │ role (enum)  │  │
│ isActive     │                                │ deviceId     │  │
│ openingHours │      ┌──────────────────┐      │ isActive     │  │
│              │◄─────│   Attendance     │      │ isGlobalAccs │  │
│              │      │──────────────────│      │              │  │
│              │      │ id (PK)          │      └──────┬───────┘  │
│              │      │ branchId (FK)────│──┐          │          │
│              │      │ employeeId(FK)───│──│──────────┘          │
│              │      │ type (enum)      │  │                     │
│              │      │ timestamp        │  │                     │
│              │      │ photoUrl         │  └─────────────────────┘
│              │      │ latitude         │
│              │      │ longitude        │
│              │      │ deviceId         │
│              │      │ status (enum)    │
│              │      │ notes            │
└──────────────┘      └──────────────────┘
```

**Relasi:**
- Branch 1:N Employee (home branch)
- Branch N:M Employee (via EmployeeAccess junction)
- Employee 1:N Attendance
- Branch 1:N Attendance (denormalized)

---

## 2. ARSITEKTUR AUTENTIKASI & OTORISASI

Sistem menggunakan **2 jalur autentikasi terpisah** — satu untuk karyawan biasa (Staff), satu untuk manajemen (Admin/Manager).

### 2.1 Autentikasi Staff (Karyawan)

**Endpoint:** `POST /api/auth/staff/login`

**Flow:**
```
Client → POST {employeeId} → Server
  1. Normalize ID → toUpperCase()
  2. Query: prisma.employee.findUnique({id, include: branch, accessibleBranches})
  3. Validate: employee exists? → 401 "Employee ID not found"
  4. Validate: employee.isActive? → 403 "Account is inactive"
  5. Build sessionData:
     - userId, name, role, isStaff: true
     - branchId, branchName (home branch)
     - isGlobalAccess
     - additionalAccess: [{branchId, branchName}, ...]
  6. Set cookie: 'staff_session' = JSON.stringify(sessionData)
     - httpOnly: true, secure: production only
     - maxAge: 86400 (24 jam), sameSite: 'lax'
  7. Return { success: true, user: sessionData }
```

**Request:**
```json
{ "employeeId": "EMP-001" }
```

**Response (200):**
```json
{
  "success": true,
  "user": {
    "userId": "EMP-001",
    "name": "John Doe",
    "role": "STAFF",
    "isStaff": true,
    "branchId": "clxyz123",
    "branchName": "Titik Nol Malang",
    "isGlobalAccess": false,
    "additionalAccess": [
      { "branchId": "clxyz456", "branchName": "Titik Nol Surabaya" }
    ]
  }
}
```

**Error Responses:**
- 400 `{ message: "Employee ID is required" }`
- 401 `{ message: "Employee ID not found" }`
- 403 `{ message: "Account is inactive. Contact Administrator." }`

**Logout:** `POST /api/auth/staff/logout` → Hapus cookie `staff_session`.

**CATATAN KEAMANAN:**
- **Tidak ada password/PIN untuk login staff** — hanya perlu Employee ID
- Session disimpan sebagai JSON string di cookie (bukan JWT/signed token)
- Cookie **tidak di-encrypt atau di-sign** — rentan manipulasi jika user bisa baca cookie value
- Device fingerprint berfungsi sebagai "security layer" tambahan, bukan autentikasi

---

### 2.2 Autentikasi Management (Admin/Manager)

**Endpoint:** `POST /api/auth/super-admin/login`

**Flow:**
```
Client → POST {pin} → Server
  1. Validate: pin provided? → 400
  2. Query: prisma.employee.findFirst({
       pin: pin,
       role: IN ['ADMIN', 'MANAGER'],
       isActive: true
     })
  3. IF match → Build session from DB data:
     - userId, name, role
     - branchId, branchName
     - accessibleBranchIds:
       - ADMIN → [] (empty = semua akses)
       - MANAGER → dari tabel EmployeeAccess
  4. ELSE IF pin === MASTER_PIN (env: SUPER_ADMIN_PIN, default: "000000") →
     - Session: {userId:"MASTER", name:"Super Admin", role:"ADMIN", accessibleBranchIds:[]}
  5. Set cookie: 'super_admin_session' = JSON.stringify(sessionData)
     - httpOnly: true, secure: production only
     - maxAge: 86400, path: '/'
  6. Return { success: true }
```

**Request:**
```json
{ "pin": "123456" }
```

**Response (200):** `{ "success": true }`
**Error:** 401 `{ message: "Invalid Credentials" }`

**Logout:** `POST /api/auth/super-admin/logout` → Hapus cookie `super_admin_session`.

**CATATAN KEAMANAN:**
- PIN disimpan **plaintext** di database (field `pin` pada Employee) — tidak menggunakan bcrypt/hash
- Master PIN default "000000" jika env `SUPER_ADMIN_PIN` tidak di-set
- Tidak ada rate limiting pada endpoint login — rentan brute force
- Session cookie tidak di-sign — bisa di-forge jika penyerang tahu format JSON

---

### 2.3 Session Management Library

**File:** `lib/managementSession.ts`

**Fungsi-fungsi utama:**

| Function | Input | Output | Keterangan |
|----------|-------|--------|------------|
| `getManagementSession()` | — (baca cookie) | `ManagementSession \| null` | Parse `super_admin_session` cookie |
| `isSuperAdmin(session)` | ManagementSession | boolean | `session.role === 'ADMIN'` |
| `getAllowedBranchIds(session)` | ManagementSession | string[] | Gabungan `branchId` + `accessibleBranchIds` (deduplicated) |

**Type ManagementSession:**
```typescript
{
  userId?: string;
  name?: string;
  role: 'ADMIN' | 'MANAGER';
  branchId?: string | null;
  branchName?: string | null;
  accessibleBranchIds: string[];
}
```

**Fallback:** Jika cookie value === `'authenticated'` (legacy format), return `FALLBACK_ADMIN_SESSION` dengan `role: 'ADMIN'`.

**Branch Access Logic:**
```
Super Admin (ADMIN):
  → isSuperAdmin = true
  → getAllowedBranchIds = [] (empty = akses SEMUA)
  → Di API: if isAdmin → no branch filter

Manager (MANAGER):
  → isSuperAdmin = false
  → getAllowedBranchIds = [homeBranch, ...accessibleBranches]
  → Di API: where branchId IN allowedBranchIds
```

---

### 2.4 Endpoint Info Session

**`GET /api/auth/me`** — Untuk staff session:
```json
{
  "authenticated": true,
  "userId": "EMP-001",
  "name": "John Doe",
  "role": "STAFF",
  "branchId": "clxyz123",
  "branchName": "Titik Nol Malang",
  "isGlobalAccess": false
}
```

**`GET /api/auth/super-admin/me`** — Untuk management session:
```json
{
  "authenticated": true,
  "userId": "EMP-010",
  "name": "Admin Utama",
  "role": "ADMIN",
  "branchId": "clxyz123"
}
```

**`POST /api/auth/session`** — Legacy endpoint untuk set `staff_session` cookie secara manual (digunakan post-Supabase auth flow, sekarang mungkin tidak terpakai karena ada `/api/auth/staff/login`).

---

## 3. MIDDLEWARE PROTECTION

**File:** `middleware.ts`

### 3.1 Route Matcher Config

```typescript
export const config = {
  matcher: [
    '/menu',
    '/super-admin/:path*',
    '/admin/:path*',
    '/api/admin/:path*'
  ],
};
```

### 3.2 Protection Rules

| Route Pattern | Cookie Required | Behavior |
|---------------|----------------|----------|
| `/menu?order_id=X` | — | Redirect ke `/ticket/X` (order redirect) |
| `/super-admin/*` (non-login) | `super_admin_session` | Redirect ke `/super-admin/login` jika tidak ada |
| `/super-admin/login` + sudah login | `super_admin_session` | Redirect ke `/super-admin/dashboard` |
| `/admin/*` atau `/api/admin/*` | `staff_session` ATAU `super_admin_session` | Page: redirect `/login`. API: 401 JSON |

### 3.3 Branch Access Validation (Middleware Level)

Hanya aktif jika request memiliki **query param `branchId`** dan user memiliki `staff_session`:

```
1. Parse staff_session cookie
2. Cek isGlobalAccess → ALLOW
3. Cek session.branchId === targetBranchId → ALLOW (home branch)
4. Cek session.additionalAccess[] contains targetBranchId → ALLOW
5. ELSE → 403 "Access Denied to this Branch" (API) / redirect /unauthorized (page)
```

**CATATAN:** Validasi ini hanya berlaku untuk `staff_session`. User dengan `super_admin_session` **tidak di-validasi branch access di middleware** — validasi dilakukan di API level via `isSuperAdmin()`.

---

## 4. API ENDPOINTS — SISTEM ABSENSI

### 4.1 Clock In/Out — `POST /api/attendance/clock`

**File:** `app/api/attendance/clock/route.ts`

**Request Body:**
```json
{
  "employeeId": "EMP-001",
  "type": "CLOCK_IN",       // atau "CLOCK_OUT"
  "photoBase64": "data:image/jpeg;base64,...",
  "deviceId": "abc123xyz",   // FingerprintJS visitorId
  "latitude": -7.9786,
  "longitude": 112.6308
}
```

**Processing Flow (7 langkah):**

```
REQUEST MASUK
    │
    ▼
[1] VALIDASI INPUT
    ├─ Cek: employeeId, type, photoBase64, deviceId → 400 jika missing
    │
    ▼
[2] VALIDASI EMPLOYEE
    ├─ prisma.employee.findUnique({id, include: {branch: true}})
    ├─ Employee not found → 404
    ├─ Employee not active → 403
    │
    ▼
[3] DEVICE FINGERPRINT CHECK
    ├─ employee.deviceId === null?
    │   └─ YES → BIND: update employee.deviceId = request.deviceId
    ├─ employee.deviceId !== request.deviceId?
    │   └─ YES → WARNING (soft enforcement): "Anda masuk dari device lain"
    │            (TETAP DIIZINKAN — tidak blocking)
    │
    ▼
[4] GEOFENCING VALIDATION
    ├─ branch.latitude && branch.longitude tersedia?
    │   ├─ NO → SKIP geofencing (log warning)
    │   └─ YES → Hitung Haversine distance
    │       ├─ distance > branch.maxRadius → 403 "Diluar jangkauan {branch}"
    │       └─ distance <= maxRadius → PASS
    │
    ▼
[5] UPLOAD FOTO
    ├─ Strip base64 header ("data:image/jpeg;base64,")
    ├─ Convert to Buffer
    ├─ Upload ke Supabase Storage bucket: 'attendance-photos'
    │   Filename: att-{safeName}-{timestamp}.jpg
    ├─ Error upload → 500
    ├─ Get publicUrl dari Supabase
    │
    ▼
[6] CREATE ATTENDANCE RECORD
    ├─ prisma.attendance.create({
    │     employeeId, branchId: employee.branchId,
    │     type, timestamp: new Date() (SERVER TIME),
    │     photoUrl, latitude, longitude, deviceId,
    │     status: 'APPROVED'  ← AUTO-APPROVE
    │   })
    │
    ▼
[7] RESPONSE
    └─ 200 {
         success: true,
         attendance: {...},
         message: "Selamat bekerja!" / "Hati-hati di jalan!",
         warning: deviceWarning (jika ada mismatch)
       }
```

**Response (200 — Success):**
```json
{
  "success": true,
  "attendance": {
    "id": "clxyz789",
    "employeeId": "EMP-001",
    "branchId": "clxyz123",
    "type": "CLOCK_IN",
    "timestamp": "2026-06-09T08:00:00.000Z",
    "photoUrl": "https://xxx.supabase.co/storage/v1/object/public/attendance-photos/att-John_Doe-1749484800000.jpg",
    "latitude": -7.9786,
    "longitude": 112.6308,
    "deviceId": "abc123xyz",
    "status": "APPROVED"
  },
  "message": "Selamat bekerja, John Doe!",
  "warning": null
}
```

**Response (200 — Success with Device Warning):**
```json
{
  "success": true,
  "attendance": { ... },
  "message": "Selamat bekerja, John Doe!",
  "warning": "Anda masuk dari device lain. Hubungi admin jika ini bukan Anda."
}
```

**Error Responses:**
- 400 `{ error: "Missing required fields" }`
- 404 `{ error: "Employee not found" }`
- 403 `{ error: "Employee account is inactive" }`
- 403 `{ error: "Diluar jangkauan Titik Nol Malang. Jarak: 250m (Max: 100m)." }`
- 500 `{ error: "Failed to upload photo to cloud storage" }`
- 500 `{ error: "Internal Server Error" }`

---

### 4.2 Check Status — `GET /api/attendance/status`

**File:** `app/api/attendance/status/route.ts`

**Query Params:** `?employeeId=EMP-001`

**Flow:**
```
1. Validate: employeeId required → 400
2. Calculate: startOfDay, endOfDay (server timezone)
3. prisma.employee.findUnique({id}) → not found → 404, inactive → 403
4. prisma.attendance.findFirst({
     employeeId, timestamp: gte startOfDay & lt endOfDay,
     orderBy: timestamp desc
   })
5. Determine status:
   - No record today → "NOT_CLOCKED_IN"
   - Last record = CLOCK_IN → "CLOCKED_IN"
   - Last record = CLOCK_OUT → "CLOCKED_OUT"
6. Return { status, lastClockIn, serverTime }
```

**Response (200):**
```json
{
  "status": "CLOCKED_IN",        // atau "NOT_CLOCKED_IN" atau "CLOCKED_OUT"
  "lastClockIn": "2026-06-09T08:00:00.000Z",
  "serverTime": "2026-06-09T12:30:00.000Z"
}
```

**Error Responses:**
- 400 `{ error: "Employee ID is required" }`
- 404 `{ error: "Employee not found" }`
- 403 `{ error: "Employee inactive" }`
- 500 `{ error: "Failed to fetch status" }`

**Status State Machine:**
```
NOT_CLOCKED_IN ──[CLOCK_IN]──► CLOCKED_IN ──[CLOCK_OUT]──► CLOCKED_OUT
                                                               │
                                                    (next day resets)
                                                               │
                                                               ▼
                                                         NOT_CLOCKED_IN
```

---

### 4.3 Admin Attendance Monitoring — `GET /api/admin/attendance`

**File:** `app/api/admin/attendance/route.ts`

**Auth:** Requires `super_admin_session` cookie (management session).

**Query Params:** `?date=2026-06-09` (YYYY-MM-DD, **required**)

**Flow:**
```
1. getManagementSession() → null → 401
2. isSuperAdmin? → true: no branch filter; false: branchId IN allowedBranchIds
3. Parse date → startOfDay 00:00:00, endOfDay 23:59:59.999
4. prisma.attendance.findMany({
     timestamp: gte startOfDay & lte endOfDay,
     [branchFilter if Manager],
     include: { employee: { select: { name, role } } },
     orderBy: timestamp desc
   })
5. Return array of attendance records
```

**Response (200):**
```json
[
  {
    "id": "clxyz789",
    "branchId": "clxyz123",
    "employeeId": "EMP-001",
    "type": "CLOCK_IN",
    "timestamp": "2026-06-09T08:00:00.000Z",
    "photoUrl": "https://...",
    "latitude": -7.9786,
    "longitude": 112.6308,
    "deviceId": "abc123",
    "status": "APPROVED",
    "notes": null,
    "employee": { "name": "John Doe", "role": "STAFF" }
  }
]
```

---

## 5. API ENDPOINTS — SISTEM MANAJEMEN

### 5.1 Employee CRUD — `/api/admin/employees`

**File:** `app/api/admin/employees/route.ts`
**Auth:** Semua method require `super_admin_session` cookie.

#### 5.1.1 GET — List Employees

**Query Params:** `?branchId=clxyz123` (optional)

**Access Control:**
| Role | Without branchId | With branchId |
|------|-----------------|---------------|
| ADMIN | Semua employee | Filter by branch |
| MANAGER | branchId IN allowedBranches, exclude role ADMIN | Harus dalam allowedBranches, exclude ADMIN |

**Response includes:**
```json
[{
  "id": "EMP-001",
  "name": "John Doe",
  "whatsapp": "081234567890",
  "role": "STAFF",
  "deviceId": "abc123",
  "isActive": true,
  "branchId": "clxyz123",
  "isGlobalAccess": false,
  "branch": { "id": "clxyz123", "name": "Titik Nol Malang", "code": "MLG-01" },
  "accessibleBranches": [
    { "branch": { "id": "clxyz456", "name": "Titik Nol Surabaya" } }
  ],
  "_count": { "attendances": 45 }
}]
```

#### 5.1.2 POST — Create Employee

**Request Body:**
```json
{
  "name": "Jane Doe",
  "whatsapp": "082345678901",
  "pin": "123456",
  "role": "STAFF",
  "branchId": "clxyz123",
  "isGlobalAccess": false,
  "accessibleBranchIds": ["clxyz456", "clxyz789"]
}
```

**Flow:**
```
1. Auth check → 401
2. Manager restrictions:
   - Cannot create role ADMIN → 403
   - Must have access to target branchId → 403
   - Cannot set isGlobalAccess or accessibleBranchIds → 403
3. Validate branchId exists → 400 "Invalid Home Branch ID"
4. Generate sequential ID:
   - Query last EMP-XXX → increment
   - e.g. EMP-015 → EMP-016
5. prisma.employee.create({
     id: newId, name, whatsapp, pin, role,
     branchId, isGlobalAccess,
     accessibleBranches: { create: [{branchId: bid1}, ...] }
   })
6. Return 201 newEmployee
```

**Error Responses:**
- 401 Unauthorized
- 403 "Forbidden: Super Admin role is restricted" (Manager creating ADMIN)
- 403 "Access denied to this branch"
- 403 "Forbidden: Access control is super admin only"
- 400 "Home Branch is required"
- 400 "Invalid Home Branch ID"

#### 5.1.3 PATCH — Update Employee

**Actions tersedia via `body.action`:**

| Action | Fields | Keterangan | Manager Access |
|--------|--------|------------|----------------|
| `RESET_DEVICE` | id | Set deviceId = null | ✅ (if same branch) |
| `TOGGLE_STATUS` | id | Toggle isActive | ✅ (if same branch) |
| `UPDATE_ACCESS` | id, branchId, isGlobalAccess, accessibleBranchIds | Update branch access | ❌ Super Admin only |
| `UPDATE_PROFILE` | id, name, whatsapp, role, branchId, pin, oldId | Update profil + optional ID change | ✅ (restrictions apply) |

**Manager Restrictions pada PATCH:**
- Tidak bisa edit employee dengan role ADMIN → 403
- Tidak bisa edit employee di luar allowedBranches → 403
- Tidak bisa melakukan UPDATE_ACCESS → 403
- Pada UPDATE_PROFILE: tidak bisa set role=ADMIN, tidak bisa pindah ke branch di luar akses → 403

**UPDATE_ACCESS Flow:**
```
1. Validate new branchId exists
2. prisma.employee.update({
     branchId, isGlobalAccess,
     accessibleBranches: {
       deleteMany: {},  ← Hapus SEMUA record lama
       create: [{branchId: bid1}, ...] ← Buat ulang
     }
   })
```

**UPDATE_PROFILE Flow (dengan ID Change):**
```
1. Check if new ID !== oldId
2. Check ID conflict → 400 "ID already in use"
3. Update: name, whatsapp, role, branchId, pin (if provided), id (if changed)
```

**Frontend Edit Flow (2 API calls):**
```
EDIT EMPLOYEE
    │
    ├─ PATCH action='UPDATE_PROFILE' (name, whatsapp, role, branchId, pin)
    │
    └─ IF Super Admin:
        └─ PATCH action='UPDATE_ACCESS' (branchId, isGlobalAccess, accessibleBranchIds)
```

#### 5.1.4 DELETE — Remove Employee

**Query Params:** `?id=EMP-001`

**Flow:**
```
1. Auth check → 401
2. Manager restrictions:
   - Tidak bisa hapus employee role ADMIN → 403
   - Tidak bisa hapus employee di luar branch → 403
3. prisma.employee.delete({id})
   - Cascade: EmployeeAccess dan Attendance OTOMATIS terhapus (onDelete: Cascade)
4. Return { success: true }
```

---

### 5.2 Branch Management — `/api/admin/branches`

**File:** `app/api/admin/branches/route.ts` + `app/api/admin/branches/[id]/route.ts`

#### 5.2.1 GET — List Branches

**Auth:** Management session required.
**Access Control:**
- Super Admin → semua branches
- Manager → hanya branches dalam allowedBranchIds

**Response:** Array of Branch objects dengan semua fields.

#### 5.2.2 POST — Create Branch (Super Admin Only)

**Request Body:**
```json
{
  "code": "MLG-02",
  "name": "Titik Nol Coffee Malang 2",
  "address": "Jl. Ijen No. 10",
  "phone": "0341-123456",
  "latitude": -7.9786,
  "longitude": 112.6308,
  "maxRadius": 150,
  "isActive": true,
  "openingHours": { "monday": "08:00-22:00" }
}
```

**Validation:**
- code dan name required → 400
- Duplicate code → 400 "Branch code already exists" (Prisma P2002)

#### 5.2.3 PUT — Update Branch (Super Admin Only)

**Route:** `PUT /api/admin/branches/[id]`
**Request Body:** Same as POST, all fields updateable.

#### 5.2.4 DELETE — Delete Branch (Super Admin Only)

**Route:** `DELETE /api/admin/branches/[id]`
**Constraint check:** Jika ada foreign key (orders/employees), Prisma throws P2003 → 400 "Cannot delete branch with existing orders/employees"

---

### 5.3 Settings — `/api/admin/settings`

**Auth:** Super Admin only.

**GET:** Return current settings (adminName saja — global settings sisa deprecated).
**POST:** Upsert settings (create if not exists, update if exists).

---

### 5.4 Super Admin Dashboard — `GET /api/super-admin/dashboard`

**Auth:** Management session required.

**Returns metrics untuk TODAY:**
```json
{
  "revenue": 1545000,
  "orders": 23,
  "avgOrderValue": 67174,
  "activeStaff": 5,
  "totalStaff": 12,
  "topSelling": [
    { "name": "Americano", "qty": 15, "revenue": 375000 }
  ],
  "traffic": [
    { "time": "08:00", "val": 3, "isPeak": false },
    { "time": "10:00", "val": 8, "isPeak": true }
  ],
  "systemStatus": {
    "posLatency": "24ms",
    "lastSync": "2026-06-09T12:00:00Z"
  }
}
```

**CATATAN:** `totalStaff: 12` masih **hardcoded mock**. `posLatency` juga mock.

---

## 6. DEVICE FINGERPRINTING (BROWSER FINGERPRINTING)

### 6.1 Library & Implementasi Client

**File:** `lib/fingerprint.ts`
**Library:** `@fingerprintjs/fingerprintjs` v5.0.1 (versi gratis/open-source)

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

**CATATAN PENTING:**
- Menggunakan versi **open-source** (bukan Pro) — akurasi ~60% (vs Pro ~99.5%)
- Fallback jika gagal: `'unknown-device-' + random` — ini berarti karyawan **bisa bypass** device check jika fingerprint gagal

### 6.2 Device Binding Flow

```
FIRST LOGIN (employee.deviceId === null):
    │
    Client → getDeviceFingerprint() → visitorId: "abc123"
    │
    POST /api/attendance/clock { deviceId: "abc123" }
    │
    Server → employee.deviceId is null → BIND
    │         prisma.employee.update({ deviceId: "abc123" })
    │
    └─ Device sekarang terikat ke employee

SUBSEQUENT LOGIN (employee.deviceId === "abc123"):
    │
    Client → getDeviceFingerprint() → visitorId: "abc123"
    │
    POST /api/attendance/clock { deviceId: "abc123" }
    │
    Server → employee.deviceId === request.deviceId → MATCH ✅
    │
    └─ Proceed normally (no warning)

DEVICE MISMATCH (employee.deviceId !== request.deviceId):
    │
    Client → getDeviceFingerprint() → visitorId: "xyz789"
    │
    POST /api/attendance/clock { deviceId: "xyz789" }
    │
    Server → employee.deviceId ("abc123") !== "xyz789" → MISMATCH ⚠️
    │         deviceWarning = "Anda masuk dari device lain..."
    │
    └─ TETAP DIIZINKAN (soft enforcement)
        Response includes { warning: "..." }
```

### 6.3 Device Reset

Admin bisa reset device binding via:
```
PATCH /api/admin/employees { id: "EMP-001", action: "RESET_DEVICE" }
→ prisma.employee.update({ deviceId: null })
→ Employee bisa bind device baru saat next clock-in
```

---

## 7. GEOFENCING

### 7.1 Implementasi Haversine Formula

**Lokasi:** Inline di `app/api/attendance/clock/route.ts` (bukan library terpisah)

```typescript
const R = 6371e3; // Earth radius in metres
const lat1 = branch.latitude * Math.PI / 180;
const lat2 = latitude * Math.PI / 180;
const deltaLat = (latitude - branch.latitude) * Math.PI / 180;
const deltaLon = (longitude - branch.longitude) * Math.PI / 180;

const a = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2) +
    Math.cos(lat1) * Math.cos(lat2) *
    Math.sin(deltaLon / 2) * Math.sin(deltaLon / 2);
const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
const distance = R * c; // Result in meters
```

### 7.2 Validation Logic

```
IF branch.latitude AND branch.longitude EXIST:
    │
    ├─ Calculate Haversine distance
    ├─ maxRadius = branch.maxRadius || 100 (default 100m)
    │
    ├─ distance > maxRadius?
    │   └─ YES → 403 "Diluar jangkauan {branch.name}. Jarak: {distance}m (Max: {maxRadius}m)."
    │
    └─ distance <= maxRadius → PASS ✅

ELSE (no coordinates on branch):
    └─ SKIP geofencing, log warning → PASS ✅
```

### 7.3 GPS Collection (Client-Side)

**File:** `app/(staff)/attendance/page.tsx`

```typescript
const position = await new Promise<GeolocationPosition>((resolve, reject) => {
    navigator.geolocation.getCurrentPosition(resolve, reject, {
        timeout: 10000,          // 10 detik timeout
        enableHighAccuracy: true  // High accuracy GPS
    });
});
```

**Error Handling GPS:**
- `error.code === 1` → "Izin lokasi (GPS) ditolak. Mohon aktifkan GPS."
- `error.code === 3` → "GPS timeout. Pastikan sinyal GPS kuat."

### 7.4 Per-Branch Geofence Config

Setiap cabang punya koordinat dan radius sendiri:
```
Branch "MLG-01":
  latitude: -7.9786
  longitude: 112.6308
  maxRadius: 100m

Branch "SBY-01":
  latitude: -7.2575
  longitude: 112.7521
  maxRadius: 150m
```

**CATATAN:** Geofencing bersifat **hard enforcement** — jika di luar radius, absensi DITOLAK. Berbeda dengan device fingerprint yang **soft enforcement** (warning only).

---

## 8. MULTI-BRANCH ARCHITECTURE

### 8.1 Model Akses

```
Employee Access Level:
│
├─ HOME BRANCH (employee.branchId)
│   └─ Akses utama, selalu tersedia
│
├─ ADDITIONAL BRANCHES (EmployeeAccess junction table)
│   └─ Cabang tambahan yang di-assign oleh Super Admin
│
└─ GLOBAL ACCESS (employee.isGlobalAccess = true)
    └─ Akses ke SEMUA cabang tanpa perlu EmployeeAccess record
```

### 8.2 Branch-Scoped Queries

**Pattern yang digunakan di semua Admin API:**
```typescript
const isAdmin = isSuperAdmin(session);
const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);

// Super Admin: no filter (empty = all)
if (isAdmin) {
  // where: {} (no branch restriction)
} else {
  // where: { branchId: { in: allowedBranchIds } }
}
```

### 8.3 Absensi & Multi-Branch

- Attendance record menyimpan `branchId` = **home branch** employee (denormalized)
- Geofencing menggunakan koordinat **home branch** employee
- Karyawan hanya bisa clock-in/out berdasarkan lokasi **home branch** — BUKAN berdasarkan branch mana yang dia akses
- **Implikasi:** Karyawan dengan multi-branch access tetap harus berada di radius home branch untuk absensi

---

## 9. FRONTEND PAGES & FLOW

### 9.1 Routing Structure (Next.js App Router Route Groups)

```
app/
├── (auth)/                    → Route group autentikasi
│   └── login/page.tsx         → Staff login (Employee ID)
│
├── (staff)/                   → Route group staff
│   ├── admin/                 → POS, Kitchen, Menu management
│   │   ├── page.tsx           → Dashboard POS
│   │   ├── pos/               → Point of Sale
│   │   ├── pos-history/       → Riwayat transaksi
│   │   ├── kitchen-online/    → Kitchen display
│   │   └── menu/              → Menu management
│   └── attendance/page.tsx    → Halaman absensi karyawan
│
├── (management)/              → Route group super admin
│   └── super-admin/
│       ├── login/             → Super Admin login (PIN)
│       ├── dashboard/         → Dashboard overview
│       ├── employees/         → CRUD employee
│       ├── attendance/        → Monitoring absensi
│       ├── branches/          → Manajemen cabang
│       ├── team/              → Tim management
│       ├── manage/            → Management tools
│       ├── revenue/           → Revenue analytics
│       ├── settings/          → System settings
│       └── vouchers/          → Voucher management
│
├── (public)/                  → Route group publik
│   ├── page.tsx               → Landing/Home
│   ├── menu/                  → Menu pelanggan
│   └── ticket/[id]/           → Tiket order
│
└── api/                       → API routes (detailed above)
```

### 9.2 Attendance Page Flow (Staff)

**File:** `app/(staff)/attendance/page.tsx`
**Route:** `/attendance`

**State Machine:**
```
[PAGE LOAD]
    │
    ├─ localStorage.getItem('tiknol_employee_id')?
    │   ├─ NO → Show LOGIN VIEW (Employee ID input)
    │   └─ YES → fetchStatus(savedId) → Show ATTENDANCE VIEW
    │
LOGIN VIEW:
    │
    ├─ User input Employee ID → Submit
    ├─ GET /api/attendance/status?employeeId=X
    │   ├─ 200 → Save to localStorage, show ATTENDANCE VIEW
    │   └─ Error → Alert "ID tidak ditemukan"
    │
ATTENDANCE VIEW:
    │
    ├─ Status = NOT_CLOCKED_IN:
    │   └─ Show "CLOCK IN" button → Camera
    │
    ├─ Status = CLOCKED_IN:
    │   └─ Show "CLOCK OUT" button → Camera
    │       + Show timer sejak clock-in
    │
    └─ Status = CLOCKED_OUT:
        └─ Show "Shift Complete" message (no action available)

CLOCK ACTION FLOW:
    │
    [Camera Capture] → photoBase64
    │
    Progress Steps:
    ├─ Step 1: "Verifikasi Perangkat" → getDeviceFingerprint()
    ├─ Step 2: "Ambil Lokasi GPS" → navigator.geolocation.getCurrentPosition()
    └─ Step 3: "Simpan Data Absensi" → POST /api/attendance/clock
        ├─ Success → Show message + refresh status
        │   + Show device warning (10s) if mismatch
        └─ Error → Show error message
```

**CATATAN:** Employee login di attendance page menggunakan **localStorage** (`tiknol_employee_id`) — ini BERBEDA dari staff session cookie. Attendance page tidak memerlukan `staff_session` cookie.

### 9.3 Staff Login Page

**File:** `app/(auth)/login/page.tsx`
**Route:** `/login`

```
Input: Employee ID → POST /api/auth/staff/login
  → Success → redirect to /admin/pos
  → Error → show error message
```

Ini login untuk akses **POS/Admin dashboard**, bukan untuk attendance.

### 9.4 Super Admin — Employee Management Page

**File:** `app/(management)/super-admin/employees/page.tsx`
**Route:** `/super-admin/employees`

**Features:**
- Tab view: "All Staff" vs "Super Admins & Managers"
- Branch filter dropdown
- Search by name/ID
- Employee cards with:
  - Status badge (ACTIVE/INACTIVE)
  - Device link status
  - Home branch info
  - Attendance count
- Actions per employee:
  - Edit (opens modal with profile + access fields)
  - Deactivate/Activate (confirmation dialog)
  - Reset Device (confirmation dialog)
  - Delete (confirmation dialog with cascade warning)
- Create New: Opens modal form with auto-branch-select

### 9.5 Super Admin — Attendance Monitoring Page

**File:** `app/(management)/super-admin/attendance/page.tsx`
**Route:** `/super-admin/attendance`

**Features:**
- Date picker (default: today)
- Record list per-tanggal:
  - Time badge (IN/OUT dengan warna hijau/merah)
  - Employee name & role
  - Status badge (APPROVED/PENDING)
  - Photo evidence viewer (modal)
  - Location link (Google Maps)

### 9.6 Super Admin — Branch Management Page

**File:** `app/(management)/super-admin/branches/page.tsx`
**Route:** `/super-admin/branches`

**Features:**
- Branch card grid
- Search by name/code
- CRUD via `BranchFormModal` component
- Delete with constraint check
- Super Admin only access (AccessDenied for non-ADMIN)

---

## 10. TECH STACK INVENTORY

| Layer | Technology | Version | Purpose |
|-------|-----------|---------|---------|
| Framework | Next.js | 15.5.12 | Full-stack React framework (App Router) |
| Runtime | React | 19 | UI rendering |
| Language | TypeScript | — | Type safety |
| ORM | Prisma | 5.10.2 | Database access & schema management |
| Database | PostgreSQL | — | Primary data store |
| Styling | Tailwind CSS | 4 | Utility-first CSS |
| Icons | lucide-react | 0.562.0 | Icon library |
| Storage | Supabase | 2.91.0 | Photo upload (attendance-photos bucket) |
| Fingerprint | FingerprintJS | 5.0.1 | Browser fingerprinting (open-source) |
| Payment | Midtrans | 1.4.3 | Payment gateway (POS system) |
| PWA | next-pwa | 5.6.0 | Progressive Web App support |

### Prisma Client Configuration

```typescript
// lib/prisma.ts — Singleton pattern with hot-reload protection
const prisma = globalForPrisma.prisma || new PrismaClient({ log: ['query', 'error', 'warn'] });
if (process.env.NODE_ENV !== 'production') globalForPrisma.prisma = prisma;
```

### Supabase Configuration

```typescript
// lib/supabaseAdmin.ts — Server-side only (Service Role Key)
const supabaseAdmin = createClient(supabaseUrl, supabaseServiceKey, {
  auth: { autoRefreshToken: false, persistSession: false }
});
```

---

## 11. RELASI ANTAR KOMPONEN

### 11.1 Flow Absensi End-to-End

```
┌──────────────────────────────────────────────────────────────────────────┐
│                          EMPLOYEE DEVICE (PWA)                          │
│                                                                         │
│  ┌─────────────┐    ┌──────────────┐    ┌──────────────┐               │
│  │ Login Page   │    │ Attendance   │    │   Camera     │               │
│  │ (localStorage│───►│ Status Check │───►│   Capture    │               │
│  │  employee_id)│    │ GET /status  │    │ (photoBase64)│               │
│  └─────────────┘    └──────────────┘    └──────┬───────┘               │
│                                                  │                      │
│  ┌──────────────┐   ┌──────────────┐            │                      │
│  │ FingerprintJS│   │  GPS API     │            │                      │
│  │ (visitorId)  │   │ (lat/lng)    │            │                      │
│  └──────┬───────┘   └──────┬───────┘            │                      │
│         │                   │                    │                      │
│         └───────────────────┴────────────────────┘                      │
│                             │                                           │
│                    POST /api/attendance/clock                           │
│                    {employeeId, type, photoBase64,                      │
│                     deviceId, latitude, longitude}                      │
└─────────────────────────────┬───────────────────────────────────────────┘
                              │
                              ▼
┌──────────────────────────────────────────────────────────────────────────┐
│                          SERVER (Next.js API)                           │
│                                                                         │
│  ┌────────────┐   ┌────────────┐   ┌────────────┐   ┌──────────────┐  │
│  │ Validate   │──►│ Device     │──►│ Geofence   │──►│ Upload Photo │  │
│  │ Employee   │   │ Fingerprint│   │ Haversine  │   │ to Supabase  │  │
│  │ (Prisma)   │   │ Check/Bind │   │ Check      │   │ Storage      │  │
│  └────────────┘   └────────────┘   └────────────┘   └──────┬───────┘  │
│                                                              │         │
│                                                     ┌────────▼───────┐ │
│                                                     │ Create Record  │ │
│                                                     │ (Prisma)       │ │
│                                                     │ status=APPROVED│ │
│                                                     └────────┬───────┘ │
│                                                              │         │
└──────────────────────────────────────────────────────────────┼─────────┘
                                                               │
                    ┌──────────────────────────────────────────┘
                    │
                    ▼
┌──────────────────────────────────────────────────────────────────────────┐
│                     ADMIN MONITORING (Super Admin Panel)                 │
│                                                                         │
│  ┌──────────────────┐   ┌───────────────────┐   ┌───────────────────┐  │
│  │ Attendance Recap  │   │ Employee Mgmt     │   │ Branch Mgmt       │  │
│  │ GET /api/admin/   │   │ CRUD /api/admin/  │   │ CRUD /api/admin/  │  │
│  │ attendance?date=  │   │ employees         │   │ branches          │  │
│  │                   │   │                   │   │                   │  │
│  │ View: photo,      │   │ View: device,     │   │ View: geofence    │  │
│  │ location, time    │   │ status, access    │   │ coords, radius    │  │
│  └──────────────────┘   └───────────────────┘   └───────────────────┘  │
└──────────────────────────────────────────────────────────────────────────┘
```

### 11.2 Perbedaan 2 Jalur Login

```
┌──────────────────────────────────────────────────────────────────┐
│                      EMPLOYEE (STAFF)                             │
│                                                                   │
│  Input: Employee ID (e.g. EMP-001)                               │
│  Auth: localStorage (attendance) + staff_session cookie (POS)    │
│  Can access: /attendance, /admin/pos, /admin/*                   │
│  Security: Device fingerprint (soft), No password                │
│                                                                   │
│  Login Endpoints:                                                │
│  ├─ /attendance page → localStorage only (no API auth)           │
│  └─ /login page → POST /api/auth/staff/login → cookie           │
└──────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────┐
│                   MANAGEMENT (ADMIN/MANAGER)                      │
│                                                                   │
│  Input: PIN (6 digit)                                            │
│  Auth: super_admin_session cookie                                │
│  Can access: /super-admin/*, /api/admin/*, /api/super-admin/*    │
│  Security: PIN (plaintext in DB), Master PIN fallback            │
│                                                                   │
│  Login Endpoint:                                                 │
│  └─ /super-admin/login → POST /api/auth/super-admin/login       │
└──────────────────────────────────────────────────────────────────┘
```

---

## RINGKASAN TEMUAN

### ✅ Implementasi yang Sudah Berjalan
1. **Browser Fingerprinting** — FingerprintJS v5 terintegrasi, device binding otomatis
2. **Geofencing** — Haversine formula per-branch, hard enforcement
3. **Multi-Branch Architecture** — Home branch + additional access + global access
4. **Role-Based Access Control** — 3 level (STAFF, MANAGER, ADMIN) dengan restriction berlapis
5. **Photo Evidence** — Camera capture + Supabase Storage upload
6. **Server-Side Timestamp** — `new Date()` di server, bukan client
7. **PWA Support** — next-pwa enabled
8. **Branch-Scoped Queries** — Manager hanya lihat data branch yang diizinkan

### ⚠️ Catatan untuk Skripsi
1. **Device fingerprint = soft enforcement** — mismatch hanya warning, tidak blocking
2. **PIN disimpan plaintext** — bukan bcrypt/hash (security consideration)
3. **Session cookie tidak di-sign** — JSON string di cookie, bukan JWT
4. **Attendance auto-approved** — belum ada review/approval flow
5. **Geofencing hanya ke home branch** — employee multi-branch tetap validasi ke home branch
6. **FingerprintJS open-source** — akurasi ~60% (bukan Pro ~99.5%)
7. **Fallback fingerprint random** — jika gagal, generate random string (bisa bypass)
8. **totalStaff di dashboard hardcoded** — mock value 12
9. **Absensi berdasarkan localStorage di attendance page** — terpisah dari staff_session cookie
10. **Tidak ada rate limiting** — semua endpoint terbuka untuk brute force

