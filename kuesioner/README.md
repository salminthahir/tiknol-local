# 📋 PANDUAN KUESIONER SKRIPSI

**Judul:** Sistem Absensi Berbasis Web dengan Multi-Layer Security (Browser Fingerprinting & Geofencing)  
**Objek:** Titik Nol Coffee  
**Peneliti:** Salmin Rasidin Thahir — NIM: 195150707111021

---

## 📌 Ringkasan Kuesioner

| # | Aktor | Jumlah Responden Target | File Kuesioner |
|---|-------|------------------------|----------------|
| 1 | **Karyawan (Staff)** | Min. 7 orang | `kuesioner-karyawan.md` |
| 2 | **Admin / Manajer Cabang** | Min. 4 orang | `kuesioner-admin.md` |
| 3 | **Super Admin** | Min. 2 orang | `kuesioner-super-admin.md` |
| | **Total** | **Min. 15 orang** | |

---

## 🎯 Target Responden

### 1. Karyawan (Staff)
Karyawan operasional yang每日 melakukan Clock-In dan Clock-Out.
- Prosedur: Login dengan Employee ID → Clock-In (foto + GPS) → Clock-Out (foto + GPS)
- Waktu: ±10 menit per responden

### 2. Admin / Manajer Cabang
Pihak yang mengelola data karyawan dan memonitor absensi.
- Prosedur: Login PIN → Dashboard → Manajemen Karyawan → Monitoring Absensi → Koreksi Absensi
- Waktu: ±15 menit per responden

### 3. Super Admin
Pemilik/manajemen puncak yang mengelola seluruh cabang & pengaturan global.
- Prosedur: Login PIN → Dashboard → Manajemen Karyawan → Manajemen Cabang → Pengaturan Global
- Waktu: ±15 menit per responden

---

## 📊 Skala Penilaian (Likert 1-5)

| Nilai | Keterangan | Singkatan |
|:-----:|------------|:---------:|
| 1 | Sangat Tidak Setuju | STS |
| 2 | Tidak Setuju | TS |
| 3 | Netral | N |
| 4 | Setuju | S |
| 5 | Sangat Setuju | SS |

---

## 📈 Cara Menghitung Skor

### SUS (System Usability Scale)

Rumus per responden:

```
Skor SUS = (∑(X_positif - 1) + ∑(5 - X_negatif)) × 2,5
```

Dimana:
- **X_positif**: skor pernyataan nomor 1, 3, 5, 7, 9
- **X_negatif**: skor pernyataan nomor 2, 4, 6, 8, 10

Interpretasi:
| Skor SUS | Kategori |
|:--------:|----------|
| ≥ 85 | Excellent |
| 71 – 84 | Good |
| 50 – 70 | OK |
| 25 – 49 | Poor |
| < 25 | Awful |

**Target:** ≥ 71 (Good)

### UAT (User Acceptance Testing)

Rumus per pernyataan:

```
Rata-rata = Total skor seluruh responden / Jumlah responden
```

Interpretasi:
| Rata-rata Skor | Kategori |
|:--------------:|----------|
| 4,2 – 5,00 | Sangat Baik |
| 3,4 – 4,19 | Baik |
| 2,6 – 3,39 | Cukup |
| 1,8 – 2,59 | Buruk |
| 1,0 – 1,79 | Sangat Buruk |

---

## ✅ Checklist Pengambilan Data

- [ ] Cetak kuesioner sesuai jumlah responden per aktor
- [ ] Siapkan perangkat demo (laptop/HP) dengan sistem yang berjalan
- [ ] Jelaskan tujuan penelitian (2 menit)
- [ ] Demo sistem sesuai peran responden (5-10 menit)
- [ ] Responden mengisi kuesioner (5 menit)
- [ ] Kumpulkan dan simpan lembar kuesioner
- [ ] Entry data ke Tabel 6.13 (SUS) dan Tabel 6.15 (UAT) di skripsi
