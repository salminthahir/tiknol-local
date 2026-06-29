# Draft Bab 4 - Analisis Kebutuhan (Absensi & System Management)

Dokumen ini adalah **draft Bab 4** yang disusun berdasarkan scope Bab 3 terbaru, implementasi aktual sistem absensi karyawan, dan format contoh Bab 4.

---

## 4.1 Deskripsi Umum

Sistem yang dianalisis adalah **Sistem Absensi Karyawan berbasis web** untuk operasional multi-cabang. Fokus utama sistem adalah:

1. **Absensi karyawan** (clock-in/clock-out) dengan validasi **device fingerprinting** dan **geofencing**.
2. **System management** untuk admin/HRD, meliputi pengelolaan karyawan, cabang, pengaturan lokasi, serta monitoring kehadiran harian.

Sistem terdiri dari dua antarmuka utama:

- **Aplikasi Absensi Karyawan**: digunakan karyawan untuk melakukan absensi dan melihat status kehadiran.
- **Portal Manajemen**: digunakan admin/super admin untuk mengelola data karyawan, cabang, dan monitoring absensi.

Validasi absensi saat ini menerapkan **soft enforcement** untuk device mismatch (absen tetap diterima tetapi dicatat sebagai event), sementara pelanggaran geofence (di luar radius) akan ditolak.

---

## 4.2 Identifikasi Aktor

| Kode Aktor | Aktor | Deskripsi | Scope |
|---|---|---|---|
| A-01 | Karyawan | Melakukan absensi, melihat status kehadiran, dan mengunggah foto bukti absensi. | Per karyawan (hanya data pribadi) |
| A-02 | Admin/Manajer (HRD Cabang) | Mengelola karyawan, reset device, dan monitoring absensi di **cabang milik**. Fokus pada operasional harian dan HR management lokal. | Per cabang atau multi-cabang (jika diberikan akses global) |
| A-03 | Super Admin (Head Office) | Oversee seluruh sistem, mengelola cabang, setting global, dan monitoring absensi **semua cabang**. Fokus pada strategic oversight dan compliance. | Seluruh sistem (semua cabang) |

### 4.2.1 Justifikasi Pembedaan Role

**Kebutuhan Bisnis (Multi-Cabang)**:
- Titik Nol Coffee beroperasi di multiple cabang dengan manajemen lokal (manajer per cabang) dan oversight pusat (head office).
- Role differentiation memastikan **least privilege principle**: manajer lokal tidak perlu akses ke cabang lain, super admin tidak perlu terlibat dalam task operasional harian.

**Manfaat Sistem**:
1. **Operational Efficiency**: Manajer bisa reset device atau approve absensi tanpa escalate ke super admin.
2. **Data Security**: Admin/Manajer tidak bisa lihat data karyawan cabang lain (compliance).
3. **Scalability**: Sistem mudah scale ke cabang baru dengan menambah manajer lokal.
4. **Audit Trail**: Setiap aksi tercatat dengan jelas—siapa, apa, kapan.

---

## 4.3 Identifikasi Kebutuhan

### 4.3.1 Aturan Penamaan Kebutuhan

| Prefix | Kategori | Contoh |
|---|---|---|
| TNABS_F | Kebutuhan fungsional | TNABS_F_01 |
| TNABS_NF | Kebutuhan non-fungsional | TNABS_NF_01 |

Keterangan: **TNABS** = Titik Nol Absensi.

### 4.3.2 Kebutuhan Fungsional

#### Kebutuhan Fungsional Absensi Karyawan

