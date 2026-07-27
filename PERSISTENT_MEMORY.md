# PERSISTENT MEMORY — TIKNOL RESERVE WEB

> Knowledge graph build: `graphify-out/graph.json` (541 nodes, 862 edges, 51 communities, generated 2026-07-27 via `/graphify`).
> Audit report: `graphify-out/GRAPH_REPORT.md` (191 lines).
> Untuk query: `graphify query "<question>"` atau `graphify path "A" "B"`.

---

## 0. Cara query graphify (memory persisten)

```bash
graphify query "bagaimana flow absensi multi-layer bekerja?"          # BFS traversal
graphify query "siapa yang memanggil writeAuditLog?" --dfs            # DFS trace
graphify path "Haversine" "AuditLog"                    # shortest path antar konsep
graphify explain "getmanagementsession"                 # plain-language node explain
```

Graph cache: `graphify-out/graph.json`. Update incremental: `graphify --update` (hanya re-extract file berubah).

---

## 1. Identitas Project

- **Nama repo**: `tiknol-reserve-web` (Titik Nol Reserve Web)
- **Jenis**: Next.js 15 fullstack PWA — sistem manajemen cafe multi-cabang
- **Penulis**: Salmin Rasidin Thahir — NIM 195150707111021, Filkom UB 2026
- **Tema skripsi**: *Sistem Absensi Karyawan Berbasis Web dengan Validasi Browser Fingerprinting + Geofencing (Anti-Fraud Multi-Layer)*
- **Status pasca-cleanup (Opsi 1.5)**: Hanya 3 kategori fungsi tersisa:
  - **A. Absensi multi-layer security** (inti skripsi)
  - **B. Manajemen super-admin** (UI administrasi + demo enterprise)
  - **C. Landing + menu display-only** (branding publik)
- **Dihapus**: customer order flow, payment (Duitku+Midtrans), ticket QR, POS staff, kitchen-online, WA gateway, tests & script terkait, receiptGenerator, types order/midtrans.
- **Dipertahankan skema bisnis** (`Order/Product/ProductBranch/Voucher/Shift`) — agar halaman demo `/super-admin/{dashboard,revenue,vouchers}` masih berfungsi pakai data historis. Hanya **alur yang dibuang**, bukan tabelnya.

---

## 2. Stack Inti (dari community `Dependencies Manifest` + code)

| Lapis | Teknologi | Pembuktian |
|---|---|---|
| Framework | Next.js 15 App Router + React 19 | `package.json:25-31` |
| ORM/DB | Prisma 5.10 → PostgreSQL (Supabase) | `prisma/schema.prisma:6-10` |
| Auth | `jose` HS256 JWT 24h, `bcryptjs` cost-10 | `lib/session.ts`, `lib/hash.ts` |
| Device ID | `@fingerprintjs/fingerprintjs` v5 | `lib/fingerprint.ts` |
| Storage | Supabase Storage (`attendance-photos`, `product-images`) | `lib/supabaseAdmin.ts` |
| Realtime | Supabase Realtime postgres_changes | dipakai client-side (kitchen-online sudah dihapus) |
| PWA | `next-pwa` + `workbox-webpack-plugin` | `next.config.ts` |
| Test | Jest 30 + ts-jest (unit+integration) | `jest.config.ts` |
| Load test | JMeter 5.6.3 | `jmeter.log` |
| Usability | SUS + UAT Likert | `kuesioner/` |
| UI | framer-motion, recharts, qrcode.react, next-themes, lucide-react, driver.js | `package.json` |

---

## 3. Knowledge Graph Node.login — yang dipelajari

### 3.1 God nodes (paling terhubung — core abstractions)
1. `lib/management/session.ts::getManagementSession()` — **37 edges**. Pusat verifikasi sesi super-admin di semua `/api/admin/*`. Dipanggil hampir setiap route handler.
2. `lib/management/session.ts::isSuperAdmin()` — **32 edges**. Toggle RBAC ADMIN-vs-MANAGER. Conditional gate di branches/vouchers/settings.
3. `app/components/SuperAdminSessionProvider.tsx::useSuperAdminSession()` — **19 edges**. Client-side session context; role filter sidebar + mobile nav.
4. `lib/management/session.ts::getAllowedBranchIds()` — **16 edges**. Branch scoping utk multi-branch RBAC.
5. `scripts/test-attendance-flow.ts::runTests()` — **13 edges**. Entry point 9-skenario attendance test.

