## 6.4 Implementasi Antarmuka

Implementasi antarmuka merupakan realisasi dari rancangan antarmuka (*wireframe*) yang telah diuraikan pada **Bab 5**, **Sub-bab 5.5**. Bagian ini menyajikan tangkapan layar (*screenshot*) antarmuka sistem yang telah diimplementasikan beserta penjelasan kesesuaiannya dengan rancangan. Sesuai fokus penelitian, antarmuka yang dibahas meliputi halaman absensi karyawan, autentikasi, serta halaman manajemen karyawan dan cabang. Urutan penyajian mengikuti struktur navigasi pada **Tabel 5.12**.

### 6.4.1 Implementasi Halaman Login Karyawan

**Gambar 6.1** merupakan hasil implementasi halaman login karyawan yang merealisasikan rancangan *wireframe* pada **Gambar 5.24**. Halaman ini menyediakan satu *input* Employee ID (format EMP-xxx) dan tombol "Masuk" untuk autentikasi Karyawan sesuai use case 4.5.1. Setelah login berhasil, sistem menetapkan *cookie* *staff_session* dan mengarahkan karyawan ke halaman absensi. Hasil implementasi halaman login karyawan dapat dilihat pada **Gambar 6.1** (*Implementasi: app/(auth)/login/page.tsx*).

Gambar 6.1 Implementasi Halaman Login Karyawan

![Gambar 6.1 Implementasi Halaman Login Karyawan](images/gambar_6_1.png)

### 6.4.2 Implementasi Halaman Login Portal Manajemen

**Gambar 6.2** merupakan hasil implementasi halaman login portal manajemen yang merealisasikan rancangan *wireframe* pada **Gambar 5.25**. Halaman ini menyediakan *input* PIN 6 digit bertipe *password* untuk autentikasi Admin/Manajer dan Super Admin sesuai use case 4.5.2. Verifikasi PIN dilakukan melalui `bcrypt.compare()` (**Kode Program 6.1**) sebelum sistem menetapkan *cookie* `super_admin_session` selama 24 jam sesuai **Kode Program 6.2**. Bila PIN salah lima kali berurutan, akun terkunci 15 menit sesuai mekanisme anti-*brute force* pada **Kode Program 6.3** dan **Tabel 4.9** alur alternatif A1. Hasil implementasi halaman login portal manajemen dapat dilihat pada **Gambar 6.2** (*Implementasi: app/(management)/super-admin/login/page.tsx*).

Gambar 6.2 Implementasi Halaman Login Portal Manajemen

![Gambar 6.2 Implementasi Halaman Login Portal Manajemen](images/gambar_6_2.png)

### 6.4.3 Implementasi Halaman Absensi Karyawan

**Gambar 6.3** merupakan hasil implementasi halaman absensi karyawan yang merealisasikan rancangan *wireframe* pada **Gambar 5.26**. Halaman ini merupakan antarmuka utama untuk melakukan absensi masuk (*Clock-In*) dan keluar (*Clock-Out*) sesuai use case 4.5.4, 4.5.5, dan 4.5.6. Halaman menampilkan kamera untuk foto bukti, status lokasi GPS, serta tombol absensi yang menyesuaikan kondisi karyawan (belum masuk, sudah masuk, atau sudah selesai). Hasil implementasi halaman absensi karyawan dapat dilihat pada **Gambar 6.3** (*Implementasi: app/(staff)/attendance/page.tsx, app/components/CameraCapture.tsx*).

Gambar 6.3 Implementasi Halaman Absensi Karyawan

![Gambar 6.3 Implementasi Halaman Absensi Karyawan](images/gambar_6_3.png)

### 6.4.4 Implementasi Halaman Dashboard Portal Manajemen

**Gambar 6.4** merupakan hasil implementasi halaman *dashboard* portal manajemen yang merealisasikan rancangan *wireframe* pada **Gambar 5.27**. Halaman ini menampilkan kartu statistik jumlah karyawan aktif, rekap absensi hari ini, dan jumlah cabang. Data yang ditampilkan menyesuaikan cakupan akses aktor sesuai mekanisme pada Bagian 4.6.2. Hasil implementasi halaman *dashboard* dapat dilihat pada **Gambar 6.4** (*Implementasi: app/(management)/super-admin/dashboard/page.tsx*).

Gambar 6.4 Implementasi Halaman Dashboard Portal Manajemen

