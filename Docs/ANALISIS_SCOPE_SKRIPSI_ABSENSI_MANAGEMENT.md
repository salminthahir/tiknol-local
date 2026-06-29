# Analisis Scope Skripsi (Fokus Absensi Karyawan & System Management)

## 1. Konteks

Dokumen ini menyelaraskan:

1. **Proposal skripsi (Bab 1–3)** bertema *device fingerprinting + geofencing* untuk pencegahan fraud absensi.
2. **Kondisi implementasi aktual project** `tiknol-reserve-web` berdasarkan audit API yang sudah dibuat.

Tujuan utamanya adalah menentukan **scope skripsi yang realistis, kuat secara akademik, dan sesuai sistem yang benar-benar berjalan**.

---

## 2. Ringkasan Temuan Utama

Fitur absensi pada project ini **sudah ada dan berjalan** (clock in/out, geofencing, device binding, attendance monitoring), serta didukung modul manajemen (employee, branch, attendance admin).

Namun, ada gap penting terhadap rancangan Bab 3:

- Proposal menulis arsitektur **React + Node/Express + JWT + bcrypt**, sedangkan implementasi aktual adalah **Next.js fullstack + cookie session**.
- Konsep **multi-layer security 4 lapis** di proposal belum seluruhnya terimplementasi penuh (khususnya behavioral anomaly layer dan fraud log terstruktur).
- Device verification saat ini cenderung **“soft enforcement”** (device mismatch diberi warning, bukan hard-block).

---

## 3. Pemetaan Proposal Bab 3 vs Implementasi Aktual

| Komponen | Di Proposal | Di Implementasi Saat Ini | Status |
|---|---|---|---|
| Arsitektur aplikasi | React + Express + PostgreSQL | Next.js App Router (frontend+backend), Prisma, PostgreSQL | **Perlu penyesuaian Bab 3** |
| Device fingerprinting | FingerprintJS + hash verifikasi | FingerprintJS di client, dikirim `deviceId`, disimpan per employee | **Sebagian sesuai** |
| Geofencing | GPS + Haversine server-side | Sudah ada validasi jarak ke koordinat branch + `maxRadius` | **Sesuai** |
| Attendance core | Check-in/out + metadata | `POST /api/attendance/clock` + foto + lokasi + device | **Sesuai** |
| Device registration | Dikelola admin | Bind otomatis saat pertama kali; reset device via manajemen employee | **Sebagian sesuai** |
| Multi-layer auth | Username/password + JWT + device + location + anomaly | Staff login berbasis employee ID + cookie; device+location ada; anomaly belum formal | **Belum penuh** |
| Fraud logging | Tabel khusus `fraud_logs` | Belum ada tabel fraud log khusus (lebih banyak console/log respons) | **Gap** |
| Dashboard monitoring | Real-time monitoring manajemen | Ada halaman/admin API attendance + manajemen karyawan/cabang | **Sesuai** |
| Export laporan | PDF/Excel | Belum terlihat pipeline export attendance khusus | **Gap** |

---

## 4. Scope Skripsi yang Direkomendasikan

### 4.1 In-Scope (disarankan)

1. **Absensi karyawan berbasis web**: clock in/out, pengambilan lokasi, foto bukti, dan pencatatan timestamp server.
2. **Device verification untuk attendance**: binding perangkat per karyawan dan analisis dampaknya terhadap pencegahan titip absen.
3. **Geofencing berbasis branch**: validasi radius terhadap koordinat outlet.
4. **System management terkait absensi**:
   - manajemen karyawan
   - manajemen cabang (koordinat + radius)
   - monitoring attendance harian oleh admin/super-admin
5. **Evaluasi efektivitas anti-fraud** untuk skenario: device mismatch, absen di luar radius, akun inactive, percobaan manipulasi lokasi.

### 4.2 Out-of-Scope (sebaiknya dikeluarkan)

1. Modul payment (Duitku/Midtrans), order, voucher, POS.
2. Integrasi payroll otomatis.
3. Integrasi native mobile app (tetap fokus web browser).

---