> Insight: Sesi manajemen (`getManagementSession`/`isSuperAdmin`) adalah **god node** — sentralitasnya menunjukkan RBAC menjadi cross-cutting concern dominan. Untuk/refactor: bisa dipertimbangkan dekorator/middleware per-route vs inline call.

### 3.2 Communities (knowledge clusters), 51 total

**Community inti skripsi (cohesion tinggi)**:

| CID | Label | Cohesion | Inti |
|---|---|---|---|
| 6 | Thesis Scope + Multi-Layer Security | 0.08 | Rationale, use case Bab 4, per-branch geofence, anti-replay nonce, soft enforcement. **Sumber: 18 docs di `Docs/` + `md/`** |
| 8 | Attendance Clock API | 0.18 | `POST /api/attendance/clock`, `getSettings()`, `writeAuditLog`, `getClientIp` — ordo 4-layer validation |
| 14 | Fraud Detection Metrics (AuditLog) | 0.33 | FraudType enum (8 kategori), Detection Rate 100% (5/5), AuditLog + table gap analysis |
| 12 | Attendance PWA Camera UI | 0.24 | `CameraCapture`, `PWAInstallPrompt`, `getDeviceFingerprint` — klien-side evidence capture |
| 13 | Fraud Test Script | 0.31 | `scripts/fraud-test.ts` + `scripts/test-attendance-flow.ts` setup/cleanup |
| 7 | Rate Limiter | 0.12 | in-memory IP:pathname, AUTH 30/15m, ATT 30/15m, ADMIN 100/15m |

**Community UI super-admin**:
| CID | Label | Inti |
|---|---|---|
| 1 | UI Skeletons + Access Pages | 31 skeletons + AccessDenied |
| 5 | Theme + Branch Context | BranchProvider, ThemeProvider, Haversine |
| 19 | Team Hub Page | `/team` link ke employees + attendance |
| 20 | Settings Page | profile + theme + system status |
| 21 | Voucher Form Modal | create/edit voucher |
| 22 | Branch Form Modal | RBAC Matrix (STAFF/MANAGER/ADMIN) |
| 31 | Super-Admin Dashboard UI | cards + hourly traffic + topSelling |
| 32 | Revenue Analytics UI | Recharts + drill-down |
| 33 | Vouchers Admin UI | grid + analytics |
| 34 | Branches Admin UI | CRUD |
| 35 | Employees Admin UI | CRUD + RESET_DEVICE action |

**Community infra**:
| CID | Label | Inti |
|---|---|---|
| 0 | PWA Workbox Service Worker | 75 nodes (auto-generate `public/sw.js`) |
| 10 | Workbox Cache Logic | `addToCacheList`, `createHandlerBoundToURL` |
| 11 | PWA Manifest Assets | manifest.json fields |
| 3 | Dependencies Manifest | package.json (45 nodes) |
| 9 | TypeScript Build Config | tsconfig.json compilerOptions |
| 23 | Session JWT Lib | DS256 + dual payment stack (Duitku vs Midtrans) legacy |
| 24 | PIN Hash Lib | bcrypt + SUS 78.54 result + JMeter load |
| 25 | GetClientIP Lib | XFF parsing + Voucher 7-layer validasi |
| 26 | Fingerprint Lib | FingerprintJS wrapper |
| 27 | Management Session Lib | RBAC primitives |
| 28 | Supabase Admin Lib | Proxy lazy-init + fallback stub A6 |
| 29 | Audit Logger Lib | `writeAuditLog` + `lastFraudAt` |
| 30 | Prisma Client Singleton | `lib/prisma.ts` |
| 45 | Prisma Schema ERD | 11 model + 5 enum |
| 47 | Migrations History | 7 folder migrations |
| 48 | Seed Multibranch Script | seed branch HQ |

**Community scaffold (ikut tersimpan walau tidak skripsi)**:
| CID | Label | Inti |
|---|---|---|
| 17 | Jest Mock Server | `__mocks__/next-server.ts` |
| 18 | PIN Bcrypt Migration | `scripts/migrate-pin-hash.ts` |
| 16 | Realtime Fix Script | `scripts/fix_realtime.js` |
| 49 | Public Menu Page (Display-Only) | `app/(public)/menu/page.tsx` |
| 50 | Landing Page + Admin Gate | `app/(public)/page.tsx` |