![Gambar 6.4 Implementasi Halaman Dashboard Portal Manajemen](images/gambar_6_4.png)

### 6.4.5 Implementasi Halaman Manajemen Karyawan

**Gambar 6.5** merupakan hasil implementasi halaman manajemen karyawan yang merealisasikan rancangan *wireframe* pada **Gambar 5.28**. Halaman ini menampilkan daftar karyawan dalam bentuk kartu beserta tombol aksi Edit, Aktifkan/Nonaktifkan, Reset Perangkat, dan Hapus sesuai use case 4.5.7, 4.5.10, 4.5.11, dan 4.5.12. Hasil implementasi halaman manajemen karyawan dapat dilihat pada **Gambar 6.5** (*Implementasi: app/(management)/super-admin/employees/page.tsx*).

Gambar 6.5 Implementasi Halaman Manajemen Karyawan

![Gambar 6.5 Implementasi Halaman Manajemen Karyawan](images/gambar_6_5.png)

**Gambar 6.6** merupakan hasil implementasi *modal* tambah karyawan yang merealisasikan rancangan *wireframe* pada **Gambar 5.29**. *Modal* ini menampilkan formulir Nama, ID Karyawan, Nomor WhatsApp, Peran, Cabang Utama, dan PIN sesuai use case 4.5.8. Hasil implementasi *modal* tambah karyawan dapat dilihat pada **Gambar 6.6** (*Implementasi: app/(management)/super-admin/employees/page.tsx — komponen modal tambah*).

Gambar 6.6 Implementasi Modal Tambah Karyawan

![Gambar 6.6 Implementasi Modal Tambah Karyawan](images/gambar_6_6.png)

**Gambar 6.7** merupakan hasil implementasi *modal* edit karyawan yang merealisasikan rancangan *wireframe* pada **Gambar 5.30**. *Modal* ini menampilkan tab Profil dan tab Akses Cabang untuk pengelolaan akses multi-cabang melalui entitas *EmployeeAccess* (**Tabel 6.5**) sesuai use case 4.5.9. Hasil implementasi *modal* edit karyawan dapat dilihat pada **Gambar 6.7** (*Implementasi: app/(management)/super-admin/employees/page.tsx — komponen modal edit*).

Gambar 6.7 Implementasi Modal Edit Karyawan dan Akses Cabang

![Gambar 6.7 Implementasi Modal Edit Karyawan dan Akses Cabang](images/gambar_6_7.png)

### 6.4.6 Implementasi Halaman Monitoring Absensi

**Gambar 6.8** merupakan hasil implementasi halaman monitoring absensi yang merealisasikan rancangan *wireframe* pada **Gambar 5.31**. Halaman ini menyediakan filter *date picker*, *dropdown* cabang, dan kolom pencarian nama, serta menampilkan daftar catatan absensi lengkap dengan foto bukti dan lokasi sesuai use case 4.5.17, 4.5.18, dan 4.5.19. Selain itu, halaman ini juga menampilkan *badge* status absensi (`APPROVED`/`PENDING`/`CORRECTED`/`REJECTED`), *badge* `Mock GPS` bila `isMockLocation=true` (**Kode Program 6.6**), *badge* `GPS {akurasi}m` bila akurasi GPS melebihi ambang batas (**Kode Program 6.5**), serta tombol **Koreksi** yang membuka modal untuk mengubah status dan menambahkan catatan koreksi melalui endpoint `PATCH /api/admin/attendance/[id]` (**Kode Program 6.10b**). Hasil implementasi halaman monitoring absensi dapat dilihat pada **Gambar 6.8** (*Implementasi: app/(management)/super-admin/attendance/page.tsx*).

Gambar 6.8 Implementasi Halaman Monitoring Absensi Harian

![Gambar 6.8 Implementasi Halaman Monitoring Absensi Harian](images/gambar_6_8.png)

### 6.4.7 Implementasi Halaman Manajemen Cabang

**Gambar 6.9** merupakan hasil implementasi halaman manajemen cabang yang merealisasikan rancangan *wireframe* pada **Gambar 5.32**. Halaman ini menampilkan daftar cabang dalam bentuk *grid* kartu yang memuat kode, nama, alamat, koordinat *geofence*, dan radius absensi sesuai use case 4.5.13 dan 4.5.16, hanya dapat diakses oleh Super Admin. Hasil implementasi halaman manajemen cabang dapat dilihat pada **Gambar 6.9** (*Implementasi: app/(management)/super-admin/branches/page.tsx*).

