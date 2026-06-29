# BAB 4 — ANALISIS KEBUTUHAN

## 4.1 Deskripsi Umum Sistem

Sistem yang dibangun adalah **Sistem Absensi Karyawan Berbasis Web dengan Validasi Device Fingerprinting dan Geofencing** untuk operasional multi-cabang Titik Nol Coffee. Sistem ini merupakan bagian dari platform manajemen operasional `tiknol-reserve-web` yang dikembangkan menggunakan arsitektur **Next.js Fullstack** (App Router).

Fokus utama sistem mencakup dua domain:

1. **Modul Absensi Karyawan** — Proses clock-in dan clock-out dengan tiga lapisan validasi: identitas karyawan, verifikasi perangkat (device fingerprinting), dan validasi lokasi (geofencing). Setiap absensi disertai bukti foto yang diunggah ke cloud storage.

2. **Modul System Management** — Portal pengelolaan data karyawan, cabang (termasuk konfigurasi geofence), serta monitoring kehadiran harian oleh admin dan super admin.

Sistem terdiri dari dua antarmuka utama:

- **Aplikasi Absensi Karyawan** (`/attendance`): Digunakan karyawan untuk melakukan absensi harian. Mendukung instalasi sebagai Progressive Web App (PWA) pada perangkat mobile.
- **Portal Manajemen** (`/super-admin/*`): Digunakan admin/manajer cabang dan super admin untuk mengelola data karyawan, cabang, dan memonitor absensi.

### Mekanisme Validasi Absensi

Validasi absensi menerapkan pendekatan **multi-layer**:

| Layer | Mekanisme | Enforcement |
|---|---|---|
| Layer 1 — Identitas | Verifikasi Employee ID dan status akun aktif | **Hard block** (akun inactive ditolak) |
| Layer 2 — Perangkat | Device fingerprinting via FingerprintJS; binding perangkat ke akun karyawan | **Soft enforcement** (device mismatch tetap diterima dengan peringatan) |
| Layer 3 — Lokasi | Validasi jarak GPS terhadap koordinat cabang menggunakan formula Haversine | **Hard block** (di luar radius ditolak) |
| Layer 4 — Bukti Visual | Foto selfie/outlet wajib diunggah sebagai bukti kehadiran | **Hard block** (foto wajib ada) |

> **Catatan:** Device mismatch menerapkan soft enforcement — absensi tetap dicatat tetapi sistem memberikan peringatan kepada karyawan dan mencatat event tersebut. Pendekatan ini dipilih untuk menyeimbangkan keamanan dengan kebutuhan operasional (misalnya karyawan ganti perangkat mendadak).

---

## 4.2 Identifikasi Aktor

Berdasarkan analisis implementasi aktual sistem, terdapat tiga aktor utama:

| Kode | Aktor | Deskripsi | Mekanisme Login | Scope Akses |
|---|---|---|---|---|
| A-01 | **Karyawan** | Pelaku absensi harian. Melakukan clock-in/clock-out, melihat status kehadiran. | Employee ID via halaman `/attendance` → disimpan di LocalStorage | Data pribadi saja |
| A-02 | **Admin/Manajer** | Pengelola operasional cabang. Mengelola karyawan, reset device, dan monitoring absensi di cabang yang dikelola. | PIN via halaman `/super-admin/login` → cookie `super_admin_session` (role: MANAGER) | Cabang milik + cabang tambahan (jika diberikan akses) |
| A-03 | **Super Admin** | Pengawas seluruh sistem. Mengelola cabang, konfigurasi geofence, pengaturan global, serta monitoring absensi semua cabang. | PIN via halaman `/super-admin/login` → cookie `super_admin_session` (role: ADMIN) | Seluruh sistem (semua cabang) |

### 4.2.1 Justifikasi Pembedaan Aktor

Pembedaan tiga aktor didasarkan pada kebutuhan operasional multi-cabang Titik Nol Coffee:

1. **Prinsip Least Privilege**: Manajer cabang hanya memiliki akses ke data karyawan dan absensi di cabang yang dikelola. Super admin memiliki akses global tetapi tidak perlu terlibat dalam operasional harian.

2. **Efisiensi Operasional**: Manajer cabang dapat melakukan reset device atau monitoring absensi tanpa harus menunggu eskalasi ke super admin.

3. **Isolasi Data**: Data karyawan dan absensi antar cabang terisolasi pada level API. Manajer cabang A tidak dapat melihat data cabang B kecuali diberikan akses eksplisit.

4. **Skalabilitas**: Penambahan cabang baru cukup dilakukan oleh super admin, kemudian manajer lokal ditunjuk untuk operasional harian.

---

## 4.3 Identifikasi Kebutuhan

### 4.3.1 Aturan Penamaan Kebutuhan

| Prefix | Kategori | Contoh |
|---|---|---|
| TNABS_F | Kebutuhan Fungsional | TNABS_F_01 |
| TNABS_NF | Kebutuhan Non-Fungsional | TNABS_NF_01 |

Keterangan: **TNABS** = Titik Nol Absensi.

### 4.3.2 Kebutuhan Fungsional

#### A. Kebutuhan Fungsional — Autentikasi

| Kode | Nama Kebutuhan | Deskripsi | Aktor | Implementasi Aktual |
|---|---|---|---|---|
| TNABS_F_01 | Login Karyawan | Sistem menyediakan fitur login karyawan menggunakan Employee ID untuk mengakses halaman absensi. | Karyawan | `POST /api/attendance/status` → verifikasi ID → simpan di LocalStorage |
| TNABS_F_02 | Login Admin/Manajer | Sistem menyediakan fitur login admin dan manajer menggunakan PIN untuk mengakses portal manajemen. | Admin/Manajer, Super Admin | `POST /api/auth/super-admin/login` → verifikasi PIN dari DB atau Master PIN → set cookie session |
| TNABS_F_03 | Logout | Sistem menyediakan fitur logout untuk mengakhiri sesi pengguna. | Karyawan, Admin/Manajer, Super Admin | Karyawan: hapus LocalStorage; Admin: `POST /api/auth/super-admin/logout` → hapus cookie |