| Kode | Deskripsi Kebutuhan | Aktor |
|---|---|---|
| TNABS_F_01 | Sistem menyediakan autentikasi login untuk karyawan dan admin. | Karyawan, Admin/Manajer, Super Admin |
| TNABS_F_02 | Sistem mencatat **clock-in** karyawan beserta waktu, lokasi, dan foto bukti. | Karyawan |
| TNABS_F_03 | Sistem mencatat **clock-out** karyawan beserta waktu, lokasi, dan foto bukti. | Karyawan |
| TNABS_F_04 | Sistem melakukan validasi **device fingerprint** saat absensi. | Karyawan (automatic) |
| TNABS_F_05 | Sistem memvalidasi **geofence** berdasarkan koordinat cabang dan radius. | Karyawan (automatic) |
| TNABS_F_06 | Sistem menyimpan foto bukti absensi ke storage terpusat. | Karyawan (automatic) |
| TNABS_F_07 | Sistem menyediakan **status absensi hari ini** untuk karyawan. | Karyawan |

#### Kebutuhan Fungsional Manajemen (Admin/Manajer)

| Kode | Deskripsi Kebutuhan | Scope | Catatan |
|---|---|---|---|
| TNABS_F_08 | Admin/Manajer dapat mengelola data karyawan (tambah, ubah, nonaktifkan). | Cabang milik | Hanya untuk karyawan di cabang yang dikelola |
| TNABS_F_10 | Admin/Manajer dapat **reset device** karyawan bila perangkat berubah. | Cabang milik | Urgent task untuk operasional harian |
| TNABS_F_11 | Admin/Manajer dapat memantau absensi harian (filter per tanggal, karyawan). | Cabang milik | Dashboard real-time untuk HRD lokal |
| TNABS_F_11A | Admin/Manajer dapat flag/approve anomali absensi. | Cabang milik | Misal: absensi di luar jam kerja |
| TNABS_F_11B | Admin/Manajer dapat export laporan absensi. | Cabang milik | Format CSV/PDF untuk payroll, HRD |

#### Kebutuhan Fungsional Manajemen (Super Admin)

| Kode | Deskripsi Kebutuhan | Scope | Catatan |
|---|---|---|---|
| TNABS_F_09 | Super Admin dapat mengelola data cabang (tambah, ubah koordinat, radius, status aktif). | Semua cabang | Konfigurasi geofence hanya Super Admin |
| TNABS_F_12 | Super Admin dapat mengelola data karyawan dan reset device **di semua cabang**. | Semua cabang | Untuk support/intervensi emergency |
| TNABS_F_13 | Super Admin dapat melihat monitoring absensi **semua cabang** (consolidated). | Semua cabang | Strategic oversight dan compliance audit |
| TNABS_F_14 | Super Admin dapat mengatur setting global sistem (geofence default, photo size limit, etc.). | Sistem global | Centralized configuration |
| TNABS_F_15 | Super Admin dapat melihat activity logs dan audit trail semua perubahan. | Semua cabang | Accountability dan forensik |

#### Kebutuhan Fungsional Data Validation

| Kode | Deskripsi Kebutuhan | Trigger |
|---|---|---|
| TNABS_F_12 | Sistem mencatat event absensi tidak valid (device mismatch, di luar radius, akun inactive). | Saat karyawan absen |

### 4.3.3 Kebutuhan Non-Fungsional

| Kode | Deskripsi Kebutuhan |
|---|---|
| TNABS_NF_01 | Respons absensi p95 < 2 detik pada jam operasional. |
| TNABS_NF_02 | Validasi keamanan minimal mencakup device fingerprint + geofence. |
| TNABS_NF_03 | Uptime minimal 99% pada jam operasional. |
| TNABS_NF_04 | Kompatibel dengan browser modern (Chrome/Firefox/Safari/Edge). |
| TNABS_NF_05 | Usability: skor SUS minimal 71 (kategori Good). |

---

## 4.4 Pemodelan Use Case Diagram

### 4.4.1 Aktor pada Use Case Diagram

- **Karyawan**: aktor operasional absensi.
- **Admin/Manajer (HRD)**: aktor pengelolaan data dan monitoring absensi.
- **Super Admin**: aktor dengan cakupan penuh (termasuk seluruh fitur admin).

### 4.4.2 Use Case Diagram Utama (Absensi & Management)