Gambar 6.9 Implementasi Halaman Manajemen Cabang

![Gambar 6.9 Implementasi Halaman Manajemen Cabang](images/gambar_6_9.png)

**Gambar 6.10** merupakan hasil implementasi *modal* tambah dan edit cabang yang merealisasikan rancangan *wireframe* pada **Gambar 5.33**. *Modal* ini menampilkan formulir data cabang beserta peta interaktif dengan *pin* yang dapat digeser untuk menentukan koordinat *geofence* sesuai use case 4.5.14 dan 4.5.15. Hasil implementasi *modal* tambah dan edit cabang dapat dilihat pada **Gambar 6.10** (*Implementasi: components/BranchFormModal.tsx*).

Gambar 6.10 Implementasi Modal Tambah dan Edit Cabang

![Gambar 6.10 Implementasi Modal Tambah dan Edit Cabang](images/gambar_6_10.png)

### 6.4.8 Implementasi Halaman Pengaturan Global

**Gambar 6.11** merupakan hasil implementasi halaman pengaturan global yang merealisasikan rancangan *wireframe* pada **Gambar 5.34**. Halaman ini menampilkan formulir parameter konfigurasi sistem yang tersimpan pada tabel *Settings* (**Tabel 6.9**), mencakup Radius Absensi Default, Ambang Batas Akurasi GPS (**Kode Program 6.5**), Tolak Mock Location (**Kode Program 6.6**), Ukuran Maksimum Foto, Maksimum Upaya Login Gagal (**Kode Program 6.3**), Durasi Penguncian Akun, Ambang Mismatch Perangkat (**Kode Program 6.7**), dan Mode Pemeliharaan. Halaman ini hanya dapat diakses oleh Super Admin sesuai use case 4.5.20. Perubahan pada parameter langsung memengaruhi perilaku seluruh cabang tanpa perlu memodifikasi kode, merealisasikan rancangan **Bab 5.2.20 (SD-20)**. Hasil implementasi halaman pengaturan global dapat dilihat pada **Gambar 6.11** (*Implementasi: app/(management)/super-admin/settings/page.tsx, app/api/admin/settings/route.ts*).

Gambar 6.11 Implementasi Halaman Pengaturan Global

![Gambar 6.11 Implementasi Halaman Pengaturan Global](images/gambar_6_11.png)

### 6.4.9 Implementasi Komponen Kamera (Layer 4 Bukti Visual)

Komponen `CameraCapture` menjadi penyangga Layer 4 (Bukti Visual) pada **Tabel 4.1**. Komponen ini dipakai ulang (*reusable*) pada halaman absensi karyawan (**Gambar 6.3**) untuk mengambil foto bukti kehadiran. Komponen memanfaatkan *Application Programming Interface* (API) `navigator.mediaDevices.getUserMedia` dengan parameter `facingMode: 'environment'` untuk mengakses kamera belakang pada perangkat *mobile*, melakukan kompresi JPEG pada kualitas 65% dengan batas dimensi maksimum 1280×960 piksel, dan menambahkan *watermark* *timestamp* otomatis ke dalam piksel foto untuk mempersulit pemalsuan bukti. Komponen juga menangani kondisi *error* akses kamera dengan pesan yang informatif. Potongan kode komponen kamera dapat dilihat pada **Kode Program 6.12** (*Implementasi: app/components/CameraCapture.tsx*).

Kode Program 6.12 Implementasi Komponen CameraCapture dengan Watermark Timestamp