#### B. Kebutuhan Fungsional — Absensi Karyawan

| Kode | Nama Kebutuhan | Deskripsi | Aktor | Implementasi Aktual |
|---|---|---|---|---|
| TNABS_F_04 | Clock-In | Sistem mencatat kehadiran masuk karyawan beserta waktu server, lokasi GPS, foto bukti, dan device fingerprint. | Karyawan | `POST /api/attendance/clock` (type: CLOCK_IN) |
| TNABS_F_05 | Clock-Out | Sistem mencatat kehadiran pulang karyawan beserta waktu server, lokasi GPS, foto bukti, dan device fingerprint. | Karyawan | `POST /api/attendance/clock` (type: CLOCK_OUT) |
| TNABS_F_06 | Validasi Device Fingerprint | Sistem mengambil dan memvalidasi device fingerprint perangkat karyawan saat absensi. Device baru di-binding otomatis; device berbeda diberi peringatan. | Karyawan (otomatis) | FingerprintJS di client → dikirim ke API → binding/warning |
| TNABS_F_07 | Validasi Geofencing | Sistem memvalidasi lokasi GPS karyawan terhadap koordinat dan radius geofence cabang menggunakan formula Haversine. Lokasi di luar radius ditolak. | Karyawan (otomatis) | Haversine calculation di `POST /api/attendance/clock` |
| TNABS_F_08 | Upload Foto Bukti | Sistem mewajibkan karyawan mengambil foto saat absensi dan mengunggahnya ke cloud storage (Supabase Storage). | Karyawan (otomatis) | Base64 → Buffer → Supabase Storage bucket `attendance-photos` |
| TNABS_F_09 | Lihat Status Absensi | Sistem menampilkan status absensi karyawan hari ini (belum absen / sudah masuk / sudah pulang) beserta waktu server. | Karyawan | `GET /api/attendance/status?employeeId=X` |

#### C. Kebutuhan Fungsional — Manajemen Karyawan

| Kode | Nama Kebutuhan | Deskripsi | Aktor | Scope |
|---|---|---|---|---|
| TNABS_F_10 | Lihat Daftar Karyawan | Sistem menampilkan daftar karyawan beserta informasi cabang, role, dan jumlah absensi. | Admin/Manajer, Super Admin | Admin: cabang milik; Super Admin: semua |
| TNABS_F_11 | Tambah Karyawan | Sistem menyediakan fitur untuk menambah data karyawan baru dengan ID sekuensial (EMP-XXX), nama, WhatsApp, PIN, role, dan cabang penempatan. | Admin/Manajer, Super Admin | Admin: cabang milik; Super Admin: semua |
| TNABS_F_12 | Edit Data Karyawan | Sistem menyediakan fitur untuk mengubah data karyawan (nama, WhatsApp, role, cabang, PIN). | Admin/Manajer, Super Admin | Admin: cabang milik (tidak bisa ubah ke ADMIN); Super Admin: semua |
| TNABS_F_13 | Aktifkan/Nonaktifkan Karyawan | Sistem menyediakan fitur toggle status aktif karyawan. Karyawan nonaktif tidak dapat melakukan absensi. | Admin/Manajer, Super Admin | Admin: cabang milik; Super Admin: semua |
| TNABS_F_14 | Reset Device Karyawan | Sistem menyediakan fitur untuk menghapus binding device karyawan agar dapat di-binding ulang dengan perangkat baru. | Admin/Manajer, Super Admin | Admin: cabang milik; Super Admin: semua |
| TNABS_F_15 | Hapus Karyawan | Sistem menyediakan fitur untuk menghapus data karyawan beserta data absensi dan akses cabang terkait (cascade delete). | Admin/Manajer, Super Admin | Admin: cabang milik (tidak bisa hapus ADMIN); Super Admin: semua |

#### D. Kebutuhan Fungsional — Manajemen Cabang (Super Admin Only)

| Kode | Nama Kebutuhan | Deskripsi | Aktor |
|---|---|---|---|
| TNABS_F_16 | Lihat Daftar Cabang | Sistem menampilkan daftar semua cabang beserta kode, nama, alamat, koordinat, dan status aktif. | Super Admin |
| TNABS_F_17 | Tambah Cabang | Sistem menyediakan fitur untuk menambah cabang baru dengan kode unik, nama, alamat, koordinat GPS, radius geofence, dan jam operasional. | Super Admin |
| TNABS_F_18 | Edit Cabang | Sistem menyediakan fitur untuk mengubah data cabang termasuk koordinat dan radius geofence. | Super Admin |
| TNABS_F_19 | Hapus Cabang | Sistem menyediakan fitur untuk menghapus cabang. Penghapusan gagal jika masih terdapat karyawan atau order terkait. | Super Admin |

#### E. Kebutuhan Fungsional — Monitoring Absensi

