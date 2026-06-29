# 📖 PANDUAN LOGIN & PENGGUNAAN SISTEM

## 🚀 Cara Menjalankan Server

```bash
# 1. Jalankan development server
npm run dev

# 2. Buka browser
http://localhost:3000
```

---

## 🔐 1. LOGIN STAFF (Karyawan)

### URL: `http://localhost:3000/login`

### Data Login Staff:

| Employee ID | Nama | Role | PIN |
|-------------|------|------|-----|
| **EMP-001** | Alan | STAFF | (tidak ada PIN) |
| **EMP-002** | Cepro | STAFF | (tidak ada PIN) |
| **DEV0ALE** | ALE | STAFF | (tidak ada PIN) |

### Cara Login Staff:
1. Buka halaman `/login`
2. Masukkan **Employee ID** (contoh: `EMP-001`)
3. Klik **"Login to Dashboard"**
4. Akan redirect ke `/admin/pos` (Point of Sale)

**Catatan:** Login staff hanya perlu Employee ID, tidak perlu password/PIN.

---

## 🔐 2. LOGIN SUPER ADMIN / MANAGER

### URL: `http://localhost:3000/super-admin/login`

### Data Login Super Admin:

| ID | Nama | Role | PIN |
|----|------|------|-----|
| **EMP-003** | Agus | MANAGER | `123456` (sudah di-hash) |
| **EMP-004** | Manager Bacan | MANAGER | `123456` (sudah di-hash) |

### Master PIN (Emergency Access):
```
PIN: 000000
```

### Cara Login Super Admin:
1. Buka halaman `/super-admin/login`
2. Masukkan **PIN** (6 digit)
3. Klik **"AUTHENTICATE"**
4. Akan redirect ke `/super-admin/dashboard`

**Catatan:**
- PIN sekarang di-hash dengan bcrypt (tidak disimpan plaintext)
- Session menggunakan JWT yang di-sign
- Rate limiting: 5x percobaan per 15 menit

---

## 📍 3. DATA CABANG (BRANCHES)

| Cabang | Kode | Koordinat | Radius |
|--------|------|-----------|--------|
| **Titik Nol Malang** | MLG | -7.943988, 112.606133 | 20 meter |
| **Titik Nol Bacan** | BCN | -0.650211, 127.478279 | 20 meter |
| **Titik Nol Ternate** | TTE | 0.781132, 127.37826 | 20 meter |
| **Main HQ** | HQ | 0, 0 | 100 meter |

---

## 📱 4. HALAMAN ABSENSI (Attendance)

### URL: `http://localhost:3000/attendance`

### Cara Menggunakan:
1. Buka halaman `/attendance`
2. Masukkan **Employee ID** (contoh: `EMP-001`)
3. Klik **"Login to System"**
4. Klik **"MASUK"** (CLOCK IN) untuk absen masuk
5. Klik **"PULANG"** (CLOCK OUT) untuk absen pulang

**Catatan:**
- Memerlukan akses GPS/lokasi
- Harus berada dalam radius cabang (20m untuk Malang, 100m untuk HQ)
- Memerlukan foto selfie sebagai bukti

---

## 🛡️ 5. FITUR KEAMANAN YANG SUDAH DIIMPLEMENTASIKAN

### A. PIN Hashing (bcrypt)
- ✅ PIN manager sudah di-hash di database
- ✅ Verifikasi menggunakan bcrypt compare
- ✅ Tidak ada PIN plaintext yang tersimpan

### B. Session JWT (JSON Web Token)
- ✅ Cookie di-sign dengan secret key
- ✅ Tidak bisa di-forge oleh attacker
- ✅ Auto-expire setelah 24 jam
- ✅ HttpOnly (tidak bisa diakses JavaScript)

### C. Rate Limiting
- ✅ 5 request per 15 menit untuk login
- ✅ 10 request per 15 menit untuk attendance
- ✅ 100 request per 15 menit untuk admin API
- ✅ Mencegah brute force attack

---

## 🧪 6. CARA TEST LOGIN

### Test Staff Login:
```bash
curl -X POST http://localhost:3000/api/auth/staff/login \
  -H "Content-Type: application/json" \
  -d '{"employeeId":"EMP-001"}'
```

### Test Super Admin Login:
```bash
curl -X POST http://localhost:3000/api/auth/super-admin/login \
  -H "Content-Type: application/json" \
  -d '{"pin":"000000"}'
```

### Test Super Admin Login (Manager PIN):
```bash
curl -X POST http://localhost:3000/api/auth/super-admin/login \
  -H "Content-Type: application/json" \
  -d '{"pin":"123456"}'
```

---

## 📊 7. ROUTE TREE

```
/                          → Landing page (homepage)
/menu                      → Menu pelanggan (customer)
/ticket/[id]               → Tiket digital (setelah payment)

/login                     → Login Staff (POS access)
/attendance                → Absensi karyawan (GPS + Foto)

/super-admin/login         → Login Super Admin (PIN)
/super-admin/dashboard     → Dashboard overview
/super-admin/employees     → CRUD Employee
/super-admin/attendance    → Monitoring absensi
/super-admin/branches      → Manajemen cabang

/admin/pos                 → Point of Sale
/admin/kitchen-online      → Kitchen display
/admin/menu                → Menu management
```

---

## ⚠️ 8. TROUBLESHOOTING

### Problem: Login gagal
- Pastikan server running (`npm run dev`)
- Pastikan Employee ID sudah benar (uppercase)
- Untuk super admin: pastikan PIN 6 digit

### Problem: Geofencing rejected
- Pastikan GPS aktif di browser
- Pastikan berada dalam radius cabang
- Jika di localhost: gunakan koordinat cabang Malang: `-7.943988, 112.606133`

### Problem: Rate limited (429)
- Tunggu 15 menit sebelum mencoba lagi
- Atau restart server development

### Problem: Session expired
- Login ulang
- Cookie auto-expire setelah 24 jam

---

## 📞 9. INFO TEKNIS

**Database:** PostgreSQL (localhost:5432)
**Database Name:** tiknol_reserve_local
**Schema:** Prisma + PostgreSQL

**JWT Secret:** Menggunakan `MIDTRANS_SERVER_KEY` sebagai fallback
**Session Cookie:**
- `staff_session` → untuk staff
- `super_admin_session` → untuk admin/manager

---

## 🎓 10. TIPS UNTUK SKRIPSI

Saat sidang/demo, Anda bisa demo:
1. ✅ Login staff → tunjukkan JWT cookie di browser dev tools
2. ✅ Login super admin → tunjukkan PIN hashing di database
3. ✅ Rate limiting → coba login 5x dengan PIN salah
4. ✅ Geofencing → tunjukkan reject saat GPS jauh dari cabang
5. ✅ Session security → tunjukkan cookie tidak bisa diubah

**Catatan untuk sidang:**
- Sistem ini menggunakan JWT (bukan session plaintext)
- PIN di-hash dengan bcrypt (cost factor 10)
- Rate limiting mencegah brute force
- Geofencing menggunakan Haversine formula
- Multi-branch architecture dengan access control

---

Dibuat: 2026-06-11 | OpenCode