```typescript
'use client';

import { useRef, useState, useEffect } from 'react';
import { Camera, Loader2 } from 'lucide-react';

interface CameraCaptureProps {
    onCapture: (base64: string) => void;
    label?: string;
    isProcessing?: boolean;
}

export default function CameraCapture({ onCapture, label = "Ambil Foto", isProcessing = false }: CameraCaptureProps) {
    const videoRef = useRef<HTMLVideoElement>(null);
    const canvasRef = useRef<HTMLCanvasElement>(null);
    const [stream, setStream] = useState<MediaStream | null>(null);
    const [error, setError] = useState<string | null>(null);
    const [isLoading, setIsLoading] = useState(true);
    const [isTakingPhoto, setIsTakingPhoto] = useState(false);

    useEffect(() => {
        startCamera();
        return () => { stopCamera(); };
    }, []);

    const startCamera = async () => {
        setIsLoading(true);
        try {
            const mediaStream = await navigator.mediaDevices.getUserMedia({
                video: { facingMode: 'environment' } // kamera belakang (rear)
            });
            setStream(mediaStream);
            if (videoRef.current) {
                videoRef.current.srcObject = mediaStream;
                videoRef.current.onloadedmetadata = () => setIsLoading(false);
            }
            setError(null);
        } catch (err) {
            setError("Gagal mengakses kamera. Pastikan izin diberikan.");
            setIsLoading(false);
        }
    };

    const stopCamera = () => {
        if (stream) {
            stream.getTracks().forEach(track => track.stop());
            setStream(null);
        }
    };

    const takePhoto = () => {
        if (!videoRef.current || !canvasRef.current || isTakingPhoto || isProcessing) return;
        setIsTakingPhoto(true);
        const video = videoRef.current;
        const canvas = canvasRef.current;
        const context = canvas.getContext('2d');

        // Kompresi dimensi maksimum 1280x960 (TNABS_NF_01 - performance)
        const MAX_WIDTH = 1280;
        const MAX_HEIGHT = 960;
        let width = video.videoWidth;
        let height = video.videoHeight;
        if (width > height && width > MAX_WIDTH) { height *= MAX_WIDTH / width; width = MAX_WIDTH; }
        else if (height > MAX_HEIGHT)            { width  *= MAX_HEIGHT / height; height = MAX_HEIGHT; }

        canvas.width = width;
        canvas.height = height;
        context.drawImage(video, 0, 0, width, height);

        // Watermark timestamp - melekat permanen pada piksel foto (TNABS_F_35)
        const now = new Date();
        const timestamp = now.toLocaleString('id-ID', { dateStyle: 'full', timeStyle: 'medium' });
        const fontSize = Math.max(16, Math.min(width / 40, 24));
        context.font = `bold ${fontSize}px monospace`;
        context.fillStyle = 'white';
        context.strokeStyle = 'black';
        context.lineWidth = 2;
        context.textAlign = 'right';
        context.strokeText(timestamp, width - 10, height - 10);
        context.fillText(timestamp, width - 10, height - 10);

        // Kompresi JPEG 65% (~80-90% pengurangan ukuran berkas)
        const dataUrl = canvas.toDataURL('image/jpeg', 0.65);
        setTimeout(() => { setIsTakingPhoto(false); onCapture(dataUrl); }, 200);
    };

    // Render: loading overlay, video preview, dan tombol shutter
    return (
        <div className="relative w-full aspect-[3/4] bg-black rounded-xl overflow-hidden">
            <video ref={videoRef} autoPlay playsInline className="w-full h-full object-cover" />
            <canvas ref={canvasRef} className="hidden" />
            <button onClick={takePhoto} disabled={isLoading || isTakingPhoto || isProcessing} aria-label="Ambil Foto">
                {isTakingPhoto || isProcessing ? <Loader2 className="animate-spin" size={32} /> : <Camera size={32} />}
            </button>
            {label && <span className="bg-black/50 text-white px-3 py-1 rounded-full text-xs">{label}</span>}
        </div>
    );
}
```

Pemilihan kamera belakang (`facingMode: 'environment'`) pada **Kode Program 6.12** didasarkan pada operasional kafe yang mengharuskan karyawan mengambil foto *selfie* di outlet atau foto lokasi kerja — kamera belakang memberikan hasil yang lebih jelas dibandingkan kamera depan. *Watermark* *timestamp* ditambahkan ke dalam piksel foto (bukan *overlay CSS*), sehingga *timestamp* melekat permanen pada berkas foto dan tidak dapat dihilangkan dengan mudah — memenuhi kebutuhan fungsional **TNABS_F_35** pada **Tabel 4.5**. Kompresi dimensi 1280×960 dan kualitas JPEG 65% memenuhi kebutuhan non-fungsional **TNABS_NF_01** (*performance* — **Tabel 4.6**) dengan tetap menjaga ukuran berkas di bawah ambang `Settings.maxPhotoBytes` (**Tabel 6.9**). Penanganan *error* pada *branch* `catch` menyajikan pesan yang dapat dipahami pengguna sehingga karyawan dapat mengaktifkan izin kamera tanpa memanggil admin — merealisasikan alur alternatif A5 pada **Tabel 4.10** dan **Tabel 4.11**.