| Kode | Nama Kebutuhan | Deskripsi | Aktor | Scope |
|---|---|---|---|---|
| TNABS_F_20 | Monitoring Absensi Harian | Sistem menampilkan rekap absensi harian dengan filter tanggal, menampilkan nama karyawan, tipe (masuk/pulang), waktu, foto, lokasi, dan status. | Admin/Manajer, Super Admin | Admin: cabang milik; Super Admin: semua |
| TNABS_F_21 | Lihat Foto Bukti Absensi | Sistem menampilkan foto bukti absensi dalam modal/popup. | Admin/Manajer, Super Admin | Sesuai scope cabang |
| TNABS_F_22 | Lihat Lokasi Absensi | Sistem menyediakan tautan ke Google Maps untuk melihat lokasi absensi karyawan. | Admin/Manajer, Super Admin | Sesuai scope cabang |

#### F. Kebutuhan Fungsional — Pengaturan Sistem (Super Admin Only)

| Kode | Nama Kebutuhan | Deskripsi | Aktor |
|---|---|---|---|
| TNABS_F_23 | Edit Pengaturan Global | Sistem menyediakan fitur untuk mengatur parameter global sistem (nama admin). | Super Admin |

### 4.3.3 Kebutuhan Non-Fungsional

| Kode | Nama Kebutuhan | Deskripsi |
|---|---|---|
| TNABS_NF_01 | Performa | Response time proses absensi (clock-in/clock-out) p95 < 2 detik pada jam operasional. |
| TNABS_NF_02 | Keamanan | Validasi keamanan absensi minimal mencakup device fingerprint dan geofencing. Sesi admin menggunakan cookie httpOnly. |
| TNABS_NF_03 | Ketersediaan | Uptime minimal 99% pada jam operasional (08:00–22:00). |
| TNABS_NF_04 | Kompatibilitas | Sistem dapat diakses melalui browser modern (Chrome, Firefox, Safari, Edge) pada perangkat desktop dan mobile. |
| TNABS_NF_05 | Usability | Skor System Usability Scale (SUS) minimal 71 (kategori Good). |
| TNABS_NF_06 | Progressive Web App | Halaman absensi karyawan mendukung instalasi PWA untuk pengalaman native-like di perangkat mobile. |

---

## 4.4 Pemodelan Use Case Diagram

### 4.4.1 Daftar Aktor

| Aktor | Deskripsi Singkat |
|---|---|
| Karyawan | Aktor operasional yang melakukan absensi harian |
| Admin/Manajer | Aktor pengelola data karyawan dan monitoring absensi per cabang |
| Super Admin | Aktor dengan cakupan akses penuh ke seluruh sistem |

### 4.4.2 Use Case Diagram Utama

```mermaid
flowchart LR
  %% Actors
  K((Karyawan))
  AM((Admin / Manajer))
  SA((Super Admin))

  subgraph SISTEM["Sistem Absensi Karyawan Titik Nol Coffee"]

    subgraph AUTH["Autentikasi"]
      UC01(["UC-01<br/>Login Karyawan"])
      UC02(["UC-02<br/>Login Admin"])
      UC03(["UC-03<br/>Logout"])
    end

    subgraph ABSENSI["Absensi Karyawan"]
      UC04(["UC-04<br/>Clock-In"])
      UC05(["UC-05<br/>Clock-Out"])
      UC06(["UC-06<br/>Lihat Status Absensi"])
      UC04_1(["Validasi Device<br/>Fingerprint"])
      UC04_2(["Validasi<br/>Geofencing"])
      UC04_3(["Upload Foto<br/>Bukti"])
    end

    subgraph MGMT_EMP["Manajemen Karyawan"]
      UC07(["UC-07<br/>Lihat Daftar Karyawan"])
      UC08(["UC-08<br/>Tambah Karyawan"])
      UC09(["UC-09<br/>Edit Data Karyawan"])
      UC10(["UC-10<br/>Aktifkan/Nonaktifkan<br/>Karyawan"])
      UC11(["UC-11<br/>Reset Device<br/>Karyawan"])
      UC12(["UC-12<br/>Hapus Karyawan"])
    end

    subgraph MGMT_BRANCH["Manajemen Cabang"]
      UC13(["UC-13<br/>Lihat Daftar Cabang"])
      UC14(["UC-14<br/>Tambah Cabang"])
      UC15(["UC-15<br/>Edit Cabang"])
      UC16(["UC-16<br/>Hapus Cabang"])
    end

    subgraph MONITORING["Monitoring Absensi"]
      UC17(["UC-17<br/>Monitoring Absensi<br/>Harian"])
      UC18(["UC-18<br/>Lihat Foto Bukti"])
      UC19(["UC-19<br/>Lihat Lokasi<br/>Absensi"])
    end

    subgraph SETTINGS["Pengaturan"]
      UC20(["UC-20<br/>Edit Pengaturan<br/>Global"])
    end

  end

  %% Karyawan connections
  K --> UC01
  K --> UC03
  K --> UC04
  K --> UC05
  K --> UC06

  %% Include relationships
  UC04 -.->|include| UC04_1
  UC04 -.->|include| UC04_2
  UC04 -.->|include| UC04_3
  UC05 -.->|include| UC04_1
  UC05 -.->|include| UC04_2
  UC05 -.->|include| UC04_3

  %% Admin/Manajer connections
  AM --> UC02
  AM --> UC03
  AM --> UC07
  AM --> UC08
  AM --> UC09
  AM --> UC10
  AM --> UC11
  AM --> UC12
  AM --> UC17
  AM --> UC18
  AM --> UC19

  %% Super Admin connections (inherits Admin + extras)
  SA --> UC02
  SA --> UC03
  SA --> UC07
  SA --> UC08
  SA --> UC09
  SA --> UC10
  SA --> UC11
  SA --> UC12
  SA --> UC13
  SA --> UC14
  SA --> UC15
  SA --> UC16
  SA --> UC17
  SA --> UC18
  SA --> UC19
  SA --> UC20
```

### 4.4.3 Matriks Aktor vs Use Case

