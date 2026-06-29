# Draft Bab 3 (Revisi Scope Absensi & System Management)

Dokumen ini adalah **draft Bab 3 terbaru** yang sudah disesuaikan dengan scope skripsi (absensi karyawan + system management) dan kondisi implementasi aktual di project **tiknol-reserve-web**.

---

## 3.1 Jenis Penelitian

Penelitian ini menggunakan metode **Research and Development (R&D)** dengan pendekatan **Agile Development** (Scrum). Metode ini dipilih agar proses pengembangan sistem absensi berjalan iteratif, memungkinkan validasi cepat terhadap kebutuhan keamanan (device fingerprinting dan geofencing), serta mendukung perbaikan berkelanjutan berdasarkan hasil pengujian.

---

## 3.2 Alur Penelitian

Tahapan penelitian meliputi:

1. **Studi literatur**: device fingerprinting, geofencing, fraud absensi, dan multi-layer security.
2. **Analisis kebutuhan**: wawancara/observasi operasional absensi Titik Nol Coffee.
3. **Perancangan sistem**: arsitektur, basis data, dan alur absensi.
4. **Implementasi**: pembangunan modul absensi dan manajemen pendukung.
5. **Pengujian**: fungsional, keamanan (fraud), performa, dan usability.
6. **Evaluasi**: efektivitas deteksi fraud dan usability.
7. **Penulisan laporan**.

---

## 3.3 Analisis Kebutuhan

### 3.3.1 Kebutuhan Fungsional

1. Sistem dapat mencatat **clock-in** dan **clock-out** karyawan.
2. Sistem dapat **mengambil device fingerprint** dari perangkat karyawan.
3. Sistem dapat **memvalidasi lokasi GPS** terhadap radius geofence cabang.
4. Sistem menyimpan **foto bukti absensi** ke storage terpusat.
5. Sistem menyediakan **manajemen karyawan** (aktif/nonaktif, reset device, akses cabang).
6. Sistem menyediakan **manajemen cabang** (koordinat, radius geofence, status aktif).
7. Sistem menyediakan **monitoring attendance harian** untuk admin.
8. Sistem mencatat **percobaan absensi tidak valid** (device mismatch, di luar radius, akun inactive) sebagai event audit.

### 3.3.2 Kebutuhan Non-Fungsional

1. **Performa**: response time p95 < 2 detik untuk proses absensi.
2. **Keamanan**: validasi device + geofence; sesi akses tidak bisa diubah dari client.
3. **Ketersediaan**: uptime minimal 99% pada jam operasional.
4. **Kompatibilitas**: berjalan di browser modern (Chrome/Firefox/Safari/Edge).
5. **Usability**: skor SUS minimal 71 (Good).

---

## 3.4 Rancangan Sistem

### 3.4.1 Arsitektur Sistem

Sistem menggunakan **Next.js Fullstack** (frontend + backend API routes) dengan database PostgreSQL melalui Prisma.

- **Presentation Tier**: React (Next.js App Router)
- **Application Tier**: Next.js API Routes
- **Data Tier**: PostgreSQL
- **Storage & Realtime**: Supabase (foto absensi, realtime update jika diperlukan)

### 3.4.2 Arsitektur Multi-Layer Security (Versi Implementatif)

1. **Layer 1 – Identitas/Sesi**  
   Staff login dan sesi berbasis cookie aman.

2. **Layer 2 – Device Verification**  
   Device fingerprint dicatat dan diikat ke akun karyawan.  
   Jika device berbeda, sistem memberi warning dan mencatat event.

3. **Layer 3 – Location Verification**  
   Validasi jarak (Haversine) terhadap koordinat branch + radius geofence.

4. **Layer 4 – Fraud Logging / Anomaly**  
   Pencatatan event tidak valid (device mismatch, di luar radius, akun inactive).  
   Layer ini ditulis sebagai **pengembangan formal** dalam skripsi.

### 3.4.3 Rancangan Basis Data (Scope Absensi)

Model utama yang relevan:

- **Employee**: data karyawan + `deviceId`, `role`, `isActive`, `branchId`
- **Branch**: koordinat + `maxRadius` (geofence)
- **Attendance**: data absensi (timestamp, photoUrl, lat/lon, deviceId)
- **EmployeeAccess**: akses lintas cabang (opsional)

Tambahan yang disarankan untuk skripsi:

- **FraudLog**: event audit untuk analisis deteksi fraud

### 3.4.4 Alur Proses Absensi (Implementasi Aktual)

1. Karyawan membuka halaman absensi.
2. Browser mengambil **device fingerprint**.
3. Browser meminta izin **lokasi GPS**.
4. Frontend mengirim data ke API `POST /api/attendance/clock`.
5. Server:
   - cek status akun aktif
   - bind device pertama kali / validasi device
   - hitung jarak ke cabang (Haversine)
   - upload foto ke Supabase
   - simpan record attendance
6. Server mengembalikan status berhasil/gagal + warning jika ada mismatch.

---

## 3.5 Teknologi yang Digunakan

- **Frontend/Backend**: Next.js 15, React 19
- **Database/ORM**: PostgreSQL + Prisma
- **Fingerprinting**: FingerprintJS
- **Geolocation**: Browser Geolocation API + Haversine (server)
- **Storage**: Supabase Storage
- **Testing**: Jest

---

## 3.6 Rencana Pengujian

### 3.6.1 Pengujian Fungsional

- Clock-in / clock-out normal
- Absensi dengan akun inactive
- Attendance valid di dalam radius
- Attendance gagal di luar radius
- Upload foto valid

### 3.6.2 Pengujian Keamanan (Fraud)

- Device mismatch (absen dari device lain)
- GPS spoofing (mock location di luar radius)
- Absensi ganda (replay request)

### 3.6.3 Pengujian Performa

- Load test untuk 10–50 request absensi bersamaan

### 3.6.4 Pengujian Usability

- SUS dengan karyawan dan admin

---

## 3.7 Metrik Evaluasi

- **Detection Rate**
- **False Positive Rate**
- **Response Time p95**
- **SUS Score**

Catatan: bedakan “deteksi” vs “blokir” karena device mismatch saat ini masih soft enforcement.

---

# Kesesuaian Scope Bab 3 dengan Implementasi Aktual

| Elemen Bab 3 | Implementasi Aktual | Catatan |
|---|---|---|
| Fingerprinting | `lib/fingerprint.ts` + deviceId di `Employee` | Sesuai (soft enforcement) |
| Geofencing | `POST /api/attendance/clock` validasi jarak | Sesuai |
| Attendance core | `Attendance` model + endpoint clock | Sesuai |
| System management | `admin/employees`, `admin/branches`, `admin/attendance` | Sesuai |
| Fraud logging | Belum ada tabel khusus | Perlu tambahan atau dicatat sebagai limitation |

---

# Diagram Alir Metodologi Penelitian

```mermaid
flowchart TD
    A([Mulai]) --> B[Studi Literatur]
    B --> C[Analisis Kebutuhan]
    C --> D[Design Sistem & Arsitektur]
    D --> E[Coding / Implementasi]
    E --> F[Testing & Validasi]
    F --> G[Evaluasi Hasil]
    G --> H[Penulisan Laporan]
    H --> I([Selesai])
    G -->|Revisi bila diperlukan| D
```