```mermaid
flowchart LR
  K((Karyawan))
  A((Admin/Manajer))
  SA((Super Admin))

  subgraph S["Sistem Absensi Karyawan & Management"]
    UC01([UC-01 Login Karyawan])
    UC02([UC-02 Clock-in])
    UC03([UC-03 Clock-out])
    UC04([UC-04 Lihat Status Absensi])
    UC05([UC-05 Login Admin])
    UC06([UC-06 Kelola Karyawan])
    UC07([UC-07 Reset Device Karyawan])
    UC08([UC-08 Kelola Cabang dan Geofence])
    UC09([UC-09 Monitoring Absensi Harian])
  end

  K --> UC01
  K --> UC02
  K --> UC03
  K --> UC04

  A --> UC05
  A --> UC06
  A --> UC07
  A --> UC08
  A --> UC09

  SA --> UC05
  SA --> UC06
  SA --> UC07
  SA --> UC08
  SA --> UC09

  SA -. hak akses penuh .-> A
```

### 4.4.3 Matriks Aktor vs Fitur/Kebutuhan Fungsional

| Kode Kebutuhan | Fitur | Karyawan | Admin/Manajer | Super Admin | Scope |
|---|---|---|---|---|---|
| **ABSENSI CORE** |
| TNABS_F_01 | Login | ✅ | ✅ | ✅ | - |
| TNABS_F_02 | Clock-in | ✅ | ❌ | ❌ | Automatic |
| TNABS_F_03 | Clock-out | ✅ | ❌ | ❌ | Automatic |
| TNABS_F_04 | Validasi device fingerprint | ✅ (auto) | ⚠️ (monitor) | ⚠️ (monitor) | Automatic validation |
| TNABS_F_05 | Validasi geofence | ✅ (auto) | ⚠️ (monitor) | ⚠️ (monitor) | Automatic validation |
| TNABS_F_06 | Upload foto bukti absensi | ✅ | ❌ | ❌ | Automatic |
| TNABS_F_07 | Lihat status absensi hari ini | ✅ | ❌ | ❌ | Personal |
| **MANAJEMEN KARYAWAN** |
| TNABS_F_08 | Kelola karyawan | ❌ | ✅ (cabang milik) | ✅ (semua cabang) | CRUD operations |
| TNABS_F_10 | Reset device karyawan | ❌ | ✅ (cabang milik) | ✅ (semua cabang) | Emergency/support |
| **MONITORING & REPORTING** |
| TNABS_F_11 | Monitoring absensi harian | ❌ | ✅ (cabang milik) | ✅ (semua cabang) | Real-time dashboard |
| TNABS_F_11A | Flag/approve anomali absensi | ❌ | ✅ (cabang milik) | ✅ (semua cabang) | Review & approval |
| TNABS_F_11B | Export laporan absensi | ❌ | ✅ (cabang milik) | ✅ (semua cabang) | Payroll, HR analytics |
| **MANAJEMEN SYSTEM (SUPER ADMIN ONLY)** |
| TNABS_F_09 | Kelola cabang & geofence | ❌ | ❌ | ✅ (semua) | Global configuration |
| TNABS_F_14 | Edit setting global sistem | ❌ | ❌ | ✅ | System config |
| TNABS_F_15 | Lihat activity logs & audit trail | ❌ | ⚠️ (cabang milik) | ✅ (semua) | Compliance & security |
| **VALIDATION EVENTS** |
| TNABS_F_12 | Pencatatan event tidak valid | Auto-recorded | Monitor & flag | Monitor & audit | Detection layer |

**Keterangan**:
- ✅ = Akses penuh, bisa lakukan aksi
- ❌ = Tidak ada akses
- ⚠️ = Read-only / monitoring (tidak bisa ubah)

---

## 4.5 Use Case Scenario

### UC-01 - Login Karyawan