| Kode UC | Use Case | Karyawan | Admin/Manajer | Super Admin | Catatan |
|---|---|---|---|---|---|
| **AUTENTIKASI** |
| UC-01 | Login Karyawan | ✅ | — | — | Employee ID based |
| UC-02 | Login Admin | — | ✅ | ✅ | PIN based |
| UC-03 | Logout | ✅ | ✅ | ✅ | — |
| **ABSENSI** |
| UC-04 | Clock-In | ✅ | — | — | Include: device, geofence, foto |
| UC-05 | Clock-Out | ✅ | — | — | Include: device, geofence, foto |
| UC-06 | Lihat Status Absensi | ✅ | — | — | Personal only |
| **MANAJEMEN KARYAWAN** |
| UC-07 | Lihat Daftar Karyawan | — | ✅ (cabang) | ✅ (semua) | — |
| UC-08 | Tambah Karyawan | — | ✅ (cabang) | ✅ (semua) | — |
| UC-09 | Edit Data Karyawan | — | ✅ (cabang) | ✅ (semua) | — |
| UC-10 | Aktifkan/Nonaktifkan Karyawan | — | ✅ (cabang) | ✅ (semua) | — |
| UC-11 | Reset Device Karyawan | — | ✅ (cabang) | ✅ (semua) | — |
| UC-12 | Hapus Karyawan | — | ✅ (cabang) | ✅ (semua) | — |
| **MANAJEMEN CABANG** |
| UC-13 | Lihat Daftar Cabang | — | — | ✅ | Super Admin only |
| UC-14 | Tambah Cabang | — | — | ✅ | Super Admin only |
| UC-15 | Edit Cabang | — | — | ✅ | Super Admin only |
| UC-16 | Hapus Cabang | — | — | ✅ | Super Admin only |
| **MONITORING** |
| UC-17 | Monitoring Absensi Harian | — | ✅ (cabang) | ✅ (semua) | — |
| UC-18 | Lihat Foto Bukti | — | ✅ (cabang) | ✅ (semua) | — |
| UC-19 | Lihat Lokasi Absensi | — | ✅ (cabang) | ✅ (semua) | — |
| **PENGATURAN** |
| UC-20 | Edit Pengaturan Global | — | — | ✅ | Super Admin only |

**Keterangan**: ✅ = memiliki akses; — = tidak memiliki akses; (cabang) = hanya cabang yang dikelola; (semua) = seluruh cabang.

### 4.4.4 Traceability Kebutuhan Fungsional ke Use Case

| Kode Kebutuhan | Nama Kebutuhan | Use Case Terkait |
|---|---|---|
| TNABS_F_01 | Login Karyawan | UC-01 |
| TNABS_F_02 | Login Admin/Manajer | UC-02 |
| TNABS_F_03 | Logout | UC-03 |
| TNABS_F_04 | Clock-In | UC-04 |
| TNABS_F_05 | Clock-Out | UC-05 |
| TNABS_F_06 | Validasi Device Fingerprint | UC-04, UC-05 (include) |
| TNABS_F_07 | Validasi Geofencing | UC-04, UC-05 (include) |
| TNABS_F_08 | Upload Foto Bukti | UC-04, UC-05 (include) |
| TNABS_F_09 | Lihat Status Absensi | UC-06 |
| TNABS_F_10 | Lihat Daftar Karyawan | UC-07 |
| TNABS_F_11 | Tambah Karyawan | UC-08 |
| TNABS_F_12 | Edit Data Karyawan | UC-09 |
| TNABS_F_13 | Aktifkan/Nonaktifkan Karyawan | UC-10 |
| TNABS_F_14 | Reset Device Karyawan | UC-11 |
| TNABS_F_15 | Hapus Karyawan | UC-12 |
| TNABS_F_16 | Lihat Daftar Cabang | UC-13 |
| TNABS_F_17 | Tambah Cabang | UC-14 |
| TNABS_F_18 | Edit Cabang | UC-15 |
| TNABS_F_19 | Hapus Cabang | UC-16 |
| TNABS_F_20 | Monitoring Absensi Harian | UC-17 |
| TNABS_F_21 | Lihat Foto Bukti Absensi | UC-18 |
| TNABS_F_22 | Lihat Lokasi Absensi | UC-19 |
| TNABS_F_23 | Edit Pengaturan Global | UC-20 |

---

## 4.5 Use Case Scenario

### UC-01 — Login Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-01 |
| **Kode Kebutuhan** | TNABS_F_01 |
| **Objective** | Karyawan dapat mengakses halaman absensi dengan memverifikasi Employee ID. |
| **Aktor** | Karyawan |
| **Pre-Condition** | Karyawan memiliki Employee ID yang terdaftar dan berstatus aktif di sistem. |
| **Main Flow** | 1. Karyawan membuka halaman `/attendance`.<br/>2. Sistem menampilkan form login dengan input Employee ID.<br/>3. Karyawan memasukkan Employee ID (format: EMP-XXX).<br/>4. Karyawan menekan tombol "Login to System".<br/>5. Sistem mengirim request `GET /api/attendance/status?employeeId=X` untuk verifikasi.<br/>6. Sistem memverifikasi ID karyawan ada dan berstatus aktif.<br/>7. Sistem menyimpan Employee ID ke LocalStorage browser.<br/>8. Sistem menampilkan dashboard absensi dengan status kehadiran hari ini. |
| **Alternative Flow** | A1: Employee ID tidak ditemukan → Sistem menampilkan alert "ID Karyawan tidak ditemukan atau tidak aktif".<br/>A2: Akun karyawan berstatus inactive → Sistem mengembalikan error 403 dan menolak login. |
| **Post-Condition** | Karyawan berhasil login dan dapat melihat dashboard absensi. |

