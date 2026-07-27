## 6.2 Implementasi Basis Data

Implementasi basis data merupakan realisasi dari rancangan basis data yang telah diuraikan pada **Bab 5**, **Sub-bab 5.4**. Sistem absensi Titik Nol Coffee menggunakan basis data relasional *PostgreSQL* yang dikelola melalui *Object-Relational Mapping* (ORM) *Prisma*. Definisi skema basis data dituliskan dalam berkas `schema.prisma`, kemudian dipetakan menjadi tabel fisik pada basis data. Untuk pengembangan, digunakan instance *PostgreSQL* lokal; untuk produksi, digunakan layanan *Supabase*. Pemetaan dilakukan melalui perintah `prisma db push` yang menyinkronkan skema langsung ke *database*. Sesuai fokus penelitian pencegahan *fraud*, implementasi basis data yang dibahas meliputi tujuh tabel inti — *Branch*, *Employee*, *EmployeeAccess*, *Attendance*, *AuditLog*, *LoginAttempt*, dan *Settings* — beserta empat tipe enumerasi pendukung.

### 6.2.1 Implementasi Tabel Branch

**Tabel 6.3** merupakan hasil implementasi basis data tabel *Branch* yang berguna untuk menyimpan data cabang Titik Nol Coffee. Tabel ini menjadi inti dari sistem *multi-branch* sekaligus menjadi acuan lapisan validasi Layer 3 (Lokasi) pada **Tabel 4.1**, karena menyimpan koordinat *geofence* (`latitude`, `longitude`) dan radius absensi (`maxRadius`) setiap cabang yang dipakai pada perhitungan *Haversine* di **Kode Program 6.4**. Struktur tabel ini merealisasikan rancangan pada **Tabel 5.6**. Hasil implementasi tabel *Branch* dapat dilihat pada **Tabel 6.3** (*Implementasi: prisma/schema.prisma:17-43*).

Tabel 6.3 Implementasi Basis Data Tabel Branch

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String (cuid) | *Primary key*, dibangkitkan otomatis |
| code | String | Kode unik cabang (contoh: MLG, BCN, TTE) — `@unique` |
| name | String | Nama cabang |
| address | String? | Alamat cabang (opsional) |
| phone | String? | Nomor telepon cabang (opsional) |
| latitude | Float | Koordinat lintang titik *geofence* (default 0) |
| longitude | Float | Koordinat bujur titik *geofence* (default 0) |
| maxRadius | Float | Radius absensi dalam meter (default 100) |
| isActive | Boolean | Status aktif cabang (default *true*) |
| openingHours | Json? | Jam operasional cabang (opsional) |
| createdAt | DateTime | Waktu pembuatan data — `@default(now())` |
| updatedAt | DateTime | Waktu pembaruan terakhir — `@updatedAt` |

### 6.2.2 Implementasi Tabel Employee

**Tabel 6.4** merupakan hasil implementasi basis data tabel *Employee* yang berguna untuk menyimpan data karyawan. Tabel ini menyimpan identitas karyawan, peran (`role`), cabang utama, sidik perangkat (`deviceId`), serta penanda hak akses global. Atribut `deviceId` menyimpan sidik perangkat hasil *FingerprintJS* yang terikat pada absensi pertama karyawan sesuai mekanisme *device binding* pada **Kode Program 6.7**, sedangkan atribut `pin` menyimpan PIN yang telah di-*hash* menggunakan *bcrypt* untuk peran Manajer dan Admin sesuai **Kode Program 6.1**. Tabel ini juga menyimpan kolom pendukung mekanisme anti-*brute force* (`failedAttempts`, `lockedUntil`) dan auto-suspend *device mismatch* (`mismatchCount`, `lastMismatchAt`, `suspendedUntil`) yang merealisasikan **Tabel 4.9** alur alternatif A1 dan **Bab 4.1** Layer 2 paragraf kedua. Struktur tabel ini merealisasikan rancangan pada **Tabel 5.7**. Hasil implementasi tabel *Employee* dapat dilihat pada **Tabel 6.4** (*Implementasi: prisma/schema.prisma:192-225*).