## 5. Gap Penting yang Perlu Dijelaskan di Bab 3

## 5.1 Ketidaksesuaian stack teknis

Bab 3 menyebut Express.js/JWT/bcrypt, tetapi implementasi nyata memakai Next.js API routes + cookie session.  
**Saran:** revisi Bab 3 agar mencerminkan stack aktual supaya valid secara ilmiah.

## 5.2 Device fingerprint enforcement belum “hard”

Saat device berbeda, sistem saat ini masih bisa melanjutkan absensi (dengan warning).  
**Implikasi akademik:** klaim pencegahan fraud harus dinyatakan sebagai **risk reduction**, bukan eliminasi penuh.

## 5.3 Fraud log terstruktur belum eksplisit

Belum ada model `fraud_logs` khusus sesuai rancangan proposal.  
**Saran:** tambahkan tabel/log event fraud agar evaluasi metrik lebih kuat (detection rate, false positive).

## 5.4 Layer anomaly behavior belum formal

Belum ada mesin aturan/anomaly scoring yang konsisten.  
**Saran:** minimal rule-based (contoh: >2 check-in per hari, check-in di luar jam operasional, device berubah mendadak).

---

## 6. Penyesuaian Bab 3 yang Disarankan (langsung pakai)

1. **Jenis Penelitian**: tetap R&D + Scrum (sudah cocok).
2. **Rancangan Sistem**: ganti narasi arsitektur ke Next.js fullstack (presentation + API route + database).
3. **Multi-layer security**: tulis versi implementatif:
   - Layer 1: identitas karyawan/sesi
   - Layer 2: device verification
   - Layer 3: geofencing verification
   - Layer 4: anomaly/fraud logging (jika belum ada, nyatakan sebagai pengembangan tahap skripsi)
4. **Kebutuhan fungsional**: fokus attendance + management, hapus dependensi ke modul non-absensi.
5. **Kebutuhan non-fungsional**: pertahankan target performa/usability, tetapi tambahkan target keamanan yang terukur pada attendance API.

---

## 7. Rencana Evaluasi yang Realistis untuk Skripsi

### 7.1 Skenario uji anti-fraud minimum

1. **Buddy punching/device sharing**
   - Uji dari perangkat yang bukan perangkat terikat.
   - Catat apakah ditolak / diperingatkan / tetap lolos.
2. **Outside geofence**
   - Uji lokasi di luar radius cabang.
   - Harus ditolak konsisten.
3. **GPS spoofing**
   - Uji dengan mock location.
   - Evaluasi apakah sistem masih bisa dibypass.
4. **Akun tidak aktif**
   - Harus ditolak.

### 7.2 Metrik evaluasi

- **Detection Rate** = fraud attempt terdeteksi / total fraud attempt
- **False Positive Rate** = absensi valid ditolak / total absensi valid
- **Response Time p95** proses absensi
- **SUS Score** untuk usability staff/admin

> Catatan: karena sistem saat ini memiliki *soft enforcement* pada device mismatch, metrik perlu dipisah antara “detected” dan “blocked”.

---

## 8. Rekomendasi Narasi Kontribusi Ilmiah

Agar kontribusi skripsi kuat, framing yang disarankan:

- “Implementasi dan evaluasi **multi-layer attendance security** berbasis web pada lingkungan F&B multi-branch.”
- Menunjukkan **trade-off keamanan vs usability** (misal hard-block vs warning pada mismatch device).
- Menawarkan model praktis yang bisa direplikasi pada UKM sejenis.

---

## 9. Kesimpulan Arah Scope

Scope skripsi paling tepat adalah: **Absensi Karyawan + System Management terkait attendance**, dengan fokus pada efektivitas **device fingerprinting** dan **geofencing** sebagai pencegah fraud.

Secara implementasi, fondasi sistem sudah tersedia. Yang perlu dikuatkan untuk kualitas akademik Bab 3 adalah:

1. penyelarasan arsitektur dengan stack aktual,
2. formalisasi fraud logging dan anomaly layer,
3. definisi evaluasi yang eksplisit antara deteksi dan pemblokiran fraud.