### UC-02 — Login Admin/Manajer

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-02 |
| **Kode Kebutuhan** | TNABS_F_02 |
| **Objective** | Admin/Manajer atau Super Admin dapat mengakses portal manajemen. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor memiliki PIN yang terdaftar di database (role ADMIN atau MANAGER) atau mengetahui Master PIN. |
| **Main Flow** | 1. Aktor membuka halaman `/super-admin/login`.<br/>2. Sistem menampilkan form input PIN.<br/>3. Aktor memasukkan PIN.<br/>4. Sistem mengirim request `POST /api/auth/super-admin/login`.<br/>5. Sistem mencari employee dengan PIN tersebut dan role ADMIN/MANAGER yang aktif.<br/>6. Sistem membuat session data (userId, name, role, branchId, accessibleBranchIds).<br/>7. Sistem menyimpan session ke cookie `super_admin_session` (httpOnly, maxAge: 24 jam).<br/>8. Sistem mengarahkan ke halaman `/super-admin/dashboard`. |
| **Alternative Flow** | A1: PIN tidak cocok di database → Sistem cek terhadap Master PIN (env: SUPER_ADMIN_PIN).<br/>A2: Master PIN cocok → Login sebagai Super Admin dengan session hardcoded.<br/>A3: PIN dan Master PIN tidak cocok → Sistem menampilkan "Invalid Credentials" (401). |
| **Post-Condition** | Aktor berhasil login dan masuk ke dashboard manajemen sesuai role. |

### UC-03 — Logout

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-03 |
| **Kode Kebutuhan** | TNABS_F_03 |
| **Objective** | Aktor dapat mengakhiri sesi dan keluar dari sistem. |
| **Aktor** | Karyawan, Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sedang dalam keadaan login. |
| **Main Flow** | 1. Aktor menekan tombol logout.<br/>2. *Untuk Karyawan*: Sistem menampilkan dialog konfirmasi → Sistem menghapus Employee ID dari LocalStorage.<br/>3. *Untuk Admin*: Sistem mengirim `POST /api/auth/super-admin/logout` → Sistem menghapus cookie session.<br/>4. Sistem mengarahkan aktor ke halaman login. |
| **Alternative Flow** | — |
| **Post-Condition** | Sesi berakhir; aktor harus login ulang untuk mengakses sistem. |

### UC-04 — Clock-In

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-04 |
| **Kode Kebutuhan** | TNABS_F_04, TNABS_F_06, TNABS_F_07, TNABS_F_08 |
| **Objective** | Mencatat kehadiran masuk karyawan dengan validasi multi-layer (device, lokasi, foto). |
| **Aktor** | Karyawan |
| **Pre-Condition** | Karyawan sudah login. Status absensi hari ini: "NOT_CLOCKED_IN". Izin kamera dan GPS aktif. |
| **Main Flow** | 1. Karyawan menekan tombol "MASUK" pada dashboard absensi.<br/>2. Sistem membuka kamera perangkat (komponen CameraCapture).<br/>3. Karyawan mengambil foto selfie/area kasir dan menekan tombol capture.<br/>4. **[Step 1 — Device]**: Sistem mengambil device fingerprint menggunakan FingerprintJS.<br/>5. **[Step 2 — Lokasi]**: Sistem meminta posisi GPS via `navigator.geolocation.getCurrentPosition()`.<br/>6. **[Step 3 — API]**: Sistem mengirim `POST /api/attendance/clock` dengan data: employeeId, type=CLOCK_IN, photoBase64, deviceId, latitude, longitude.<br/>7. Server memvalidasi: akun aktif → cek device fingerprint → hitung jarak Haversine → upload foto ke Supabase → simpan record attendance dengan timestamp server.<br/>8. Sistem menampilkan pesan sukses: "Selamat bekerja, [Nama]!".<br/>9. Status berubah menjadi "CLOCKED_IN". |
| **Alternative Flow** | A1: **Device mismatch** → Absensi tetap diterima. Sistem menampilkan peringatan: "Anda masuk dari device lain. Hubungi admin jika ini bukan Anda." (soft enforcement).<br/>A2: **Lokasi di luar radius** → Absensi ditolak (403). Sistem menampilkan: "Diluar jangkauan [Nama Cabang]. Jarak: Xm (Max: Ym)."<br/>A3: **GPS timeout** → Sistem menampilkan: "GPS timeout. Pastikan sinyal GPS kuat."<br/>A4: **Izin GPS ditolak** → Sistem menampilkan: "Izin lokasi (GPS) ditolak. Mohon aktifkan GPS."<br/>A5: **Upload foto gagal** → Sistem mengembalikan error 500.<br/>A6: **Cabang belum memiliki koordinat** → Geofencing di-skip (absensi tetap jalan). |
| **Post-Condition** | Data clock-in tersimpan di database. Status karyawan menjadi "CLOCKED_IN". |

### UC-05 — Clock-Out

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-05 |
| **Kode Kebutuhan** | TNABS_F_05, TNABS_F_06, TNABS_F_07, TNABS_F_08 |
| **Objective** | Mencatat kehadiran pulang karyawan dengan validasi multi-layer. |
| **Aktor** | Karyawan |
| **Pre-Condition** | Karyawan sudah login. Status absensi hari ini: "CLOCKED_IN". |
| **Main Flow** | Sama dengan UC-04, dengan perbedaan: type=CLOCK_OUT, label foto "FOTO OUTLET (PULANG)", pesan sukses: "Terima kasih, [Nama]. Hati-hati di jalan!" |
| **Alternative Flow** | Sama dengan UC-04 (A1–A6). |
| **Post-Condition** | Data clock-out tersimpan. Status karyawan menjadi "CLOCKED_OUT". Tombol absensi menjadi disabled ("SELESAI"). |