Tabel 6.4 Implementasi Basis Data Tabel Employee

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String | *Primary key*, ID manual sekuensial (format EMP-XXX) |
| branchId | String | *Foreign key* ke tabel *Branch* (cabang utama) |
| name | String | Nama karyawan |
| whatsapp | String | Nomor WhatsApp (unik) — `@unique` |
| pin | String? | PIN ter-*hash* (*bcrypt*), opsional untuk MANAGER/ADMIN |
| role | EmployeeRole | Peran karyawan (STAFF/MANAGER/ADMIN) |
| deviceId | String? | Sidik perangkat (*device fingerprint*) tersimpan |
| isActive | Boolean | Status aktif karyawan (default *true*) |
| isGlobalAccess | Boolean | Penanda akses ke seluruh cabang (default *false*) |
| accessibleBranches | EmployeeAccess[] | Relasi *many-to-many* ke cabang tambahan |
| failedAttempts | Int | Penghitung PIN gagal berurutan (default 0) — anti-*brute force* |
| lockedUntil | DateTime? | Akun terkunci hingga waktu ini — **Tabel 4.9** A1 |
| mismatchCount | Int | Penghitung ketidaksesuaian perangkat (default 0) |
| lastMismatchAt | DateTime? | Waktu ketidaksesuaian perangkat terakhir |
| suspendedUntil | DateTime? | Akun ditangguhkan sementara hingga waktu ini |
| lastFraudAt | DateTime? | Waktu *fraud* terakhir yang tercatat (analitik) |
| createdAt | DateTime | Waktu pembuatan data — `@default(now())` |
| updatedAt | DateTime | Waktu pembaruan terakhir — `@updatedAt` |

### 6.2.3 Implementasi Tabel EmployeeAccess

**Tabel 6.5** merupakan hasil implementasi basis data tabel *EmployeeAccess* yang berguna untuk menyimpan data hak akses karyawan terhadap cabang tambahan selain cabang utamanya. Tabel ini berfungsi sebagai tabel penghubung (*junction table*) yang merealisasikan relasi *many-to-many* antara karyawan dan cabang, sehingga mendukung skenario karyawan atau manajer yang mengelola lebih dari satu cabang. Struktur tabel ini merealisasikan rancangan pada **Tabel 5.8**. Hasil implementasi tabel *EmployeeAccess* dapat dilihat pada **Tabel 6.5** (*Implementasi: prisma/schema.prisma:227-239*).

Tabel 6.5 Implementasi Basis Data Tabel EmployeeAccess

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String (cuid) | *Primary key*, dibangkitkan otomatis |
| employeeId | String | *Foreign key* ke tabel *Employee* (`onDelete: Cascade`) |
| branchId | String | *Foreign key* ke tabel *Branch* (`onDelete: Cascade`) |
| createdAt | DateTime | Waktu pemberian akses — `@default(now())` |

Tabel ini juga memiliki *constraint unique* `@@unique([employeeId, branchId])` untuk mencegah pemberian akses cabang yang sama berulang kali pada satu karyawan, serta dua *index* `@@index([employeeId])` dan `@@index([branchId])` untuk mempercepat kueri pemantauan akses.

### 6.2.4 Implementasi Tabel Attendance

**Tabel 6.6** merupakan hasil implementasi basis data tabel *Attendance* yang berguna untuk menyimpan seluruh catatan absensi karyawan. Setiap baris merepresentasikan satu kejadian absensi masuk (*Clock-In*) atau keluar (*Clock-Out*) yang memuat *timestamp* waktu *server*, foto bukti, koordinat lokasi, akurasi GPS, *flag mock location*, sidik perangkat saat absensi, *nonce* anti-replay, serta status validasi. Atribut `timestamp` menggunakan waktu *server*, bukan waktu *client*, untuk mencegah manipulasi waktu sesuai rancangan **Bab 4.1** Layer 3. Atribut `branchId` disimpan secara *denormalized* untuk mempercepat *query* pemantauan absensi per cabang. Atribut `nonce` memiliki *constraint* `@@unique([nonce])` yang menjadi penyangga mekanisme anti-replay pada **Kode Program 6.8**. Struktur tabel ini merealisasikan rancangan pada **Tabel 5.9**. Hasil implementasi tabel *Attendance* dapat dilihat pada **Tabel 6.6** (*Implementasi: prisma/schema.prisma:241-267*).

