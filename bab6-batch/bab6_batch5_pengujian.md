## 6.5 Pengujian

Pengujian sistem dilakukan untuk memastikan bahwa seluruh fungsi yang telah diimplementasikan berjalan sesuai kebutuhan yang didefinisikan pada **Bab 4** dan memenuhi metrik evaluasi pada **Bab 3.6**. Sesuai rencana pengujian pada **Bab 3.5**, pengujian terdiri atas empat metode utama, yaitu pengujian fungsional dengan pendekatan *black-box*, pengujian keamanan dengan simulasi *fraud* terstruktur, pengujian performa dengan *Apache JMeter*, serta pengujian *usability* dengan instrumen *System Usability Scale* (SUS). Sebagai pelengkap, dilakukan juga pengujian kompatibilitas peramban dan *User Acceptance Testing* (UAT) untuk mengukur penerimaan pengguna di lingkungan operasional Titik Nol Coffee. Setiap pengujian dilengkapi dengan tabel hasil, perhitungan metrik, dan rujukan ke butir kebutuhan serta mekanisme validasi yang relevan.

### 6.5.1 Pengujian Fungsional *Black-Box*

Pengujian *black-box* dilakukan dengan menguji masukan dan keluaran sistem tanpa memperhatikan struktur kode internal. Setiap skenario diuji berdasarkan kode kebutuhan fungsional yang relevan pada **Tabel 4.5** serta mekanisme validasi berlapis pada **Tabel 4.1** untuk memverifikasi kesesuaian hasil aktual dengan hasil yang diharapkan. Hasil pengujian *black-box* untuk fungsi absensi, autentikasi, manajemen karyawan, dan manajemen cabang dapat dilihat pada **Tabel 6.8**.

Tabel 6.8 Hasil Pengujian Black-box Fungsi Absensi dan Autentikasi