### 3.3 Surprising connections (INFERRED — implicit via graph)

Komunitas graph menujukkan **konsep yang sama muncul di banyak dokumen tanpa link struktural**:

1. `Haversine Geofencing per branch` (md/analisis_tiknol.md) ⇄ `Haversine formula implementation` (Docs/slide-lanjutan.md) — **INFERRED semantically_similar**
2. `Haversine Geofencing per branch` ⇄ `Geofencing Haversine + Clock-In flow` (Docs/walkthrough.md.resolved) — impl Implementation di graph membuktikan konsistensi Bab 3 → code
3. `Branch-Based Access Control + Least Privilege` ⇄ `Least Privilege & data isolation rationale` (Docs/DRAFT_BAB4_ANALISIS_KEBUTUHAN.md) — tidy logic of RBAC scopes
4. `Soft enforcement rationale (security vs usability)` (Docs/DRAFT_BAB4_FINAL.md) ⇄ `Soft Enforcement on device mismatch` (md/analisis_tiknol.md) — trade-off design intent
5. `Per-Branch Geofence hard enforcement` (md/arsitektur-recap.md) ⇄ `Geofencing Haversine + Clock-In flow` — konsep di-recap di arsitektur

> Insight: Graph menunjukkan **3 layer dokumen paralel** (proposal/DRAFT Bab 4/FINAL vs recap `md/` vs walkthrough) yang konsisten membahas konsep sama — bukti bahwa Bab 4 skripsi benar-benar diconverge ke kode. Berguna untuk pertahanan "landasan teori → implementasi" di sidang.

### 3.4 Hyperedges (group relationships dari graph)

1. **4-Layer Attendance Security Pipeline** (0.95) — dokumentasi_sistem_akhir + device_fingerprinting + geofencing + anti_replay_nonce + audit_log
2. **Fraud Evaluation Metrics** (0.85) — detection_rate + false_positive_rate + SUS_score + JMeter_load + detection_rate_result
3. **Session & RBAC Auth Layers** (0.85) — staff_session + super_admin_session + middleware_gate + branch_access_control + rbac_matrix

### 3.5 Ambiguous edges (review-worthy)

- `Middleware rate-limit + RBAC + branch gate` ↔ `Next.js create-create-app scaffold` [AMBIGUOUS]: README.md, relation `conceptually_related_to`. Confidence rendah. Skip — noise dari README generic.

### 3.6 Knowledge gaps (dari graph)

- **154 isolated nodes** (`prisma`, `mockCookieStore`, `AttendanceRecord`, dll) — kebanyakan terminal leaf function/data, bukan dokumentasi yang hilang. Normal.
- **19 thin communities** (≤2 nodes) — skip dari report; bisa eksplorasi via `graphify query` bila perlu.

---

## 4. Database ERD (dari community `Prisma Schema ERD`)

Sumber: `prisma/schema.prisma` pasca-Opsi 2b. **7 model + 4 enum** — 100% in-scope skripsi.

**In-scope skripsi** (semua dipertahankan):
- `Branch` (geofence lat/lng/maxRadius, openingHours)
- `Employee` (deviceId, failedAttempts, lockedUntil, mismatchCount, suspendedUntil, lastFraudAt, role, isGlobalAccess)
- `EmployeeAccess` (M:N junction multi-branch)
- `Attendance` (photo, gpsAccuracy, isMock, deviceId, nonce unique, status)
- `AuditLog` (FraudType enum 8 kategori, resolved flag)
- `LoginAttempt` (IP-keyed brute force log)
- `Settings` (fraud knobs: gpsAccuracyThreshold, maxPhotoBytes, maxDeviceMismatches, mismatchWindowMs, mismatchSuspendMs, maxLoginAttempts, lockoutDurationMs, nonceDisabled)

**Enum**: `EmployeeRole` (STAFF/MANAGER/ADMIN), `AttendanceType` (CLOCK_IN/CLOCK_OUT), `AttendanceStatus` (PENDING/APPROVED/REJECTED/CORRECTED), `FraudType` (8 kategori fraud).

**Dihapus dari `prisma/schema.prisma`**: `Product`, `ProductBranch`, `Order`, `Voucher`, `Shift`, enum `VoucherType`. Halaman `/super-admin/revenue`, `/super-admin/vouchers` dan API terkait juga ikut dihapus. Dashboard `/super-admin/dashboard` direbuild fokus absensi.