Tabel 6.6 Implementasi Basis Data Tabel Attendance

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String (cuid) | *Primary key*, dibangkitkan otomatis |
| branchId | String | *Foreign key* ke tabel *Branch* (*denormalized*) |
| employeeId | String | *Foreign key* ke tabel *Employee* (`onDelete: Cascade`, `onUpdate: Cascade`) |
| type | AttendanceType | Jenis absensi (CLOCK_IN/CLOCK_OUT) |
| timestamp | DateTime | Waktu absensi berdasarkan waktu *server* — `@default(now())` |
| photoUrl | String? | URL foto bukti pada *Supabase Storage* sesuai Layer 4 **Tabel 4.1** |
| latitude | Float? | Koordinat lintang lokasi absensi |
| longitude | Float? | Koordinat bujur lokasi absensi |
| gpsAccuracy | Float? | Akurasi GPS dalam meter (Layer 3 — **Kode Program 6.5**) |
| isMockLocation | Boolean? | *Flag mock location* dari `position.mock` (Layer 3 — **Kode Program 6.6**) |
| deviceId | String? | Sidik perangkat saat melakukan absensi (Layer 2) |
| nonce | String? | Token anti-replay unik per *request* — `@unique` (**Kode Program 6.8**) |
| status | AttendanceStatus | Status validasi absensi (default PENDING) |
| notes | String? | Catatan koreksi dari Admin/Super Admin (opsional) |
| createdAt | DateTime | Waktu pembuatan data — `@default(now())` |

Tabel ini juga memiliki lima *index* `@@index([branchId, timestamp])`, `@@index([employeeId, timestamp])`, `@@index([status, timestamp])`, dan *unique constraint* pada `nonce`, untuk menunjang kueri pemantauan yang cepat pada *use case* 4.5.17 (Monitoring Absensi Harian) dan koreksi pada **Kode Program 6.10b**.

### 6.2.5 Implementasi Tabel AuditLog

**Tabel 6.7** merupakan hasil implementasi basis data tabel *AuditLog* yang berguna untuk menyimpan setiap *event fraud* yang terdeteksi oleh mekanisme keamanan berlapis. Setiap baris pada tabel ini menjadi basis perhitungan metrik *Detection Rate* pada **Bab 3.6**, yaitu rasio *fraud* terdeteksi terhadap total *fraud* dijalankan. Kolom `fraudType` diatur oleh enum `FraudType` yang mencakup delapan kategori yang teridentifikasi pada **Bab 2.5**. Tabel ini terhubung opsional ke *Employee* dan *Attendance* melalui relasi `SetNull` *on delete* sehingga penghapusan karyawan/absensi tidak menghapus jejak *audit*. Hasil implementasi tabel *AuditLog* dapat dilihat pada **Tabel 6.7** (*Implementasi: prisma/schema.prisma:304-325*).

Tabel 6.7 Implementasi Basis Data Tabel AuditLog

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String (cuid) | *Primary key*, dibangkitkan otomatis |
| employeeId | String? | *Foreign key* ke *Employee* (`onDelete: SetNull`) |
| branchId | String? | ID cabang tempat *event fraud* terjadi |
| attendanceId | String? | ID catatan absensi terkait (opsional) |
| fraudType | FraudType | Kategori *fraud* — lihat **Tabel 6.11** |
| timestamp | DateTime | Waktu *event fraud* — `@default(now())` |
| details | Json? | Metadata tambahan (jarak, akurasi, IP, *device id*, dll.) |
| ipAddress | String? | Alamat IP klien yang memicu *event* |
| resolved | Boolean | Penanda tindak lanjut oleh Admin/Super Admin (default *false*) |
| resolvedAt | DateTime? | Waktu *event* di-resolve |
| resolvedBy | String? | ID Employee (Admin/Super Admin) penyelesaian |
| resolutionNotes | String? | Catatan tindak lanjut dari Admin/Super Admin |
| createdAt | DateTime | Waktu pembuatan data — `@default(now())` |

Tabel ini juga memiliki empat *index* komposit `@@index([fraudType, timestamp])`, `@@index([employeeId, timestamp])`, `@@index([branchId, timestamp])`, dan `@@index([resolved, timestamp])` untuk menunjang kueri pemantauan *fraud* berbasis waktu dan kategori. Pengisian tabel ini dilakukan oleh *helper* `writeAuditLog()` pada **Kode Program 6.10a** yang dipanggil dari setiap titik deteksi anomali pada kode program 6.3–6.9.

### 6.2.6 Implementasi Tabel LoginAttempt