### 6.4.10 Implementasi Halaman Absensi Karyawan (Logika Sisi Klien)

Halaman absensi karyawan (`app/(staff)/attendance/page.tsx`) menjadi titik integrasi seluruh komponen klien: *device fingerprinting* (**Kode Program 6.11** pada **Sub-bab 6.3.11**), komponen `CameraCapture` (**Kode Program 6.12**), *Geolocation API* untuk GPS, serta pembangkitan *nonce* anti-replay. Halaman ini memiliki tiga *view* utama: (1) *Login view* untuk memasukkan Employee ID yang disimpan ke `localStorage`, (2) *Camera view* yang menampilkan `CameraCapture` beserta indikator *progress step* tiga langkah, dan (3) *Dashboard view* yang menampilkan jam *real-time*, status absensi, serta tombol MASUK/PULANG. Tangkapan layar antarmuka indikator progres tiga langkah yang memetakan urutan lapisan validasi **Tabel 4.1** dapat dilihat pada **Gambar 6.12**.

Gambar 6.12 Implementasi Antarmuka Progres Tiga Langkah Absensi

![Gambar 6.12 Implementasi Antarmuka Progres Tiga Langkah Absensi](images/gambar_6_12.png)

Potongan kode halaman absensi karyawan (fungsi `handleClockAction` yang memanggil seluruh komponen klien dan mengirim *request* ke *server* sambil memutakhirkan indikator progres) dapat dilihat pada **Kode Program 6.13** (*Implementasi: app/(staff)/attendance/page.tsx — fungsi handleClockAction*).

Kode Program 6.13 Implementasi Halaman Absensi Karyawan (handleClockAction + Progress Steps)

```typescript
'use client';

import { useState, useEffect } from 'react';
import { getDeviceFingerprint } from '@/lib/fingerprint';
import CameraCapture from '@/app/components/CameraCapture';

type AttendanceStatus = 'LOADING' | 'NOT_CLOCKED_IN' | 'CLOCKED_IN' | 'CLOCKED_OUT';

export default function AttendancePage() {
    const [employeeId, setEmployeeId] = useState<string>('');
    const [isLoggedIn, setIsLoggedIn] = useState(false);
    const [status, setStatus] = useState<AttendanceStatus>('LOADING');
    const [showCamera, setShowCamera] = useState(false);
    const [isSubmitting, setIsSubmitting] = useState(false);
    const [progressSteps, setProgressSteps] = useState<Array<{label:string; status:'pending'|'loading'|'done'|'error'}>>([]);
    const [message, setMessage] = useState<{ type: 'success' | 'error', text: string } | null>(null);

    // ... login view, dashboard view, fetchStatus(employeeId) — lihat file implementasi

    const handleClockAction = async (photoBase64: string) => {
        setIsSubmitting(true);
        setShowCamera(false);

        // Inisialisasi tiga langkah progres (memetakan Layer 2 → Layer 3 → Layer 4 pada Tabel 4.1)
        setProgressSteps([
            { label: 'Verifikasi Perangkat', status: 'loading' }, // Layer 2
            { label: 'Ambil Lokasi GPS',     status: 'pending'  }, // Layer 3
            { label: 'Simpan Data Absensi',  status: 'pending'  }  // Layer 4 + persistensi
        ]);

        try {
            // Step 1 — Device Fingerprint (Kode Program 6.11; helper lib/fingerprint.ts)
            const deviceId = await getDeviceFingerprint();
            setProgressSteps(prev => [
                { ...prev[0], status: 'done'    },
                { ...prev[1], status: 'loading' },
                { ...prev[2], status: 'pending' }
            ]);

            // Step 2 — GPS Geolocation (Layer 3: Haversine/Kode 6.4, akurasi/Kode 6.5, mock/Kode 6.6)
            const position = await new Promise<GeolocationPosition>((resolve, reject) => {
                navigator.geolocation.getCurrentPosition(resolve, reject, {
                    timeout: 10000,
                    enableHighAccuracy: true
                });
            });
            setProgressSteps(prev => [
                { ...prev[0], status: 'done'    },
                { ...prev[1], status: 'done'    },
                { ...prev[2], status: 'loading' }
            ]);

            // Step 3 — Pembangkitan nonce anti-replay + flag mock GPS cross-browser
            const type = status === 'CLOCKED_IN' ? 'CLOCK_OUT' : 'CLOCK_IN';
            const nonce = crypto?.randomUUID?.() ?? `${Date.now()}-${Math.random().toString(36).slice(2)}`;
            const isMock = (position as any).mock === true; // GeolocationPosition.mock (cross-browser)

            // Kirim ke endpoint /api/attendance/clock — server akan menerapkan validasi berlapis
            const res = await fetch('/api/attendance/clock', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    employeeId, type, photoBase64, deviceId,
                    latitude:  position.coords.latitude,
                    longitude: position.coords.longitude,
                    accuracy:  position.coords.accuracy,   // Layer 3 - akurasi GPS (Kode 6.5)
                    isMock,                                 // Layer 3 - mock location (Kode 6.6)
                    nonce                                   // Anti-replay (Kode 6.8)
                })
            });

            const data = await res.json();
            if (res.ok) {
                setProgressSteps(prev => prev.map(s => ({ ...s, status: 'done' })));
                setMessage({ type: 'success', text: data.message });
                if (data.warning) setDeviceWarning(data.warning);
                fetchStatus(employeeId);
            } else {
                setProgressSteps(prev => prev.map((s, i) => i === 2 ? { ...s, status: 'error' } : s));
                setMessage({ type: 'error', text: data.error || 'Terjadi kesalahan' });
            }

        } catch (error: any) {
            // Pemetaan kode GeolocationPositionError → pesan lokal terbahasa (alur A3/A4/A5 pada Tabel 4.10/4.11)
            let errorMsg = 'Gagal melakukan absensi.';
            if (error.code === 1) errorMsg = 'Izin lokasi (GPS) ditolak. Mohon aktifkan GPS.';
            else if (error.code === 3) errorMsg = 'GPS timeout. Pastikan sinyal GPS kuat.';
            else if (error.message) errorMsg = error.message;
            setMessage({ type: 'error', text: errorMsg });

            // Tandai step aktif sebagai error
            setProgressSteps(prev => {
                const idx = prev.findIndex(s => s.status === 'loading');
                if (idx === -1) return prev;
                return prev.map((s, i) => i === idx ? { ...s, status: 'error' } : s);
            });
        } finally {
            setIsSubmitting(false);
        }
    };

    // Render: Login view → Camera view (dengan CameraCapture + progress steps) → Dashboard view
    // (kode rendering lengkap terdapat pada file implementasi app/(staff)/attendance/page.tsx)
}
```