| Elemen | Deskripsi |
|---|---|
| Kode | UC-01 |
| Kebutuhan Terkait | TNABS_F_01 |
| Aktor | Karyawan |
| Tujuan | Karyawan dapat mengakses aplikasi absensi. |
| Prekondisi | Akun karyawan aktif dan terdaftar. |
| Trigger | Karyawan membuka halaman login. |
| Alur Utama | 1. Karyawan memasukkan kredensial.<br>2. Sistem memverifikasi akun.<br>3. Sistem membuat sesi login. |
| Alur Alternatif | A1: Kredensial salah → sistem menolak login dan menampilkan pesan. |
| Postkondisi | Karyawan berhasil login dan masuk ke halaman absensi. |

### UC-02 - Clock-in

| Elemen | Deskripsi |
|---|---|
| Kode | UC-02 |
| Kebutuhan Terkait | TNABS_F_02, TNABS_F_04, TNABS_F_05, TNABS_F_06, TNABS_F_12 |
| Aktor | Karyawan |
| Tujuan | Mencatat kehadiran masuk dengan validasi device dan lokasi. |
| Prekondisi | Karyawan login dan izin lokasi aktif. |
| Trigger | Karyawan menekan tombol clock-in. |
| Alur Utama | 1. Sistem mengambil device fingerprint dan lokasi GPS.<br>2. Sistem memvalidasi radius cabang.<br>3. Sistem mengunggah foto bukti.<br>4. Sistem menyimpan data clock-in. |
| Alur Alternatif | A1: Device mismatch → absensi tetap diterima, sistem memberi peringatan dan mencatat event.<br>A2: Lokasi di luar radius → absensi ditolak. |
| Postkondisi | Data clock-in tersimpan dan status hadir tercatat. |

### UC-03 - Clock-out

| Elemen | Deskripsi |
|---|---|
| Kode | UC-03 |
| Kebutuhan Terkait | TNABS_F_03, TNABS_F_04, TNABS_F_05, TNABS_F_06, TNABS_F_12 |
| Aktor | Karyawan |
| Tujuan | Mencatat kehadiran pulang dengan validasi device dan lokasi. |
| Prekondisi | Karyawan sudah melakukan clock-in hari yang sama. |
| Trigger | Karyawan menekan tombol clock-out. |
| Alur Utama | 1. Sistem mengambil device fingerprint dan lokasi GPS.<br>2. Sistem memvalidasi radius cabang.<br>3. Sistem mengunggah foto bukti.<br>4. Sistem menyimpan data clock-out. |
| Alur Alternatif | A1: Device mismatch → absensi tetap diterima, sistem memberi peringatan dan mencatat event.<br>A2: Lokasi di luar radius → absensi ditolak. |
| Postkondisi | Data clock-out tersimpan dan status pulang tercatat. |

### UC-04 - Lihat Status Absensi Hari Ini

| Elemen | Deskripsi |
|---|---|
| Kode | UC-04 |
| Kebutuhan Terkait | TNABS_F_07 |
| Aktor | Karyawan |
| Tujuan | Mengetahui status kehadiran hari ini (sudah masuk/keluar). |
| Prekondisi | Karyawan login. |
| Trigger | Karyawan membuka halaman status absensi. |
| Alur Utama | 1. Sistem mengambil data absensi hari ini.<br>2. Sistem menampilkan status clock-in/clock-out. |
| Alur Alternatif | A1: Data absensi belum ada → sistem menampilkan status "belum absen". |
| Postkondisi | Karyawan mengetahui status kehadiran hari ini. |

### UC-05 - Login Admin

| Elemen | Deskripsi |
|---|---|
| Kode | UC-05 |
| Kebutuhan Terkait | TNABS_F_01 |
| Aktor | Admin/Manajer, Super Admin |
| Tujuan | Admin dapat mengakses portal manajemen. |
| Prekondisi | Akun admin aktif. |
| Trigger | Admin membuka halaman login. |
| Alur Utama | 1. Admin memasukkan kredensial.<br>2. Sistem memverifikasi akun.<br>3. Sistem membuat sesi admin. |
| Alur Alternatif | A1: Kredensial salah → sistem menolak login. |
| Postkondisi | Admin masuk ke dashboard manajemen. |

