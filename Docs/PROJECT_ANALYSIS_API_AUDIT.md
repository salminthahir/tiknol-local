# Analisa Project & Audit Flow API Backend

## 1) Project ini fungsinya apa?

Project ini adalah **platform order online + POS internal** untuk bisnis kafe multi-cabang (**Titik Nol Reserve**), dengan alur utama:

- **Customer side**: pilih cabang, lihat menu per cabang, checkout, bayar via payment gateway, lihat tiket/status order.
- **Staff/POS side**: login staff, buat order tunai, lihat antrean kitchen, update status order.
- **Management/Super Admin**: kelola cabang, menu, karyawan, voucher, laporan revenue, attendance.
- **Realtime**: update status order ke dashboard/ticket via Supabase Realtime (listen perubahan tabel `Order`).

## 2) Tech stack yang digunakan

| Area | Teknologi |
|---|---|
| Frontend + Backend | Next.js 15 (App Router), React 19, TypeScript |
| Styling/UI | Tailwind CSS v4, Framer Motion, Lucide React, Recharts |
| ORM + Database | Prisma 5 + PostgreSQL |
| Storage + Realtime | Supabase (Storage + Realtime) |
| Payment | **Duitku (aktif)**, Midtrans (masih ada jejak/legacy) |
| WA Notification | Fonnte API |
| PWA | next-pwa + workbox |
| Testing | Jest + ts-jest (unit + integration) |
| Linting | ESLint (Next core-web-vitals + TS config) |

## 3) Yang diperlukan untuk menjalankan sistem

### Kebutuhan runtime/infrastruktur

- Node.js environment untuk Next.js
- PostgreSQL (via `DATABASE_URL`, `DIRECT_URL`)
- Supabase project (Storage bucket + Realtime)
  - bucket yang dipakai: `product-images`, `attendance-photos`
- Duitku merchant credentials
- Fonnte API token (untuk WA)
- Domain/app base URL yang benar untuk callback & return URL payment

### Environment variables yang dipakai code

- `DATABASE_URL`, `DIRECT_URL`
- `NEXT_PUBLIC_APP_BASE_URL`
- `DUITKU_MERCHANT_CODE`, `DUITKU_MERCHANT_KEY`, `DUITKU_SANDBOX`
- `MIDTRANS_SERVER_KEY`, `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY` (legacy path masih ada)
- `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY`
- `FONNTE_API_TOKEN`
- `SUPER_ADMIN_PIN`

## 4) Audit flow backend API (end-to-end)

### Arsitektur flow utama (customer online order)

1. Frontend `/menu` ambil produk per cabang via `GET /api/products?branchId=...`.
2. Customer checkout dari `components/CheckoutButton.tsx`.
3. Frontend request metode bayar: `POST /api/payment/methods`.
4. Frontend create transaksi: `POST /api/tokenizer`.
   - API buat record `Order` status `PENDING` di PostgreSQL.
   - API call Duitku, simpan reference/payment URL ke `order.snapToken` (sementara), return `paymentUrl`.
5. Customer redirect ke payment page Duitku.
6. Callback gateway masuk ke `POST /api/notification`.
   - Validasi signature callback Duitku.
   - Update status order (`PENDING/PAID/FAILED`).
   - Jika `PAID`, trigger WA notification via internal `sendWhatsAppNotification` -> `POST /api/notify-whatsapp`.
7. Ticket page (`/ticket/[id]`) baca status order dari DB + subscribe realtime Supabase untuk perubahan status lanjutan (`PREPARING/READY/COMPLETED`) dari staff.

### Auth & middleware flow

- Middleware aktif di:
  - `/menu` (redirect `order_id` -> `/ticket/[id]`)
  - `/super-admin/:path*`
  - `/admin/:path*`
  - `/api/admin/:path*`
- Proteksi `/api/admin/*`:
  - butuh cookie `staff_session` **atau** `super_admin_session`
  - tanpa cookie -> `401`
  - ada `branchId` query -> validasi akses cabang dari cookie staff
- Login:
  - Staff: `POST /api/auth/staff/login` (berbasis `employeeId`)
  - Super admin: `POST /api/auth/super-admin/login` (PIN / env master PIN)

## 5) API inventory (ringkas)

### Public / customer-facing

| Endpoint | Method | Auth | Fungsi |
|---|---|---|---|
| `/api/branches` | GET | No | Ambil daftar cabang aktif |
| `/api/products` | GET | No | Ambil produk tersedia per branch |
| `/api/vouchers/validate` | POST | No | Validasi voucher |
| `/api/payment/methods` | POST | No | Ambil metode bayar Duitku |
| `/api/tokenizer` | POST | No | Buat order + inisiasi pembayaran |
| `/api/notification` | POST | No (signature based) | Webhook callback payment |
| `/api/payment/check-status` | POST | No | Polling status transaksi |
| `/api/order/[id]` | GET | No | Ambil detail order by ID |
| `/api/notify-whatsapp` | POST | No | Kirim WA via Fonnte |

### Staff/Superadmin Auth