**Belum di-migrate ke DB**: `npx prisma migrate dev --name drop_business_tables` untuk eksekusi `DROP TABLE` ke Postgres. Lihat section 12 di bawah.

---

## 5. Flow Sistem (dari graph + code)

### 5.1 Attendance Clock (Community 8)

```mermaid
sequenceDiagram
  participant K as /attendance (PWA)
  participant M as Middleware
  participant A as POST /api/attendance/clock
  participant DB
  participant S as Supabase Storage
  participant L as AuditLog

  K->>K: CameraCapture (rear + watermark + JPEG 0.65)
  K->>K: FingerprintJS visitorId
  K->>K: geolocation high-accuracy → lat/lng/acc/isMock
  K->>K: crypto.randomUUID → nonce
  M->>A: rate-limit (30/15m IP:pathname)
  K->>A: POST { employeeId, type, photoBase64, deviceId, lat, lng, accuracy, isMock, nonce }
  A->>A: nonce unique check → AuditLog.REPLAY if dup 409
  A->>A: identity (isActive, suspendedUntil)
  A->>A: layer 2 device (bind/mismatch counter → suspend)
  A->>A: layer 3 GPS acc threshold + mock flag + Haversine radius
  S->>A: photo upload (graceful A6)
  A->>DB: insert Attendance (APPROVED/PENDING)
  A->>L: AuditLog + employee.lastFraudAt
```

### 5.2 Super-Admin Login (Community 37)

```mermaid
sequenceDiagram
  participant U as /super-admin/login
  participant A as POST /api/auth/super-admin/login
  participant DB
  participant L as AuditLog
  A->>DB: count LoginAttempt by IP (15m window)
  A->>U: 423 if ≥5 + Retry-After + ACCOUNT_LOCKED
  A->>DB: iterate Employee{ADMIN,MANAGER} isActive → verifyPin (bcrypt)
  A->>A: signManagementSession (jose HS256 24h)
  A->>U: Set-Cookie super_admin_session
  A->>DB: reset failedAttempts OR INSERT fail + BRUTE_FORCE
```

### 5.3 Landing → Menu → Admin Gate

```mermaid
flowchart LR
  L["/ (landing 4 outlet)"] -- "EXPLORE MENU" --> M["/menu display-only"]
  L -- "Lock icon" --> G["Admin Gate modal"]
  G -- "/super-admin/login" --> S["PIN → dashboard"]
  M --> APIP["GET /api/products?branchId="]
```

---

## 6. RBAC Matrix (dari graph + middleware + UI guards)

`isSuperAdmin = (session.role === 'ADMIN')` (`lib/management/session.ts`). Filter menu: `superAdminOnly === true ? role==='ADMIN' : true`.