### UC-06 — Lihat Status Absensi

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-06 |
| **Kode Kebutuhan** | TNABS_F_09 |
| **Objective** | Karyawan mengetahui status kehadiran hari ini. |
| **Aktor** | Karyawan |
| **Pre-Condition** | Karyawan sudah login. |
| **Main Flow** | 1. Sistem otomatis mengirim request `GET /api/attendance/status?employeeId=X` saat halaman dimuat.<br/>2. Server mencari record absensi terakhir hari ini (berdasarkan server time).<br/>3. Sistem menampilkan status: "NOT_CLOCKED_IN" (tombol MASUK aktif), "CLOCKED_IN" (tombol PULANG aktif), atau "CLOCKED_OUT" (tombol disabled). |
| **Alternative Flow** | A1: Belum ada record hari ini → Status "NOT_CLOCKED_IN". |
| **Post-Condition** | Karyawan mengetahui status absensi hari ini. |

### UC-07 — Lihat Daftar Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-07 |
| **Kode Kebutuhan** | TNABS_F_10 |
| **Objective** | Admin/Manajer atau Super Admin dapat melihat daftar karyawan. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login ke portal manajemen. |
| **Main Flow** | 1. Aktor membuka menu "Employee & Access".<br/>2. Sistem mengirim `GET /api/admin/employees`.<br/>3. Server memvalidasi session dan mengembalikan daftar karyawan sesuai scope akses (cabang milik atau semua).<br/>4. Sistem menampilkan tabel: ID, Nama, WhatsApp, Role, Cabang, Status Aktif, Jumlah Absensi. |
| **Alternative Flow** | A1: Admin/Manajer → hanya melihat karyawan di cabang yang dikelola (role ADMIN tersembunyi).<br/>A2: Tidak ada karyawan → tampilkan pesan kosong. |
| **Post-Condition** | Daftar karyawan ditampilkan sesuai scope akses aktor. |

### UC-08 — Tambah Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-08 |
| **Kode Kebutuhan** | TNABS_F_11 |
| **Objective** | Menambah data karyawan baru ke sistem. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login. Cabang penempatan sudah tersedia. |
| **Main Flow** | 1. Aktor menekan tombol "Tambah Karyawan".<br/>2. Sistem menampilkan form: Nama, WhatsApp, PIN, Role, Cabang Penempatan.<br/>3. Aktor mengisi data dan menekan "Simpan".<br/>4. Sistem mengirim `POST /api/admin/employees`.<br/>5. Server memvalidasi: cabang ada, WhatsApp unik, role sesuai hak akses.<br/>6. Server generate ID sekuensial (EMP-001, EMP-002, dst.).<br/>7. Server menyimpan data karyawan baru.<br/>8. Sistem menampilkan karyawan baru di daftar. |
| **Alternative Flow** | A1: Admin/Manajer mencoba assign role ADMIN → Ditolak (403).<br/>A2: WhatsApp sudah terdaftar → Error duplikat.<br/>A3: Admin/Manajer mencoba assign ke cabang di luar aksesnya → Ditolak (403). |
| **Post-Condition** | Karyawan baru tersimpan dengan ID unik dan siap melakukan absensi. |

### UC-09 — Edit Data Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-09 |
| **Kode Kebutuhan** | TNABS_F_12 |
| **Objective** | Mengubah data karyawan yang sudah ada. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login. Karyawan target berada di scope akses aktor. |
| **Main Flow** | 1. Aktor memilih karyawan dari daftar dan menekan "Edit".<br/>2. Sistem menampilkan form edit (nama, WhatsApp, role, cabang, PIN).<br/>3. Aktor mengubah data dan menekan "Simpan".<br/>4. Sistem mengirim `PATCH /api/admin/employees` dengan action: UPDATE_PROFILE.<br/>5. Server memvalidasi dan menyimpan perubahan. |
| **Alternative Flow** | A1: Admin/Manajer mencoba ubah role menjadi ADMIN → Ditolak.<br/>A2: Admin/Manajer mencoba pindah karyawan ke cabang di luar akses → Ditolak. |
| **Post-Condition** | Data karyawan terupdate. |

### UC-10 — Aktifkan/Nonaktifkan Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-10 |
| **Kode Kebutuhan** | TNABS_F_13 |
| **Objective** | Mengubah status aktif karyawan (toggle). |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login. Karyawan target berada di scope akses. |
| **Main Flow** | 1. Aktor menekan tombol toggle status pada karyawan tertentu.<br/>2. Sistem mengirim `PATCH /api/admin/employees` dengan action: TOGGLE_STATUS.<br/>3. Server mengambil status saat ini dan membalikkannya (aktif ↔ nonaktif).<br/>4. Sistem memperbarui tampilan. |
| **Alternative Flow** | A1: Admin/Manajer mencoba nonaktifkan karyawan role ADMIN → Ditolak (403). |
| **Post-Condition** | Status karyawan berubah. Karyawan nonaktif tidak dapat melakukan absensi. |

### UC-11 — Reset Device Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-11 |
| **Kode Kebutuhan** | TNABS_F_14 |
| **Objective** | Menghapus binding device fingerprint karyawan agar bisa di-binding ulang. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login. Karyawan target sudah memiliki device binding. |
| **Main Flow** | 1. Aktor membuka profil karyawan dan menekan "Reset Device".<br/>2. Sistem mengirim `PATCH /api/admin/employees` dengan action: RESET_DEVICE.<br/>3. Server mengubah `deviceId` karyawan menjadi `null`.<br/>4. Sistem menampilkan konfirmasi berhasil. |
| **Alternative Flow** | A1: Device sudah kosong (null) → Tetap berhasil (idempotent). |
| **Post-Condition** | Device binding karyawan direset. Absensi berikutnya akan melakukan binding device baru secara otomatis. |