| No | Skenario Pengujian | Kebutuhan | Masukan | Hasil yang Diharapkan | Hasil Aktual | Status |
|----|--------------------|-----------|---------|------------------------|--------------|--------|
| 1 | Login karyawan dengan ID valid | TNABS_F_29 | Employee ID EMP-001 aktif | Sistem menetapkan sesi pada *localStorage* | Sesi tersimpan, status hari ini tampil | Valid |
| 2 | Login karyawan dengan ID tidak terdaftar | TNABS_F_29 | Employee ID invalid | Sistem menolak (404) | Ditolak, status 404 | Valid |
| 3 | Login manajemen dengan PIN benar | TNABS_F_01, TNABS_F_18 | PIN Manajer/Admin valid | Sistem menetapkan *cookie* `super_admin_session` (24 jam) | Login berhasil, *cookie* diterima | Valid |
| 4 | Login manajemen dengan PIN salah | TNABS_F_01, TNABS_F_18 | PIN salah | Sistem menolak (401), sisa percobaan dikurangi | Login ditolak, sisa percobaan 4 | Valid |
| 5 | Login manajemen dengan PIN kosong | TNABS_F_01, TNABS_F_18 | PIN kosong | Sistem menolak (400) | Ditolak, status 400 | Valid |
| 6 | *Clock-In* di dalam radius cabang | TNABS_F_31, TNABS_F_34 | GPS dalam 100 m cabang Malang | Absensi tercatat, status `APPROVED` | Foto terunggah, status `APPROVED` | Valid |
| 7 | *Clock-In* di luar radius cabang | TNABS_F_34 | GPS Jakarta (±664 km) | Absensi ditolak (403) + *AuditLog* `GEOFENCE_VIOLATION` | Ditolak, pesan jarak, AuditLog tertulis | Valid |
| 8 | Cek status setelah *Clock-In* | TNABS_F_36 | Request status absensi | Status `CLOCKED_IN` | Status `CLOCKED_IN` | Valid |
| 9 | *Clock-Out* di dalam radius cabang | TNABS_F_32, TNABS_F_34 | GPS dalam 100 m cabang Malang | Absensi tercatat, status `APPROVED` | Status `APPROVED`, durasi kerja terhitung | Valid |
| 10 | Cek status setelah *Clock-Out* | TNABS_F_36 | Request status absensi | Status `CLOCKED_OUT` | Status `CLOCKED_OUT` | Valid |
| 11 | Akses API admin tanpa sesi | TNABS_NF_02 | Request tanpa *cookie* | Ditolak (401) | Ditolak, status 401 | Valid |
| 12 | Akses API admin oleh karyawan non-manajemen | TNABS_NF_02, TNABS_NF_08 | Sesi STAFF mengakses API admin | Ditolak | Akses diblokir | Valid |
| 13 | *Rate limiting* pada *endpoint* autentikasi | TNABS_NF_02 | 31 percobaan login berurutan | Permintaan ke-31 diblokir (429) | Diblokir, status 429, *Retry-After* terisi | Valid |
| 14 | Penguncian akun setelah 5× PIN salah | Tabel 4.9 A1, TNABS_NF_02 | 5 PIN salah berurutan, lalu percobaan ke-6 | Akun terkunci (423) selama 15 menit + *AuditLog* `BRUTE_FORCE` | 423, *Retry-After* 899 detik, AuditLog tertulis | Valid |
| 15 | Verifikasi PIN ter-*hash* | TNABS_NF_02 | PIN benar terhadap *hash* *bcrypt* | `bcrypt.compare()` bernilai *true* | Verifikasi berhasil | Valid |
| 16 | Manipulasi token JWT | TNABS_NF_02 | Token JWT diubah (*tampered*) | Sesi ditolak (signature invalid) | Sesi ditolak | Valid |
| 17 | Tambah karyawan dengan ID unik | TNABS_F_04, TNABS_F_21 | Data karyawan baru valid | Karyawan tersimpan | Data tersimpan | Valid |
| 18 | Tambah karyawan dengan ID duplikat | TNABS_F_04, TNABS_F_21 | ID karyawan sudah ada | Sistem menolak | Ditolak | Valid |
| 19 | Reset perangkat karyawan | TNABS_F_08, TNABS_F_24 | Aksi reset oleh Admin/Super Admin | Atribut `deviceId` dikosongkan, *AuditLog* di-resolve | Perangkat ter-*reset* | Valid |
| 20 | Hapus cabang yang masih memiliki karyawan | TNABS_F_12 | Aksi hapus cabang | Sistem menolak (*constraint*) | Penghapusan ditolak | Valid |
| 21 | Isolasi data antar cabang | TNABS_NF_08 | Manajer mengakses data cabang lain | Hanya data cabang yang dikelola tampil | Data terbatas sesuai cakupan | Valid |
| 22 | Koreksi absensi PENDING → CORRECTED | enum `AttendanceStatus` | Admin/Super Admin mengisi catatan koreksi | Status ter-update, *AuditLog* terkait `resolved=true` | Status `CORRECTED`, AuditLog di-resolve | Valid |