Alur kerja halaman absensi pada **Kode Program 6.13** adalah sebagai berikut: (1) pengguna memasukkan Employee ID pada *login view*, (2) sistem memverifikasi ID ke *endpoint* `/api/attendance/status`, (3) setelah login berhasil, *dashboard view* menampilkan jam dan status, (4) pengguna menekan tombol MASUK atau PULANG, (5) *camera view* muncul untuk mengambil foto bukti — komponen `CameraCapture` (**Kode Program 6.12**) menangkap foto dan mengembalikan *base64 string* ke `handleClockAction`, (6) sistem secara berurutan menjalankan: *device fingerprinting* → *GPS geolocation* → pembangkitan *nonce* → pengiriman data ke *server* sambil memutakhirkan status indikator tiga-langkah, (7) *server* menerapkan validasi berlapis (**Kode Program 6.4–6.9**) dan mengembalikan hasil yang ditampilkan sebagai pesan sukses atau kesalahan spesifik.

Pemetaan antara antarmuka progres tiga langkah pada **Kode Program 6.13** dengan lapisan validasi **Tabel 4.1** bersifat eksplisit: langkah pertama merefleksikan Layer 2 (Perangkat), langkah kedua merefleksikan Layer 3 (Lokasi — Haversine/akurasi/*mock*), dan langkah ketiga merefleksikan Layer 4 (Bukti Visual) serta persistensi ke *Attendance* dengan *nonce* anti-replay (**Kode Program 6.8**). Pemetaan ini menjamin transparansi proses keamanan berlapis ke pengguna akhir tanpa membocorkan detail teknis, memenuhi kebutuhan non-fungsional **TNABS_NF_05** (*usability*) pada **Tabel 4.6**. Penanganan kesalahan terlokalisasi (kode 1 = izin GPS ditolak, kode 3 = *timeout*) memungkinkan karyawan melakukan koreksi mandiri tanpa memanggil admin, merealisasikan alur alternatif A3–A5 pada **Tabel 4.10** dan **Tabel 4.11**.