### UC-06 - Kelola Karyawan (Admin/Manajer)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-06 |
| Kebutuhan Terkait | TNABS_F_08 |
| Aktor | Admin/Manajer |
| Tujuan | Menambah, memperbarui, dan menonaktifkan data karyawan **di cabang milik**. |
| Scope | Hanya karyawan cabang yang dikelola (compliance data isolation) |
| Prekondisi | Admin/Manajer login dan memiliki akses ke cabang yang dituju. |
| Trigger | Admin/Manajer membuka menu "Kelola Karyawan". |
| Alur Utama | 1. Sistem menampilkan daftar karyawan cabang milik.<br>2. Admin memilih: Tambah/Ubah/Nonaktifkan.<br>3. Sistem memvalidasi input (whatsapp unique, pin format).<br>4. Sistem menyimpan perubahan dengan audit log. |
| Alur Alternatif | A1: Data tidak valid → sistem tolak dan tampilkan pesan error.<br>A2: Whatsapp sudah ada di cabang lain → warning, tapi izinkan (multi-cabang access). |
| Postkondisi | Data karyawan terbarui dan tercatat di audit log siapa yang ubah kapan. |

### UC-07 - Reset Device Karyawan (Admin/Manajer)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-07 |
| Kebutuhan Terkait | TNABS_F_10 |
| Aktor | Admin/Manajer |
| Tujuan | Menghapus binding device lama agar karyawan bisa absensi dari perangkat baru. |
| Scope | Hanya karyawan cabang milik |
| Prekondisi | Admin/Manajer login, karyawan ada di cabang milik, karyawan sudah terikat device. |
| Trigger | Admin/Manajer membuka profil karyawan dan klik tombol "Reset Device". |
| Alur Utama | 1. Sistem menampilkan device info lama (fingerprint).<br>2. Admin konfirmasi reset.<br>3. Sistem clear deviceId di database.<br>4. Sistem log activity: "Admin X reset device karyawan Y". |
| Alur Alternatif | A1: Karyawan tidak ditemukan → error.<br>A2: Device sudah kosong → pesan "Device sudah direset". |
| Postkondisi | Device karyawan siap dibinding ulang di absensi berikutnya, audit log tercatat. |

### UC-08 - Monitoring Absensi Harian (Admin/Manajer)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-08 |
| Kebutuhan Terkait | TNABS_F_11, TNABS_F_11A, TNABS_F_11B |
| Aktor | Admin/Manajer |
| Tujuan | Melihat, menganalisis, dan melapor absensi harian **cabang milik**. |
| Scope | Real-time monitoring per cabang, flag anomali, export laporan |
| Prekondisi | Admin/Manajer login. |
| Trigger | Admin/Manajer membuka menu "Monitoring Absensi". |
| Alur Utama | 1. Sistem menampilkan daftar absensi hari ini (default) atau filter by date.<br>2. Admin melihat: nama, jam masuk, jam keluar, photo, lokasi, device status.<br>3. Admin bisa flag anomali (misal: absensi jam 02:00 malam) → mark PENDING.<br>4. Sistem auto-flag jika anomali terdeteksi (di luar jam kerja, device mismatch).<br>5. Admin approve/reject anomali.<br>6. Admin export ke CSV/PDF untuk payroll. |
| Alur Alternatif | A1: Tidak ada data → tampilkan "Belum ada absensi hari ini".<br>A2: Photo gagal upload → tampilkan alert, tapi tetap catat absensi. |
| Postkondisi | Admin memiliki visibility penuh atas absensi cabang, bisa ambil action (flag, approve), dan export report untuk HRD/payroll. |