| Endpoint | Method | Auth | Fungsi |
|---|---|---|---|
| `/api/auth/staff/login` | POST | No | Login staff + set cookie session |
| `/api/auth/staff/logout` | POST | Staff | Hapus cookie staff |
| `/api/auth/super-admin/login` | POST | No | Login super-admin |
| `/api/auth/super-admin/logout` | POST | Super-admin | Hapus cookie super-admin |
| `/api/auth/me` | GET | Cookie | Baca sesi user aktif |
| `/api/auth/session` | POST | No | Set cookie sesi dari payload client |

### Admin domain (`/api/admin/*`, diproteksi middleware)

| Endpoint group | Method | Fungsi |
|---|---|---|
| `/api/admin/orders` | GET | Daftar order (branch-aware) |
| `/api/admin/update-status` | POST | Update status order |
| `/api/admin/pos-history` | GET | Riwayat order POS tunai |
| `/api/admin/products` | GET/POST/PUT/DELETE | CRUD produk + branch pricing |
| `/api/admin/upload` | POST | Upload image produk ke Supabase |
| `/api/admin/employees` | GET/POST/PATCH/DELETE | CRUD karyawan + akses cabang |
| `/api/admin/attendance` | GET | Data attendance harian |
| `/api/admin/settings` | GET/POST | Pengaturan global |
| `/api/admin/revenue` | GET | Analytics revenue |
| `/api/admin/branches` | GET/POST | List/create cabang |
| `/api/admin/branches/[id]` | PUT/DELETE | Update/delete cabang |
| `/api/admin/vouchers` | GET/POST | List/create voucher |
| `/api/admin/vouchers/[id]` | GET/PUT/DELETE | Detail/update/delete voucher |
| `/api/admin/vouchers/analytics` | GET | Analitik penggunaan voucher |

### Lainnya

| Endpoint | Method | Auth | Fungsi |
|---|---|---|---|
| `/api/cash-order` | POST | Staff | Buat order tunai (`PAID`) |
| `/api/attendance/clock` | POST | No | Clock-in/out + geo + photo upload |
| `/api/attendance/status` | GET | No | Cek status attendance employee |
| `/api/super-admin/dashboard` | GET | No (di route) | Statistik dashboard super-admin |
| `/api/payment/reset` | POST | No | Reset token pembayaran (legacy Midtrans path) |

## 6) Temuan audit (prioritas)

### High

1. **Session cookie tidak ditandatangani/terenkripsi**  
   `staff_session` berisi JSON plain yang diparse langsung; route authorization banyak bergantung pada isi cookie ini.

2. **`/api/auth/session` mempercayai payload dari client**  
   Endpoint menerima `email/userId/role` lalu set cookie tanpa verifikasi token server-side.

3. **Beberapa endpoint sensitif tanpa guard auth eksplisit di route**  
   Contoh: `/api/super-admin/dashboard`, `/api/attendance/*`, `/api/notify-whatsapp`, `/api/order/[id]`, `/api/payment/check-status`.

4. **Risk spam abuse di `/api/notify-whatsapp`**  
   Endpoint publik bisa dipanggil arbitrary payload untuk trigger WA send.

### Medium

1. **Inconsistency payment stack (Duitku vs Midtrans)**  
   - Checkout utama pakai Duitku.
   - Ticket UI masih load Midtrans Snap script + `window.snap.pay(...)`.
   - `snapToken` dipakai menyimpan reference/paymentUrl Duitku.
   Ini rawan flow resume payment salah.

2. **`/api/payment/reset` memanggil API Midtrans yang tidak ada di helper**  
   Route memanggil `snap.transaction.cancel(...)`, tapi helper `lib/midtrans.ts` tidak expose struktur itu.

3. **`next.config.ts` mematikan gate kualitas build**  
   `eslint.ignoreDuringBuilds: true` dan `typescript.ignoreBuildErrors: true` meningkatkan risiko bug lolos deploy.

### Low

1. Banyak penggunaan `(prisma as any)` dan `status as any` mengurangi type safety.
2. Logging cukup verbose pada alur payment/notification; perlu sanitasi agar tidak bocor data sensitif di production logs.

## 7) Rekomendasi perbaikan cepat

1. Ganti session ke **signed token** (JWT/HMAC) + server-side verification di middleware/route.
2. Tutup endpoint publik yang sensitif (minimal auth/rate limit/ip allowlist untuk webhook/WA).
3. Rapikan payment flow jadi satu provider aktif (Duitku-only atau Midtrans-only), hapus legacy path yang konflik.
4. Tambah validasi role granular (mis. super-admin only) di route, bukan hanya prefix middleware.
5. Aktifkan kembali type-check/lint gate saat CI/build production.

## 8) File utama yang dianalisa

- `package.json`
- `prisma/schema.prisma`
- `middleware.ts`
- `next.config.ts`
- `lib/prisma.ts`, `lib/duitku.ts`, `lib/midtrans.ts`, `lib/whatsapp.ts`, `lib/supabaseAdmin.ts`
- `app/context/BranchContext.tsx`
- Seluruh route handler di `app/api/**/route.ts` (auth, payment, admin, attendance, branch, voucher, order)
- `components/CheckoutButton.tsx`
- `app/(public)/menu/page.tsx`
- `app/(public)/ticket/[id]/page.tsx`
- `app/(public)/ticket/[id]/TicketUI.tsx`
- `app/(staff)/admin/kitchen-online/page.tsx`
- `jest.config.ts`, `eslint.config.mjs`, serta struktur test di `__tests__/`

