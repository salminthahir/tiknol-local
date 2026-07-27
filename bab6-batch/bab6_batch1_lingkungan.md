# BAB 6 IMPLEMENTASI DAN PENGUJIAN

## 6.1 Spesifikasi Lingkungan Implementasi

Tahap implementasi merupakan realisasi dari hasil perancangan yang telah diuraikan pada **Bab 5** ke dalam bentuk perangkat lunak yang dapat dioperasikan. Sebelum membahas hasil implementasi basis data, kode program, dan antarmuka, terlebih dahulu dijelaskan spesifikasi lingkungan implementasi yang digunakan dalam pengembangan sistem absensi Titik Nol Coffee. Lingkungan implementasi terbagi menjadi spesifikasi perangkat keras, spesifikasi perangkat lunak, dan batasan implementasi.

### 6.1.1 Spesifikasi Perangkat Keras

Perangkat keras yang digunakan dalam proses pengembangan sistem berupa satu unit komputer jinjing (*laptop*) yang berfungsi sebagai mesin pengembangan (*development machine*). Spesifikasi perangkat keras yang digunakan dapat dilihat pada **Tabel 6.1**.

Tabel 6.1 Spesifikasi Perangkat Keras

| Komponen | Spesifikasi |
|----------|-------------|
| Tipe Perangkat | Apple MacBook Air (M1, 2020) |
| Prosesor | Apple M1 (8-core CPU) |
| Memori (RAM) | 8 GB *unified memory* |
| Penyimpanan | 256 GB SSD |
| Tipe Sistem | 64-bit (ARM64) |
| Konektivitas | Wi-Fi 802.11ax, Bluetooth 5.0 |

### 6.1.2 Spesifikasi Perangkat Lunak

Perangkat lunak yang digunakan dalam pengembangan sistem mencakup sistem operasi, bahasa pemrograman, *framework*, basis data, serta layanan pihak ketiga yang terintegrasi. Pemilihan tumpukan teknologi mengacu pada rancangan **Bab 3.4 (Tabel 3.1)**. Untuk mendukung pengujian terstruktur pada **Sub-bab 6.5**, basis data dirancang agar dapat dijalankan pada dua lingkungan: *PostgreSQL* lokal untuk pengembangan dan pengujian *black-box/keamanan/performa*, serta *Supabase* (managed *PostgreSQL*) untuk lingkungan produksi. Daftar perangkat lunak beserta versi aktualnya dapat dilihat pada **Tabel 6.2**.

Tabel 6.2 Spesifikasi Perangkat Lunak

| Komponen | Spesifikasi |
|----------|-------------|
| Sistem Operasi | macOS Tahoe 26.2 |
| Bahasa Pemrograman | TypeScript 5 (`@types/node` 20) |
| *Framework* Aplikasi | Next.js 15.5.12 (*App Router*) |
| *Runtime* Antarmuka | React 19 |
| *ORM* Basis Data | Prisma 5.10 (`@prisma/client` 5.10) |
| Basis Data | *PostgreSQL* 17 lokal (dev) — *Supabase* (managed *PostgreSQL*, prod) |
| Klien *Supabase* | `@supabase/supabase-js` 2.91 |
| *Styling* | Tailwind CSS 4 |
| *Device Fingerprinting* | `@fingerprintjs/fingerprintjs` 5.0 |
| Autentikasi *Session* | `jose` 6.2 (*JSON Web Token*, algoritma HS256) |
| *Password Hashing* | `bcryptjs` 3.0 |
| *Progressive Web App* | `next-pwa` 5.6 |
| Editor Pemrograman | Visual Studio Code |
| Editor Perancangan | Figma, draw.io |
| Kerangka Pengujian | Jest 30, ts-jest 29 |
| *Script* Pengujian Fraud | Node.js + `tsx` (TypeScript runner) |
| *Version Control* | Git, GitHub |

### 6.1.3 Batasan Implementasi

Implementasi sistem absensi Titik Nol Coffee memiliki beberapa batasan yang perlu dijelaskan agar ruang lingkup hasil implementasi menjadi jelas. Batasan implementasi tersebut adalah sebagai berikut.

1. Sistem dikembangkan sebagai aplikasi berbasis web yang bersifat *Progressive Web App* (PWA), sehingga dapat diakses melalui peramban (*browser*) pada perangkat *desktop* maupun *mobile* tanpa instalasi melalui *app store*. Implementasi ini memenuhi kebutuhan non-fungsional **TNABS_NF_06** pada **Tabel 4.6**.
2. Validasi lokasi absensi menggunakan *geofencing* dengan formula *Haversine* (**Kode Program 6.4**) yang bergantung pada akurasi GPS perangkat pengguna serta izin akses lokasi pada peramban. Filter akurasi GPS pada **Kode Program 6.5** dan deteksi *mock location* pada **Kode Program 6.6** ditambahkan untuk memitigasi *GPS spoofing*, namun keduanya memiliki keterbatasan dukungan peramban sebagaimana dideklarasikan pada **Bab 1.5**.
3. Identifikasi perangkat menggunakan *device fingerprinting* dengan pustaka *FingerprintJS* yang diterapkan secara *soft enforcement*, yaitu memberikan peringatan ketika terdeteksi perbedaan perangkat, bukan pemblokiran penuh (*hard block*). Meskipun demikian, bila ketidaksesuaian terjadi tiga kali dalam *window* 24 jam, akun akan ditangguhkan otomatis selama satu jam sesuai rancangan **Bab 4.1** Layer 2 paragraf kedua dan **Kode Program 6.7**.
4. Pengujian sistem dilakukan pada lingkungan pengembangan (`localhost:3000`) dengan basis data *PostgreSQL* lokal, menggunakan data sampel yang dibuat khusus untuk pengujian (5 karyawan pada 4 cabang) ditambah data *fixture* *fraud test* (2 karyawan pada 1 cabang uji) yang dijelaskan pada **Sub-bab 6.5.2**.
5. Mekanisme *rate limiting* pada *middleware* diterapkan menggunakan penyimpanan *in-memory* sehingga akan tereset ketika *server* dimulai ulang (*restart*). Untuk mengatasi keterbatasan ini, penguncian akun anti-*brute force* pada login manajemen juga dipersistensi ke tabel *LoginAttempt* (**Tabel 6.8**) sehingga tetap konsisten lintas *restart* sesuai **Kode Program 6.3**.
6. Pengujian performa dengan *Apache JMeter* dilakukan terhadap *server* pengembangan dengan konfigurasi yang dijelaskan pada **Sub-bab 6.5.3**; hasil di luar lingkungan produksi dapat berbeda tergantung beban nyata.
7. Integrasi dengan sistem penggajian (*payroll*) tidak termasuk dalam batasan implementasi, sesuai **Bab 1.5**.