### UC-09 - Kelola Cabang & Geofence (Super Admin Only)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-09 |
| Kebutuhan Terkait | TNABS_F_09 |
| Aktor | Super Admin |
| Tujuan | Menambah cabang baru atau mengupdate geofence (koordinat, radius) existing cabang. |
| Scope | Seluruh sistem (global configuration) |
| Prekondisi | Super Admin login. |
| Trigger | Super Admin membuka menu "Cabang" atau input dari fisik (surveyor). |
| Alur Utama | 1. Sistem tampilkan daftar semua cabang.<br>2. Super Admin klik "Tambah Cabang" atau pilih existing untuk edit.<br>3. Input: kode cabang (JKT-01), nama, alamat, koordinat GPS, radius geofence (meter), jam operasional.<br>4. Sistem validasi: koordinat format, radius > 0, kode unique.<br>5. Sistem simpan dan log: "Super Admin X tambah/ubah cabang Y". |
| Alur Alternatif | A1: Koordinat tidak valid → reject dan tampilkan error.<br>A2: Radius terlalu besar (misal >5km) → warning, minta konfirmasi. |
| Postkondisi | Cabang siap untuk absensi—semua karyawan cabang akan validasi terhadap geofence baru. |

### UC-10 - Monitoring Absensi Global (Super Admin Only)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-10 |
| Kebutuhan Terkait | TNABS_F_13 |
| Aktor | Super Admin |
| Tujuan | Melihat dan menganalisis absensi **semua cabang** untuk compliance dan strategic insights. |
| Scope | Consolidated view, pattern analysis across cabang |
| Prekondisi | Super Admin login. |
| Trigger | Super Admin membuka menu "Monitoring Global" atau dashboard. |
| Alur Utama | 1. Sistem tampilkan summary: total absensi hari ini per cabang, anomali count, device mismatch rate.<br>2. Super Admin bisa drill-down ke cabang spesifik untuk detail.<br>3. Super Admin lihat anomali trend (misal: "Cabang A has 15% device mismatch this week").<br>4. Super Admin bisa escalate ke manajer cabang: "Alert: high anomali di Cabang A, investigate".<br>5. Export consolidated report untuk leadership. |
| Alur Alternatif | A1: Data tidak ada → tampilkan "Belum ada data absensi". |
| Postkondisi | Super Admin memiliki strategic visibility atas operation semua cabang, bisa identify pattern dan escalate issue. |

### UC-11 - Edit Setting Global (Super Admin Only)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-11 |
| Kebutuhan Terkait | TNABS_F_14 |
| Aktor | Super Admin |
| Tujuan | Mengatur parameter global sistem (photo compression, geofence default, session timeout, etc.). |
| Scope | System-wide configuration |
| Prekondisi | Super Admin login. |
| Trigger | Super Admin membuka menu "System Settings" atau configuration panel. |
| Alur Utama | 1. Sistem tampilkan form setting: photo max size, geofence default radius, session timeout, device fingerprint algorithm, etc.<br>2. Super Admin ubah nilai dan save.<br>3. Sistem apply perubahan ke semua cabang secara realtime atau pada absensi berikutnya (depending on config). |
| Alur Alternatif | A1: Invalid value → reject dan tampilkan validation error. |
| Postkondisi | Setting global terupdate, semua cabang akan menggunakan setting baru untuk absensi berikutnya. |

### UC-12 - Lihat Audit Log & Activity Trail (Super Admin Only)

| Elemen | Deskripsi |
|---|---|
| Kode | UC-12 |
| Kebutuhan Terkait | TNABS_F_15 |
| Aktor | Super Admin |
| Tujuan | Melihat complete audit trail—siapa ubah apa kapan di semua cabang (compliance & security forensic). |
| Scope | All activities across system |
| Prekondisi | Super Admin login. |
| Trigger | Super Admin membuka menu "Audit Logs" atau "Activity Trail". |
| Alur Utama | 1. Sistem tampilkan log: Timestamp, Actor (admin/super admin), Action (Create, Update, Delete, Reset), Resource (karyawan/cabang/setting), Old Value, New Value, Branch.<br>2. Super Admin bisa filter: by date range, by actor, by action, by branch.<br>3. Export log untuk compliance report. |
| Alur Alternatif | A1: No log found → tampilkan "No activity in selected period". |
| Postkondisi | Super Admin memiliki complete visibility atas system changes untuk audit, compliance, dan security investigation. |