### UC-12 — Hapus Karyawan

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-12 |
| **Kode Kebutuhan** | TNABS_F_15 |
| **Objective** | Menghapus data karyawan dari sistem. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login. Karyawan target berada di scope akses. |
| **Main Flow** | 1. Aktor menekan tombol hapus pada karyawan tertentu.<br/>2. Sistem menampilkan konfirmasi penghapusan.<br/>3. Aktor mengkonfirmasi.<br/>4. Sistem mengirim `DELETE /api/admin/employees?id=X`.<br/>5. Server menghapus karyawan beserta data terkait (cascade: EmployeeAccess, Attendance). |
| **Alternative Flow** | A1: Admin/Manajer mencoba hapus karyawan role ADMIN → Ditolak (403). |
| **Post-Condition** | Data karyawan dan seluruh data absensi terkait terhapus permanen. |

### UC-13 — Lihat Daftar Cabang

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-13 |
| **Kode Kebutuhan** | TNABS_F_16 |
| **Objective** | Super Admin dapat melihat daftar semua cabang. |
| **Aktor** | Super Admin |
| **Pre-Condition** | Super Admin sudah login. |
| **Main Flow** | 1. Super Admin membuka menu "Branch Management".<br/>2. Sistem mengirim `GET /api/admin/branches`.<br/>3. Server mengembalikan semua data cabang.<br/>4. Sistem menampilkan tabel: Kode, Nama, Alamat, Koordinat, Radius, Status Aktif. |
| **Alternative Flow** | — |
| **Post-Condition** | Daftar cabang ditampilkan. |

### UC-14 — Tambah Cabang

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-14 |
| **Kode Kebutuhan** | TNABS_F_17 |
| **Objective** | Menambah cabang baru beserta konfigurasi geofence. |
| **Aktor** | Super Admin |
| **Pre-Condition** | Super Admin sudah login. |
| **Main Flow** | 1. Super Admin menekan "Tambah Cabang".<br/>2. Sistem menampilkan form: Kode Cabang, Nama, Alamat, Telepon, Latitude, Longitude, Radius Geofence (meter), Jam Operasional.<br/>3. Super Admin mengisi data dan menekan "Simpan".<br/>4. Sistem mengirim `POST /api/admin/branches`.<br/>5. Server memvalidasi: kode unik, nama wajib ada.<br/>6. Server menyimpan cabang baru. |
| **Alternative Flow** | A1: Kode cabang sudah ada → Error "Branch code already exists" (400). |
| **Post-Condition** | Cabang baru tersimpan. Karyawan yang ditempatkan di cabang ini akan tervalidasi terhadap geofence yang baru dikonfigurasi. |

### UC-15 — Edit Cabang

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-15 |
| **Kode Kebutuhan** | TNABS_F_18 |
| **Objective** | Mengubah data cabang termasuk koordinat dan radius geofence. |
| **Aktor** | Super Admin |
| **Pre-Condition** | Super Admin sudah login. Cabang sudah ada. |
| **Main Flow** | 1. Super Admin memilih cabang dan menekan "Edit".<br/>2. Sistem menampilkan form edit dengan data existing.<br/>3. Super Admin mengubah data (misalnya: radius geofence dari 100m ke 150m).<br/>4. Sistem mengirim `PUT /api/admin/branches/[id]`.<br/>5. Server menyimpan perubahan. |
| **Alternative Flow** | — |
| **Post-Condition** | Data cabang terupdate. Perubahan geofence langsung berlaku untuk absensi berikutnya. |

### UC-16 — Hapus Cabang

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-16 |
| **Kode Kebutuhan** | TNABS_F_19 |
| **Objective** | Menghapus data cabang dari sistem. |
| **Aktor** | Super Admin |
| **Pre-Condition** | Super Admin sudah login. |
| **Main Flow** | 1. Super Admin menekan tombol hapus pada cabang.<br/>2. Sistem menampilkan konfirmasi.<br/>3. Sistem mengirim `DELETE /api/admin/branches/[id]`.<br/>4. Server menghapus cabang. |
| **Alternative Flow** | A1: Masih terdapat karyawan atau order terkait → Error "Cannot delete branch with existing orders/employees" (400). |
| **Post-Condition** | Cabang terhapus dari sistem. |

### UC-17 — Monitoring Absensi Harian

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-17 |
| **Kode Kebutuhan** | TNABS_F_20 |
| **Objective** | Melihat rekap absensi karyawan berdasarkan tanggal. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor sudah login ke portal manajemen. |
| **Main Flow** | 1. Aktor membuka menu "Attendance Log".<br/>2. Sistem menampilkan date picker (default: hari ini).<br/>3. Sistem mengirim `GET /api/admin/attendance?date=YYYY-MM-DD`.<br/>4. Server memvalidasi session dan mengembalikan data absensi sesuai scope (cabang milik atau semua cabang).<br/>5. Sistem menampilkan daftar: Tipe (IN/OUT), Waktu, Nama Karyawan, Role, Status, tombol Photo, tombol Location. |
| **Alternative Flow** | A1: Tidak ada data absensi → Tampilkan "No Records Found" dengan saran memilih tanggal lain. |
| **Post-Condition** | Rekap absensi ditampilkan sesuai tanggal dan scope akses. |