**Tabel 6.8** merupakan hasil implementasi basis data tabel *LoginAttempt* yang berguna untuk menyimpan setiap upaya login manajemen (Admin/Manajer/Super Admin). Tabel ini menjadi penyangga persisten mekanisme penguncian akun anti-*brute force* pada **Tabel 4.9** alur alternatif A1 dan **Kode Program 6.3**. Berbeda dengan *rate limiter in-memory* pada *middleware* yang bersifat sementara dan ter-*reset* saat *server* dimulai ulang, *LoginAttempt* bersifat persisten sehingga jumlah upaya gagal tetap konsisten lintas *restart*. Hasil implementasi tabel *LoginAttempt* dapat dilihat pada **Tabel 6.8** (*Implementasi: prisma/schema.prisma:328-338*).

Tabel 6.8 Implementasi Basis Data Tabel LoginAttempt

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String (cuid) | *Primary key*, dibangkitkan otomatis |
| employeeId | String? | *Foreign key* ke *Employee* (`onDelete: SetNull*) — diisi saat kredensial cocok tapi PIN salah |
| ipAddress | String? | Alamat IP klien yang melakukan upaya login |
| success | Boolean | Penanda keberhasilan (`true`) atau kegagalan (`false`) |
| attemptedAt | DateTime | Waktu upaya login — `@default(now())` |

Tabel ini juga memiliki dua *index* `@@index([ipAddress, attemptedAt])` dan `@@index([employeeId, attemptedAt])` untuk menunjang kueri penghitungan upaya gagal dalam *window* 15 menit pada **Kode Program 6.3**.

### 6.2.7 Implementasi Tabel Settings

**Tabel 6.9** merupakan hasil implementasi basis data tabel *Settings* yang berguna untuk menyimpan parameter konfigurasi global sistem. Tabel ini menyimpan ambang batas *geofence* default, ambang akurasi GPS, ketentuan auto-suspend *device mismatch*, parameter penguncian akun anti-*brute force*, serta mode pemeliharaan. Seluruh parameter dapat diubah oleh Super Admin melalui *use case* 4.5.20 (Edit Pengaturan Global) sesuai rancangan **Bab 5.2.20 (SD-20)**. Hasil implementasi tabel *Settings* dapat dilihat pada **Tabel 6.9** (*Implementasi: prisma/schema.prisma:341-367*).

Tabel 6.9 Implementasi Basis Data Tabel Settings

| Nama Kolom | Tipe Data | Keterangan |
|------------|-----------|------------|
| id | String (cuid) | *Primary key*, dibangkitkan otomatis |
| adminName | String | Nama Super Admin tampilan UI (default "Super Admin") |
| defaultGeofenceRadius | Float | Radius *geofence* default (meter) untuk cabang baru (default 100) |
| gpsAccuracyThreshold | Float | Ambang akurasi GPS (meter) — Layer 3 **Kode Program 6.5** (default 50) |
| rejectMockLocation | Boolean | Penanda tolak absensi jika *mock GPS* terdeteksi (default *true*) — **Kode Program 6.6** |
| maxPhotoBytes | Int | Ukuran maksimum foto bukti dalam *byte* (default 524288 / 512 KB) — Layer 4 |
| maintenanceMode | Boolean | Penanda mode pemeliharaan (default *false*) |
| maxLoginAttempts | Int | Ambang upaya login gagal sebelum penguncian (default 5) — **Tabel 4.9** A1 |
| lockoutDurationMs | Int | Durasi penguncian akun (milidetik) (default 900000 / 15 menit) |
| maxDeviceMismatches | Int | Ambang ketidaksesuaian perangkat sebelum suspend (default 3) |
| mismatchWindowMs | Int | *Window* rolling penghitung mismatch (milidetik) (default 86400000 / 24 jam) |
| mismatchSuspendMs | Int | Durasi penangguhan akun (milidetik) (default 3600000 / 1 jam) |
| nonceDisabled | Boolean | Penanda bypass anti-replay untuk testing (default *false*) — **Kode Program 6.8** |
| updatedAt | DateTime | Waktu pembaruan terakhir — `@updatedAt` |

Pemisahan parameter ke dalam *Settings* membuat sistem dapat diubah perilakunya tanpa modifikasi kode — memenuhi karakteristik *configurable system* sesuai rancangan **Bab 5.2.20 (SD-20)**. Sebagai contoh, bila pengujian lapangan menunjukkan akurasi GPS kafe dalam ruangan kurang dari 50 meter tidak konsisten, Super Admin dapat menaikkan `gpsAccuracyThreshold` menjadi 75 meter melalui UI tanpa merilis ulang aplikasi.

### 6.2.8 Implementasi Tipe Enumerasi

Selain ketujuh tabel di atas, basis data juga mengimplementasikan empat tipe data enumerasi (*enum*) yang membatasi nilai pada kolom tertentu agar konsisten. Tiga enumerasi pertama (*EmployeeRole*, *AttendanceType*, *AttendanceStatus*) merealisasikan rancangan pada **Tabel 5.10**, sedangkan enumerasi keempat (*FraudType*) merupakan enumerasi tambahan untuk pengkategorian *fraud* pada tabel *AuditLog* (**Tabel 6.7**) yang teridentifikasi pada **Bab 2.5**. Daftar lengkap tipe enumerasi dapat dilihat pada **Tabel 6.10** dan **Tabel 6.11** (*Implementasi: prisma/schema.prisma:269-301*).

Tabel 6.10 Implementasi Tipe Enumerasi Bisnis

| Tipe Enum | Nilai | Keterangan |
|-----------|-------|------------|
| EmployeeRole | STAFF, MANAGER, ADMIN | Peran karyawan dalam sistem |
| AttendanceType | CLOCK_IN, CLOCK_OUT | Jenis kejadian absensi |
| AttendanceStatus | PENDING, APPROVED, REJECTED, CORRECTED | Status validasi catatan absensi |

Tabel 6.11 Implementasi Enumerasi FraudType

| FraudType | Lapisan | Keterangan |
|-----------|---------|------------|
| BUDDY_PUNCHING | Layer 2 | Pembuktian penggunaan akun dengan perangkat pengguna lain |
| DEVICE_MISMATCH | Layer 2 | Sidik perangkat tidak sesuai yang terdaftar (mismatch pertama atau berulang) — **Kode Program 6.7** |
| REPLAY | *Anti-replay* | *Nonce* duplikat terdeteksi — **Kode Program 6.8** |
| LOW_GPS_ACCURACY | Layer 3 | Akurasi GPS di bawah ambang batas — **Kode Program 6.5** |
| MOCK_LOCATION | Layer 3 | *Mock GPS* terdeteksi melalui `position.mock` — **Kode Program 6.6** |
| GEOFENCE_VIOLATION | Layer 3 | Lokasi di luar `branch.maxRadius` — **Kode Program 6.4** |
| BRUTE_FORCE | *Auth* | Lima kali PIN salah berurutan — **Tabel 4.9** A1 dan **Kode Program 6.3** |
| ACCOUNT_LOCKED | *Auth* | Akun terkunci setelah ambang `BRUTE_FORCE` tercapai — **Kode Program 6.3** |

### 6.2.9 Relasi Antar Tabel

Relasi antar tabel pada basis data sistem absensi merealisasikan rancangan *Entity Relationship Diagram* (ERD) pada **Gambar 5.23**. Ringkasan relasi dapat dilihat pada **Tabel 6.12** (*Implementasi: prisma/schema.prisma: relasi didefinisikan melalui field `@relation` pada setiap model*).

Tabel 6.12 Ringkasan Relasi Antar Tabel

| Relasi | Dari | Ke | Kardinalitas | Aksi *Delete* |
|--------|------|----|--------------|----------------|
| Branch–Employee | Branch.id | Employee.branchId | 1 ke N (`@relation`) | RESTRICT |
| Employee–Attendance | Employee.id | Attendance.employeeId | 1 ke N | CASCADE |
| Branch–Attendance | Branch.id | Attendance.branchId | 1 ke N | RESTRICT |
| Employee–EmployeeAccess | Employee.id | EmployeeAccess.employeeId | 1 ke N | CASCADE |
| Branch–EmployeeAccess | Branch.id | EmployeeAccess.branchId | 1 ke N | CASCADE |
| Employee–AuditLog | Employee.id | AuditLog.employeeId | 1 ke N | SET NULL |
| Employee–LoginAttempt | Employee.id | LoginAttempt.employeeId | 1 ke N | SET NULL |

Kebijakan `CASCADE` pada *Employee–Attendance* memastikan penghapusan karyawan pada *use case* 4.5.12 menghapus seluruh jejak absensinya, sesuai deskripsi "cascade delete" pada **Tabel 4.5** TNABS_F_07/TNABS_F_25. Sebaliknya, kebijakan `SET NULL` pada *AuditLog* dan *LoginAttempt* menjaga jejak *fraud* tetap ada bahkan setelah karyawan dihapus, untuk keperluan audit retrospektif sesuai kebutuhan non-fungsional **TNABS_NF_02** dan **TNABS_NF_08**.