| Halaman/API | Public | STAFF | MANAGER (Admin cabang) | ADMIN (Super Admin) |
|---|:-:|:-:|:-:|:-:|
| `/`, `/menu`, `/api/branches`, `/api/products` | ✅ | ✅ | ✅ | ✅ |
| `/attendance`, `/api/attendance/*` | ✅* | ✅* | ✅* | ✅* |
| `/api/auth/super-admin/login` (PIN) | ✅ | ✅ | ✅ | ✅ |
| `/super-admin/dashboard` | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/attendance` (rekap+correction) | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/employees` (CRUD + RESET_DEVICE) | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/revenue` (direct URL) | ❌ | ❌ | ✅ | ✅ |
| `/super-admin/vouchers`, `/manage` | ❌ | ❌ | ❌ `<AccessDenied>` | ✅ |
| `/super-admin/branches`, `/settings` | ❌ | ❌ | ❌ | ✅ |
| `/api/admin/audit-stats` | ❌ | ❌ | ✅ | ✅ |

\* Attendance = Employee ID only (tidak butuh JWT); butuh hash session untuk update correction action.

> Terminologi konsisten: "Super Admin" = role `ADMIN`. "Manager" = role `MANAGER`. "Admin" istilah umum untuk Manager+SuperAdmin. Login via endpoint yang sama `/api/auth/super-admin/login`.

---

## 7. Bug & Caveat Listing (dari analisis + graph)

### 7.1 Bug UX (dicatat awal Juli 2026, belum di-fix)
- **[bug-nav]** Dashboard, Revenue, Vouchers **orphan** — tidak link dari sidebar `layout.tsx:31-36` maupun `SuperAdminMobileNav.tsx:18-22`. Manual URL only. (Dampak sidang: demonstrasi terasa patah setelah pindah dari dashboard)
- **Pre-existing TS lint**: `validator.ts` async params + `VoucherFormModal.applicableBranches` (bukan akibat cleanup)

### 7.2 Keamanan residual (untuk pertahanan sidang)
- `lib/session.ts:4` secret fallback `MIDTRANS_SERVER_KEY` → hardcoded `'titiknol-reserve-fallback-secret-key-2026'` bila `SESSION_SECRET` unset. Hardening: set `SESSION_SECRET` di `.env.local`
- `lib/getClientIp.ts:8` percaya `x-forwarded-for[0]`. Audit & brute-force IP-key rawan spoof bila proxy misconf. Mitigasi: validasi header source TLS terminator
- `notify-whatsapp/route.ts:30` log 5-char awal FONNTE token prefix. Setelah cleanup: file sudah dihapus, tapi catat bila ada retain

### 7.3 Terminolog (rencana refactor opsional)
- Folder rute `/super-admin/*` isi ADMIN+MANAGER → misnomer. Rename `/management/*` bila waktu sidang lebih konsisten. Tapi ada work (semua link, middleware, context nama)

---

## 8. Test Postur (dari graph communities 4, 13, 14, 24)

| Jenis | Lokasi | Catatan |
|---|---|---|
| Unit (Jest) | `__tests__/unit/{haversine-geofencing,employee-id-generation}.test.ts` | pure logic |
| Integration (Jest) | `__tests__/integration/{auth-superadmin-login,admin-employees}.test.ts` | bcrypt/JWT/CRUD |
| Fraud sim | `scripts/test-attendance-flow.ts` (9), `test-security-comprehensive.ts` (33), `fraud-test.ts` | multi-layer test |
| Black-box report | `HASIL_TESTING.md` | 97% pass (41/42) |
| Load | JMeter 5.6.3 (`jmeter.log` 2026-07-16) + `testinge2e/` (dihapus) | performance validation |
| Usability | `kuesioner/` SUS target ≥71 Good + UAT Likert 1–5 | `Docs/UJI_SISTEM.md` |
| Coverage | `coverage/lcov.info` | LCOV |

> `testinge2e/` webhook-storm dihapus saat cleanup (system B load). Post-test sekarang fokus pada sistem A.

---

## 9. Knowledge-graph artifacts

Lokasi: `/Users/macbooksale/Work/Projects/tiknol-local/tiknol-reserve-web/graphify-out/`

| File | Isi |
|---|---|
| `graph.json` | Raw graph (NetworkX node-link JSON) |
| `graph.html` | Interactive HTML viewer — open in browser |
| `GRAPH_REPORT.md` | Audit report (191 lines): god nodes, communities, surprising connections, suggested questions |
| `.graphify_python` | Python interpreter (uv tool) |
| `.graphify_root` | Scan root (`.`) |
| `manifest.json` | For `--update` incremental re-extract |
| `cost.json` | Token cost tracker |
| `.graphify_labels.json` | 51 community labels |
| `cache/` | Semantic extraction cache (for incremental update) |

---

## 10. Suggested Questions (graphify-suggested)

Graph menunjukkan pertanyaan unik yang bisa dijawab via traversal:

1. **Apa hubungan eksak antara `Middleware rate-limit + RBAC + branch gate` dan `Next.js create-create-app scaffold`?** (ambig edge — tinjau sebagai noise)
2. **Kenapa `prisma` (singleton) connect `Dependencies Manifest` ↔ `API Route Handlers`?** (high betweenness 0.032 — cross-community bridge)
3. **Apa connect `prisma`, `mockCookieStore`, `mockCookieStore` ke system?** (154 isolated nodes → dokumentasi gap)
4. **Apakah `PWA Workbox Service Worker` (cohesion 0.06) perlu dipecah?** (cohesion terlemah di graph)
5. **Apakah `UI Skeletons + Access Pages` (cohesion 0.05) perlu dipecah?**

> Untuk eksplorasi: `graphify path "Haversine" "AuditLog"` — trace kalimat Bab 4 → tabel fraud.

---

## 11. Demo Langkah Sidang (checkpoint)

1. **Login super-admin**: `/` → footer Lock → "/super-admin/login" → PIN `000000` (master) atau PIN Employee hashed. Atau buat MANAGER via UI `employees` (Opsi B) untuk demo role.
2. **Demo absensi**: `/attendance` → Employee ID → MASUK → camera + GPS + fingerprint → lihat validasi 4-layer → bukti di `AuditLog`
3. **Demo fraud rejection**: simulasi mock GPS / low accuracy via DevTools → lihat `AuditLog` FraudType.MOCK_LOCATION
4. **Demo brute-force**: 5x PIN salah → 423 + Retry-After → lihat `AuditLog.ACCOUNT_LOCKED`
5. **Demo metrik**: `/api/admin/audit-stats` → detection rate + false positive rate
6. **Landing ritual**: `/` → outlet map → EXPLORE MENU → `/menu` (display only)

---

## 12. Update Routine

Jika ada perubahan besar setelah sidang:
```bash
graphify --update              # incremental re-extract (hanya file berubah)
graphify --cluster-only        # re-cluster jika struktur kode berubah banyak
graphify query "<pertanyaan>"  # query graph existing
```

Refresh memori ini bila:
- Tambah/hapus komunitas baru
- Bug-nav selesai di-fix → update section 7.1
- Refactor RBAC → update section 6
- Bab 4 skripsi usai → restore terminologi info di section 6

---

## 14. Migrasi DB (eksekusi `DROP TABLE` ke Postgres)

`prisma/schema.prisma` sudah dibersihkan dari 5 model bisnis, tapi DB asli di Supabase masih menyimpan tabel `Product`, `ProductBranch`, `Order`, `Voucher`, `Shift`. Untuk eksekusi penuh:

```bash
# 1. Backup dulu
pg_dump "$DATABASE_URL" > "backup_pre_drop_$(date +%Y%m%d_%H%M).sql"

# 2. Generate + apply migration
npx prisma migrate dev --name drop_business_tables

# Prisma akan generate SQL:
#   DROP TABLE "ProductBranch";
#   DROP TABLE "Product";
#   DROP TABLE "Order";
#   DROP TABLE "Voucher";
#   DROP TABLE "Shift";
#   DROP TYPE "VoucherType";
#   (plus index drops)

# 3. Verifikasi via Prisma Studio
npx prisma studio
# Sidebar harusnya hanya 7 model: Branch, Employee, EmployeeAccess,
# Attendance, AuditLog, LoginAttempt, Settings.

# 4. (Opsional) hapus migration history lama yang reference tabel bisnis:
# prisma/migrations/20260123111120_  (init - buat Order)
# prisma/migrations/20260127225207_add_shift_table
# prisma/migrations/20260128162454_add_voucher_system
# prisma/migrations/20260128193501_add_order_type_field
# prisma/migrations/20260129121846_add_advanced_voucher_rules
# prisma/migrations/20260129165359_add_product_customization
# Rekomendasi: biarkan history, tambahkan 1 migration baru "drop_business_tables".
```

**Rollback**: backup `.sql` dari step 1 bisa di-restore via `psql` jika eksekusi drop gagal.

**Verifikasi sukses**: setelah migrate, `prisma studio` menunjukkan **7 tabel** dan Prisma client tidak error saat di-require.

---

## 13. Catatan

- **Duitku** vars di `.env` (`DUITKU_MERCHANT_KEY/CODE/SANDBOX`) kini unused (cleanup) → bisa di-strip bila bersih
- **MIDTRANS** vars di `.env` (`MIDTRANS_SERVER_KEY/CLIENT_KEY/NEXT_PUBLIC_*`) also unused
- **`SESSION_SECRET`** belum di `.env` → fallback hardcoded. HARUS set sebelum production/sidang
- **`NEXT_PUBLIC_SUPABASE_URL`** & **`NEXT_PUBLIC_SUPABASE_ANON_KEY`** tidak di `.env` → diandalkan dari `.env.local` (gitignored)
- `.env` duplikat 2x `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY` + `NEXT_PUBLIC_APP_BASE_URL` → bersihkan bila luang

---

*Diproduksi oleh sesi opencode 2026-07-27. Graphify build: 541 nodes, 51 communities. Refresh bila kodemu berubah.*