### UC-18 — Lihat Foto Bukti Absensi

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-18 |
| **Kode Kebutuhan** | TNABS_F_21 |
| **Objective** | Melihat foto bukti absensi karyawan. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor berada di halaman monitoring absensi. |
| **Main Flow** | 1. Aktor menekan tombol "Photo" pada record absensi.<br/>2. Sistem menampilkan modal/popup berisi foto bukti absensi, nama karyawan, dan timestamp. |
| **Alternative Flow** | — |
| **Post-Condition** | Foto bukti ditampilkan. |

### UC-19 — Lihat Lokasi Absensi

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-19 |
| **Kode Kebutuhan** | TNABS_F_22 |
| **Objective** | Melihat lokasi GPS saat karyawan melakukan absensi. |
| **Aktor** | Admin/Manajer, Super Admin |
| **Pre-Condition** | Aktor berada di halaman monitoring absensi. |
| **Main Flow** | 1. Aktor menekan tombol "Location" pada record absensi.<br/>2. Sistem membuka Google Maps di tab baru dengan koordinat latitude dan longitude absensi. |
| **Alternative Flow** | — |
| **Post-Condition** | Lokasi absensi ditampilkan di Google Maps. |

### UC-20 — Edit Pengaturan Global

| Elemen | Deskripsi |
|---|---|
| **Kode Use Case** | UC-20 |
| **Kode Kebutuhan** | TNABS_F_23 |
| **Objective** | Super Admin dapat mengatur parameter global sistem. |
| **Aktor** | Super Admin |
| **Pre-Condition** | Super Admin sudah login. |
| **Main Flow** | 1. Super Admin membuka menu "System Settings".<br/>2. Sistem mengirim `GET /api/admin/settings` untuk mengambil data pengaturan saat ini.<br/>3. Sistem menampilkan form pengaturan (Admin Name).<br/>4. Super Admin mengubah nilai dan menekan "Simpan".<br/>5. Sistem mengirim `POST /api/admin/settings`. |
| **Alternative Flow** | — |
| **Post-Condition** | Pengaturan global terupdate. |

---

## 4.6 Model Akses Data dan Keamanan

### 4.6.1 Branch-Based Access Control

Sistem menerapkan kontrol akses berbasis cabang untuk memastikan isolasi data:

```
┌─ Database (Attendance, Employee, Branch)
│
├─ Karyawan
│  └─ Scope: Data absensi pribadi saja
│     Query: WHERE employeeId = self
│
├─ Admin/Manajer
│  └─ Scope: Data cabang yang dikelola (home branch + additional access)
│     Query: WHERE branchId IN (allowedBranchIds)
│     Restriction: Tidak bisa melihat/edit karyawan role ADMIN
│
└─ Super Admin
   └─ Scope: Seluruh data tanpa filter cabang
      Query: Tanpa WHERE branchId filter
```

### 4.6.2 Prinsip Least Privilege

| Role | Visibilitas Data | Kemampuan Edit | Dampak Sistem |
|---|---|---|---|
| Karyawan | Absensi pribadi | Clock-in/out pribadi | Minimal |
| Admin/Manajer | Data cabang milik | CRUD karyawan, reset device, monitoring absensi | Lokal (cabang saja) |
| Super Admin | Semua data | CRUD cabang, karyawan, pengaturan global | Global (semua cabang) |

### 4.6.3 Mekanisme Proteksi

| Lapisan | Implementasi |
|---|---|
| **Middleware** | Proteksi route `/super-admin/*`, `/admin/*`, `/api/admin/*` via cookie session |
| **API Layer** | Validasi session + role + branch access di setiap handler API via `getManagementSession()` |
| **Database** | Cascade delete pada relasi EmployeeAccess dan Attendance; unique constraint pada kode cabang dan WhatsApp karyawan |

---

## 4.7 Ringkasan Perbedaan Fungsional Antar Aktor

| Aspek | Karyawan | Admin/Manajer | Super Admin |
|---|---|---|---|
| **Scope** | Data pribadi | Cabang milik | Seluruh cabang |
| **Absensi** | ✅ Clock-in/out | — | — |
| **Kelola Karyawan** | — | ✅ (cabang milik) | ✅ (semua) |
| **Reset Device** | — | ✅ (cabang milik) | ✅ (semua) |
| **Monitor Absensi** | — | ✅ (cabang milik) | ✅ (semua) |
| **Kelola Cabang** | — | — | ✅ |
| **Edit Settings** | — | — | ✅ |
| **Mekanisme Login** | Employee ID | PIN | PIN |

---

## 4.8 Kesimpulan Analisis Kebutuhan

Berdasarkan analisis kebutuhan yang telah dilakukan, sistem absensi karyawan Titik Nol Coffee memiliki **23 kebutuhan fungsional** dan **6 kebutuhan non-fungsional** yang dimodelkan ke dalam **20 use case** dengan **3 aktor** utama.

Karakteristik utama sistem:

1. **Multi-layer validation**: Setiap proses absensi melewati validasi identitas, device fingerprint, geofencing, dan bukti foto — meminimalkan potensi fraud absensi.

2. **Branch-based access control**: Isolasi data per cabang memastikan keamanan dan privasi data karyawan antar cabang.

3. **Soft enforcement pada device mismatch**: Pendekatan yang menyeimbangkan keamanan dengan fleksibilitas operasional — device berbeda tetap dicatat sebagai anomali untuk audit.

4. **Server-side timestamp**: Pencatatan waktu absensi menggunakan waktu server, bukan waktu client, untuk mencegah manipulasi.

Analisis kebutuhan ini menjadi dasar untuk perancangan sistem (Bab 5) dimana setiap kebutuhan fungsional akan dipetakan ke komponen database, API endpoint, dan antarmuka pengguna.