---

## 4.6 Skenario Real-World Use Case

---

## 4.6 Skenario Real-World Use Case

### Skenario A: Karyawan Ganti Perangkat (Admin/Manajer Action)

**Latar Belakang**: Ani (karyawan Cabang A) membeli phone baru dan ingin absensi. Device lama tidak bisa digunakan lagi.

**Alur**:
1. Ani datang pagi ke Cabang A, coba absensi di phone baru
2. Sistem detect: device tidak sesuai dengan binding lama → **soft warning**: "Device terdeteksi berbeda. Hubungi manajer."
3. Ani lapor ke Budi (Admin/Manajer Cabang A)
4. Budi login portal → Kelola Karyawan → cari Ani → klik "Reset Device"
5. Sistem clear device binding Ani
6. Ani coba absensi lagi di phone baru → **device baru di-bind**, absensi **sukses**
7. Audit log tercatat: "Budi reset device Ani pada 08:45"

**Manfaat Pembedaan Role**:
- Budi tidak perlu escalate ke Super Admin (faster resolution, happy employee)
- Sistem tetap aman (device change tercatat)
- Super Admin bisa melihat activity log jika ada suspicious pattern (e.g., reset device 10x per hari)

---

### Skenario B: Konfigurasi Geofence Cabang Baru (Super Admin Action)

**Latar Belakang**: Titik Nol buka cabang baru di Bandung dengan koordinat: -6.9147, 107.6066, radius 150m.

**Alur**:
1. Super Admin (David) terima info cabang baru dari head office
2. David login portal → Kelola Cabang → "Tambah Cabang Baru"
3. Input: 
   - Kode: BDG-01
   - Nama: Titik Nol Bandung
   - Koordinat: -6.9147, 107.6066
   - Radius: 150
4. David save
5. Sistem broadcast ke semua karyawan di BDG-01: geofence baru aktif
6. Karyawan BDG-01 absensi → validasi lokasi terhadap geofence baru
7. Audit log tercatat: "David tambah cabang BDG-01 pada 14:30"

**Manfaat Pembedaan Role**:
- Hanya Super Admin bisa ubah geofence (prevent accidental misconfiguration)
- Admin/Manajer lokal tidak perlu worry tentang setting global
- Perubahan geofence applies ke semua karyawan cabang instantly

---

### Skenario C: Anomali Absensi Multi-Cabang (Escalation Flow)

**Latar Belakang**: Sistem detect anomali: 8 karyawan absen di jam 02:00 pagi (di luar jam kerja).

**Alur**:

**Tingkat 1 - Admin/Manajer (Cabang A, 3 karyawan anomali)**:
1. Manajer Cabang A (Budi) login, buka Monitoring Absensi
2. Sistem otomatis flag absensi anomali: "Absensi di luar jam kerja"
3. Budi lihat 3 karyawan Cabang A dengan anomali
4. Budi hubungi ketiga karyawan → ternyata genuine (shift malam)
5. Budi "Approve" anomali → mark as CORRECTED
6. Sistem log: "Budi approve anomali 3x pada 08:00"

**Tingkat 2 - Super Admin (Head Office, all cabang)**:
1. David (Super Admin) login, buka Monitoring Global
2. Dashboard menunjukkan: "8 anomali PENDING across 2 cabang (A & B)"
3. David lihat summary:
   - Cabang A: 3 anomali (1 sudah approved oleh Budi)
   - Cabang B: 5 anomali (still PENDING)