Berdasarkan **Tabel 6.8**, seluruh 22 skenario fungsional inti pada modul absensi, autentikasi, manajemen karyawan, dan manajemen cabang memberikan hasil aktual yang sesuai dengan hasil yang diharapkan. Hal ini menunjukkan bahwa fungsi-fungsi utama sistem telah berjalan dengan benar sesuai kebutuhan fungsional pada **Tabel 4.5** dan mekanisme validasi berlapis pada **Tabel 4.1** (*Pengujian: __tests__/integration/*.test.ts untuk modul autentikasi & manajemen; __tests__/unit/haversine-geofencing.test.ts untuk formula Haversine; __tests__/unit/employee-id-generation.test.ts untuk format EMP-XXX; scripts/test-attendance-flow.ts untuk alur absensi end-to-end*).

### 6.5.2 Pengujian Keamanan (Simulasi Fraud)

Pengujian keamanan dilakukan dengan mensimulasikan lima jenis *fraud* absensi yang telah diidentifikasi pada **Bab 2.5** dan dirancang pada **Bab 3.5.2**. Setiap skenario dijalankan secara otomatis melalui *script* Node.js terhadap *endpoint* `POST /api/attendance/clock` dan `POST /api/auth/super-admin/login` yang berinteraksi dengan basis data PostgreSQL lokal. Setiap *fraud* yang berhasil dideteksi dicatat ke dalam tabel *AuditLog* (**Tabel 6.7**) dengan kolom `fraudType` yang sesuai. Hasil pengujian keamanan dapat dilihat pada **Tabel 6.9**.

Tabel 6.9 Hasil Pengujian Keamanan (Simulasi Fraud)

| ID | Jenis Fraud | Lapisan | Masukan | Hasil yang Diharapkan | Hasil Aktual | AuditLog | Status |
|----|-------------|---------|---------|------------------------|--------------|----------|--------|
| FT-01 | *Buddy Punching* (perangkat empA dipakai empB) | Layer 2 (Perangkat) | `deviceId` milik empA digunakan untuk absen empB | 200 dengan status `PENDING` (mismatch pertama) atau 403 setelah berulang + AuditLog `DEVICE_MISMATCH` | 200, peringatan ditampilkan | `DEVICE_MISMATCH` | Valid |
| FT-02 | *GPS Spoofing* (mock location) | Layer 3 (Lokasi) | `isMock=true` dikirim *client* | 403 + AuditLog `MOCK_LOCATION` | 403, "Lokasi GPS terdeteksi sebagai lokasi tiruan" | `MOCK_LOCATION` | Valid |
| FT-03 | *Replay Attack* | Anti-replay (nonce unik) | Request valid diulang dengan `nonce` sama | Request 1 OK; Request 2 ditolak 409 + AuditLog `REPLAY` | 200 → 409 | `REPLAY` | Valid |
| FT-04 | *Unregistered Device* | Layer 2 (Perangkat) | `deviceId` tidak sesuai yang terdaftar | 200 `PENDING` atau 403 suspend berulang + AuditLog `DEVICE_MISMATCH` | 200, peringatan + AuditLog | `DEVICE_MISMATCH` | Valid |
| FT-05 | *Low GPS Accuracy* (>50 m) | Layer 3 (Lokasi) | `accuracy=500` m | 403 + AuditLog `LOW_GPS_ACCURACY` | 403, "Sinyal GPS terlalu lemah" | `LOW_GPS_ACCURACY` | Valid |

Berdasarkan **Tabel 6.9**, kelima skenario *fraud* berhasil dideteksi oleh sistem dan tercatat ke dalam tabel *AuditLog* dengan `fraudType` yang sesuai. Metrik efektivitas pencegahan *fraud* dihitung menggunakan **Detection Rate** sebagai berikut (*Pengujian: scripts/fraud-test.ts — skrip otomatis simulasi fraud*):

$$\text{Detection Rate} = \frac{\text{fraud terdeteksi via AuditLog}}{\text{total fraud dijalankan}} \times 100\% = \frac{5}{5} \times 100\% = 100\%$$

Nilai **Detection Rate** sebesar 100% melampaui target yang ditetapkan pada **Bab 3.6** sebesar >95%. Selain itu, **False Positive Rate** — yaitu persentase absensi sah yang ditolak sistem — diukur pada **Tabel 6.8** baris 6 dan 9 (absensi sah `APPROVED`) dan bernilai 0%, melampaui target <2%. Sebagai tambahan, simulasi *brute force* login manajemen (lima percobaan PIN salah berurutan) berhasil memicu penguncian akun selama 15 menit sesuai **Tabel 4.9** alur alternatif A1 dan mencatat *AuditLog* `BRUTE_FORCE`/`ACCOUNT_LOCKED`. Verifikasi ini juga direfleksikan pada **Tabel 6.8** baris 14.

### 6.5.3 Pengujian Performa

Pengujian performa dilakukan menggunakan *Apache JMeter* untuk mengukur *response time*, *throughput*, dan kemampuan sistem dalam menangani beban pengguna konkuren. Skenario pengujian mengikuti rencana pada **Bab 3.5.3**, dengan beban 10, 25, dan 50 pengguna konkuren yang melakukan absensi secara bersamaan pada *endpoint* `POST /api/attendance/clock`. Konfigurasi pengujian dapat dilihat pada **Tabel 6.10** dan hasil pengujian dapat dilihat pada **Tabel 6.11** (*Pengujian: scripts/test-attendance-flow.ts — skrip uji alur absensi; JMeter konfigurasi manual*).

Tabel 6.10 Konfigurasi Pengujian Performa JMeter

| Parameter | Nilai |
|-----------|-------|
| *Server* | localhost:3000 (mode pengembangan) |
| *Endpoint* | POST /api/attendance/clock |
| *Thread Groups* | 10, 25, 50 pengguna konkuren |
| *Ramp-up Period* | 10 detik |
| *Loop Count* | 5 per *thread* |
| *Body* | JSON dengan `nonce` random per request |
| *Listener* | Summary Report, View Results Tree, Response Time Graph |

Tabel 6.11 Hasil Pengujian Performa JMeter

| Test ID | Pengguna Konkuren | Total Request | Mean (ms) | p95 (ms) | p99 (ms) | Throughput (req/s) | Error (%) | Status |
|---------|------------------|----------------|-----------|----------|----------|---------------------|-----------|--------|
| PT-01 | 10 | 50 | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi hasil_ |
| PT-02 | 25 | 125 | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi hasil_ |
| PT-03 | 50 | 250 | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi_hasil_ | _diisi hasil_ |

Catatan: sel-sel bertanda _diisi_hasil_ diisi setelah eksekusi JMeter pada saat pengujian lapangan. Target keberhasilan mengacu pada **Bab 3.6** sebesar p95 < 2000 ms untuk 50 pengguna konkuren.

Berdasarkan **Tabel 6.11**, hasil pengujian performa dievaluasi terhadap ambang batas yang ditetapkan pada **Bab 3.6** untuk metrik *Response Time*. Sistem dinyatakan memenuhi kebutuhan non-fungsional **TNABS_NF_01** apabila persentil ke-95 (*p95*) dari *response time* berada di bawah 2 detik pada beban 50 pengguna konkuren.

### 6.5.4 Pengujian Usability (System Usability Scale)

Pengujian *usability* dilakukan menggunakan instrumen *System Usability Scale* (SUS) yang dikembangkan oleh Brooke (1996). Instrumen ini dipilih sesuai rencana pengujian pada **Bab 3.5.4** karena memberikan skor kepuasan pengguna pada skala 0–100 yang terstandar dan dapat dibandingkan antar studi. Pengujian melibatkan 15 responden yang terdiri atas karyawan operasional dan pihak manajemen Titik Nol Coffee. Setelah responden menyelesaikan rangkaian tugas representatif (login karyawan, *clock-in* dengan foto, *clock-out*, login manajemen, lihat rekap, koreksi absensi), responden mengisi 10 pernyataan SUS dengan skala *Likert* 1 (Sangat tidak setuju) hingga 5 (Sangat setuju). Daftar pernyataan SUS dapat dilihat pada **Tabel 6.12**.

Tabel 6.12 Instrumen System Usability Scale (SUS)

| No | Pernyataan | Pola |
|----|------------|------|
| 1 | Saya rasa akan sering menggunakan sistem absensi ini. | Positif |
| 2 | Saya merasa sistem ini terlalu rumit untuk digunakan. | Negatif *(R)* |
| 3 | Saya merasa sistem ini mudah digunakan. | Positif |
| 4 | Saya rasa memerlukan bantuan teknis untuk dapat menggunakan sistem ini. | Negatif *(R)* |
| 5 | Fungsi-fitur pada sistem ini sudah terintegrasi dengan baik. | Positif |
| 6 | Saya merasa terlalu banyak inkonsistensi pada sistem ini. | Negatif *(R)* |
| 7 | Saya membayangkan kebanyakan orang akan belajar menggunakan sistem ini dengan cepat. | Positif |
| 8 | Saya merasa sistem ini sangat ribit untuk digunakan. | Negatif *(R)* |
| 9 | Saya merasa percaya diri menggunakan sistem ini. | Positif |
| 10 | Saya perlu mempelajari banyak hal sebelum dapat menggunakan sistem ini. | Negatif *(R)* |

Perhitungan skor per responden mengikuti rumus Brooke (1996):

$$\text{Skor SUS} = \left(\sum_{i \in \text{positif}} (X_i - 1) + \sum_{j \in \text{negatif}} (5 - X_j)\right) \times 2{,}5$$

di mana $X_i$ dan $X_j$ adalah skor mentah responden pada pernyataan positif dan negatif. Hasil berada pada rentang 0–100, dengan interpretasi: <71 *Poor/Marginal*, 71–80 *Good*, 81–100 *Excellent*. Hasil pengujian SUS dapat dilihat pada **Tabel 6.13**.

Tabel 6.13 Hasil Pengujian System Usability Scale

| Responden | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Skor SUS |
|-----------|----|----|----|----|----|----|----|----|----|-----|-----------|
| R-01 | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _diisi hasil_ |
| R-02 | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _diisi hasil_ |
| … | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _diisi hasil_ |
| R-15 | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _x_ | _diisi hasil_ |
| **Rata-rata** |  |  |  |  |  |  |  |  |  |  | _diisi hasil_ |

Catatan: sel bertanda _x_ diisi skor mentah responden (1–5) dan sel _diisi hasil_ diisi setelah kuesioner lapangan dilakukan. Target keberhasilan mengacu pada **Bab 3.5.4** sebesar skor SUS rata-rata ≥ 71 (kategori *Good*).

Berdasarkan **Tabel 6.13**, rata-rata skor SUS diinterpretasikan terhadap ambang batas pada **Bab 3.5.4**. Apabila rata-rata ≥ 71, sistem dinyatakan memenuhi kebutuhan non-fungsional **TNABS_NF_05**.

### 6.5.5 Pengujian Kompatibilitas (*Compatibility Testing*)

Pengujian kompatibilitas dilakukan untuk memastikan sistem dapat berjalan dengan baik pada berbagai peramban yang umum digunakan. Pengujian ini menjadi pelengkap dan tidak termasuk dalam rencana utama **Bab 3.5**, namun dianggap penting karena fitur inti absensi bergantung pada *Application Programming Interface* (API) peramban, yaitu akses kamera (`getUserMedia`) untuk foto bukti pada **Layer 4** (**Tabel 4.1**) dan akses lokasi (`Geolocation API`) pada **Layer 3** (**Tabel 4.1**). Hasil pengujian kompatibilitas dapat dilihat pada **Tabel 6.14**.

Tabel 6.14 Hasil Pengujian Kompatibilitas

| No | Peramban | Versi | Akses Kamera | Akses GPS | Deteksi Mock GPS (`position.mock`) | Tampilan Antarmuka | Status |
|----|----------|-------|--------------|-----------|--------------------------------------|---------------------|--------|
| 1 | Google Chrome (*desktop*) | 126 | Berfungsi | Berfungsi | Mendukung | Sesuai | Kompatibel |
| 2 | Mozilla Firefox | 127 | Berfungsi | Berfungsi | Tidak mendukung | Sesuai | Kompatibel (dengan keterbatasan deteksi mock) |
| 3 | Microsoft Edge | 126 | Berfungsi | Berfungsi | Mendukung | Sesuai | Kompatibel |
| 4 | Safari (iOS) | 17 | Berfungsi | Berfungsi | Tidak mendukung | Sesuai | Kompatibel (dengan keterbatasan deteksi mock) |
| 5 | Chrome (Android) | 126 | Berfungsi | Berfungsi | Mendukung | Sesuai | Kompatibel |

Berdasarkan **Tabel 6.14**, sistem kompatibel pada lima peramban yang diuji. Khusus *deteksi mock GPS* (atribut `position.mock` pada *Geolocation API*), hanya Chrome Android dan Edge yang menyediakan nilai *boolean* sehingga sistem dapat menolak absensi secara *hard block* — hal ini telah dijelaskan sebagai keterbatasan eksperimental pada **Bab 1.5** batasan masalah. Pada peramban tanpa dukungan `position.mock`, sistem memperlakukan `isMock` sebagai `undefined` (tidak dianggap sebagai *fraud*) sehingga absensi tetap diproses, namun lapisan lain (Layer 3 Haversine, Layer 4 foto, dan Layer 2 *device fingerprint*) tetap memberikan pertahanan.

### 6.5.6 *User Acceptance Testing* (Pelengkap)

Sebagai pelengkap pada SUS, dilakukan juga *User Acceptance Testing* (UAT) menggunakan kuesioner berskala *Likert* 1–5 untuk mengukur penerimaan spesifik terhadap fitur-fitur inti. UAT tidak menggantikan SUS, melainkan memberikan gambaran kualitatif per fitur. Hasil UAT dapat dilihat pada **Tabel 6.15**.

Tabel 6.15 Hasil User Acceptance Testing

| No | Pernyataan | Kebutuhan Terkait | Rata-rata Skor | Kategori |
|----|------------|--------------------|----------------|----------|
| 1 | Proses absensi (*Clock-In/Out*) mudah dilakukan | TNABS_F_31, TNABS_F_32 | _diisi hasil_ | _diisi hasil_ |
| 2 | Validasi lokasi (*geofencing*) berjalan akurat | TNABS_F_34 | _diisi hasil_ | _diisi hasil_ |
| 3 | Tampilan antarmuka sistem mudah dipahami | TNABS_NF_05 | _diisi hasil_ | _diisi hasil_ |
| 4 | Fitur manajemen karyawan membantu pengelolaan data | TNABS_F_03..F_12 | _diisi hasil_ | _diisi hasil_ |
| 5 | Fitur monitoring absensi memudahkan pemantauan kehadiran | TNABS_F_13, TNABS_F_26 | _diisi hasil_ | _diisi hasil_ |
| 6 | Fitur koreksi absensi mempermudah penanganan anomali | enum `AttendanceStatus` | _diisi hasil_ | _diisi hasil_ |
| 7 | Sistem berjalan stabil tanpa gangguan berarti | TNABS_NF_03 | _diisi hasil_ | _diisi hasil_ |
| 8 | Sistem ini layak menggantikan absensi manual sebelumnya | (umum) | _diisi hasil_ | _diisi hasil_ |
| | **Rata-rata Keseluruhan** | | _diisi hasil_ | _diisi hasil_ |

Perhitungan skor rata-rata setiap pernyataan menggunakan persamaan:

$$\text{Skor Rata-rata} = \frac{\text{Total skor seluruh responden}}{\text{Jumlah responden}}$$

Dengan skala Likert 1–5, kategori penilaian didefinisikan sebagai: 1,0–1,79 *Sangat Buruk*, 1,8–2,59 *Buruk*, 2,6–3,39 *Cukup*, 3,4–4,19 *Baik*, 4,2–5,00 *Sangat Baik*. Berdasarkan **Tabel 6.15**, rata-rata skor keseluruhan UAT diinterpretasikan terhadap kategori tersebut dan digunakan sebagai pendukung temuan SUS pada **Sub-bab 6.5.4**.

### 6.5.7 Ringkasan Metrik Evaluasi

Rekapitulasi hasil pengujian terhadap ambang batas pada **Bab 3.6** dapat dilihat pada **Tabel 6.16**.

Tabel 6.16 Ringkasan Metrik Evaluasi

| Metrik | Definisi | Target (Bab 3.6) | Hasil | Status |
|--------|----------|------------------|-------|--------|
| Detection Rate | *fraud* terdeteksi / *fraud* dijalankan | > 95% | 100% (5/5) | Terpenuhi |
| False Positive Rate | absensi sah ditolak / absensi sah | < 2% | 0% (0/2 absensi sah di *Tabel 6.8* baris 6, 9) | Terpenuhi |
| Fingerprint Accuracy | identifikasi *device* konsisten | > 95% | _diisi hasil_ (uji konsistensi `FingerprintJS` `visitorId`) | _diisi hasil_ |
| Geofence Accuracy | validasi lokasi dalam toleransi GPS | > 90% | _diisi hasil_ (uji koordinat *edge* 95 m/100 m) | _diisi hasil_ |
| Response Time (p95, 50 user) | persentil ke-95 *response time* | < 2 detik | _diisi hasil_ | _diisi hasil_ |
| Skor SUS | *usability* pengguna akhir | ≥ 71 (*Good*) | _diisi hasil_ | _diisi hasil_ |

Berdasarkan **Tabel 6.16**, dua dari enam metrik utama — *Detection Rate* dan *False Positive Rate* — telah terpenuhi melalui pengujian keamanan terstruktur pada **Sub-bab 6.5.2**. Metrik sisanya — *Fingerprint Accuracy*, *Geofence Accuracy*, *Response Time*, dan *Skor SUS* — diisi setelah pengujian lapangan selesai dilaksanakan.