4. David escalate ke Manajer Cabang B: "Alert: 5 anomali di Cabang B, please investigate"
5. David create activity log note: "Escalate anomali Cabang B to Manager B"

**Manfaat Pembedaan Role**:
- **Admin/Manajer**: Fokus pada detail dan quick resolution untuk cabang milik
- **Super Admin**: Pattern identification dan escalation decisions
- **Efficiency**: Anomali ditangani di level terdekat (local first, escalate if needed)
- **Auditability**: Setiap action tercatat (approval, escalation, reason)

---

## 4.7 Data Access Model & Security

### 4.7.1 Branch Access Control

```
┌─ Database (Attendance, Employee, Branch)
│
├─ Karyawan
│  ├─ Query: SELECT * FROM attendance WHERE employeeId = self
│  └─ Scope: Personal data only
│
├─ Admin/Manajer (Cabang A)
│  ├─ Query: SELECT * FROM attendance WHERE branch_id = A
│  ├─ Scope: Data Cabang A only
│  └─ Exception: If isGlobalAccess=true, dapat akses multiple cabang
│
└─ Super Admin
   ├─ Query: SELECT * FROM attendance (no WHERE filter)
   └─ Scope: All data across all branches
```

### 4.7.2 Principle: Least Privilege

| Role | Data Visibility | Edit Capability | System Impact |
|---|---|---|---|
| Karyawan | Personal attendance only | Personal (clock-in/out) | Minimal (no other entities affected) |
| Admin/Manajer | Branch data (employees, attendance, branch info) | CRUD karyawan, flag/approve attendance, reset device | Local (affects branch only) |
| Super Admin | All data (global) | CRUD anything (cabang, settings, system config) | Global (affects all branches) |

---

## 4.8 Ringkasan Perbedaan Fungsional

### Comparison Matrix: Admin/Manajer vs Super Admin

| Aspek | Admin/Manajer | Super Admin | Implikasi |
|---|---|---|---|
| **Scope** | Cabang milik (atau multi-cabang jika global access) | Semua cabang | Data isolation vs global control |
| **Kelola Karyawan** | ✅ (cabang milik) | ✅ (semua) | Local HR management vs central oversight |
| **Reset Device** | ✅ (cabang milik) | ✅ (semua) | Fast local resolution vs emergency support |
| **Monitor Absensi** | ✅ (cabang milik) | ✅ (semua) + pattern analysis | Operational vs strategic |
| **Edit Cabang** | ❌ | ✅ | Prevent misconfiguration |
| **Edit Settings Global** | ❌ | ✅ | Centralized system config |
| **Audit Logs** | ⚠️ (cabang milik) | ✅ (semua) | Local accountability vs compliance |
| **Use Case** | HRD lokal, payroll, daily management | Head office, strategic decision, compliance | Operational vs strategic |

---

## 4.9 Kesimpulan Analisis Kebutuhan

Sistem Absensi Karyawan dan System Management dirancang dengan **role differentiation yang jelas** untuk memenuhi kebutuhan operasional multi-cabang:

1. **Karyawan**: Melakukan absensi dengan multi-layer validation (device, geofence, photo)
2. **Admin/Manajer**: Manajemen lokal karyawan dan monitoring operasional per cabang
3. **Super Admin**: Oversight strategis seluruh sistem dan konfigurasi global

Pembedaan role ini menghasilkan:
- ✅ **Operational Efficiency**: Manajer lokal bisa action cepat tanpa escalate
- ✅ **Data Security**: Data isolation per cabang (least privilege)
- ✅ **Scalability**: Support multi-cabang dengan clear governance
- ✅ **Auditability**: Complete audit trail untuk compliance

Analisis kebutuhan ini menjadi fondasi untuk **Bab 5 (Desain Sistem)** dan **Bab 6 (Implementasi)** dimana setiap kebutuhan akan dirancang dan diimplementasikan dalam component, database schema, dan API routes.
