'use client';

import { useState, useEffect, useCallback } from 'react';
import { Calendar, MapPin, Image as ImageIcon, X, Clock, User, Download, Store, RefreshCw } from 'lucide-react';
import TableSkeleton from '@/app/components/skeletons/TableSkeleton';
import { useSuperAdminSession } from '@/app/components/SuperAdminSessionProvider';

interface AttendanceRecord {
    id: string;
    type: 'CLOCK_IN' | 'CLOCK_OUT';
    timestamp: string;
    photoUrl: string;
    latitude: number;
    longitude: number;
    status: string;
    notes?: string | null;
    gpsAccuracy?: number | null;
    isMockLocation?: boolean | null;
    employee: {
        name: string;
        role: string;
        id?: string;
        branchId?: string;
        branch?: { name: string; code: string };
    };
}

interface BranchOption {
    id: string;
    name: string;
    code: string;
}

function escapeCSV(value: any): string {
    if (value === null || value === undefined) return '';
    const str = String(value);
    if (str.includes(',') || str.includes('"') || str.includes('\n')) {
        return `"${str.replace(/"/g, '""')}"`;
    }
    return str;
}

function getLocalDateString(): string {
    const d = new Date();
    const year = d.getFullYear();
    const month = String(d.getMonth() + 1).padStart(2, '0');
    const day = String(d.getDate()).padStart(2, '0');
    return `${year}-${month}-${day}`;
}

export default function AttendancePage() {
    const { session } = useSuperAdminSession();
    const isSuperAdmin = session?.role === 'ADMIN';

    const [date, setDate] = useState(getLocalDateString());
    const [startDate, setStartDate] = useState(getLocalDateString());
    const [endDate, setEndDate] = useState(getLocalDateString());
    const [branchId, setBranchId] = useState<string>('ALL');
    const [branches, setBranches] = useState<BranchOption[]>([]);
    const [records, setRecords] = useState<AttendanceRecord[]>([]);
    const [loading, setLoading] = useState(true);
    const [exporting, setExporting] = useState(false);
    const [fetchError, setFetchError] = useState<string | null>(null);
    const [selectedPhoto, setSelectedPhoto] = useState<AttendanceRecord | null>(null);
    const [correctionTarget, setCorrectionTarget] = useState<AttendanceRecord | null>(null);
    const [correctionStatus, setCorrectionStatus] = useState<string>('CORRECTED');
    const [correctionNotes, setCorrectionNotes] = useState<string>('');
    const [correcting, setCorrecting] = useState(false);

    useEffect(() => {
        if (!session) return;
        fetch('/api/admin/branches')
            .then(r => r.json())
            .then(data => {
                if (Array.isArray(data)) setBranches(data);
            })
            .catch(err => console.error('Failed to fetch branches', err));
    }, [session]);

    const fetchAttendance = useCallback(async () => {
        setLoading(true);
        setFetchError(null);
        try {
            const params = new URLSearchParams({ date, branchId });
            const res = await fetch(`/api/admin/attendance?${params}`);
            const data = await res.json();
            if (res.ok) {
                setRecords(Array.isArray(data) ? data : []);
            } else {
                setFetchError(data.error || `HTTP ${res.status}`);
                setRecords([]);
            }
        } catch (error: any) {
            console.error('[Attendance] fetch error:', error);
            setFetchError(error?.message || 'Network error');
            setRecords([]);
        } finally {
            setLoading(false);
        }
    }, [date, branchId]);

    useEffect(() => {
        fetchAttendance();
    }, [fetchAttendance]);

    const handleExport = async () => {
        setExporting(true);
        try {
            const params = new URLSearchParams({
                startDate,
                endDate,
                branchId,
            });
            const res = await fetch(`/api/admin/attendance?${params}`);
            if (!res.ok) {
                alert('Gagal mengambil data untuk export');
                return;
            }
            const data: AttendanceRecord[] = await res.json();

            const header = [
                'Tanggal',
                'Waktu',
                'Employee ID',
                'Nama',
                'Role',
                'Cabang',
                'Tipe',
                'Status',
                'Latitude',
                'Longitude',
                'GPS Accuracy (m)',
                'Mock GPS',
                'Catatan',
            ];

            const rows = data.map(r => [
                new Date(r.timestamp).toLocaleDateString('id-ID'),
                new Date(r.timestamp).toLocaleTimeString('id-ID'),
                r.employee.id || '',
                r.employee.name,
                r.employee.role || 'STAFF',
                r.employee.branch ? `${r.employee.branch.code} - ${r.employee.branch.name}` : '',
                r.type,
                r.status,
                r.latitude ?? '',
                r.longitude ?? '',
                r.gpsAccuracy != null ? Math.round(r.gpsAccuracy) : '',
                r.isMockLocation ? 'YA' : 'TIDAK',
                r.notes || '',
            ]);

            const csvContent = [
                header.map(escapeCSV).join(','),
                ...rows.map(row => row.map(escapeCSV).join(',')),
            ].join('\n');

            const blob = new Blob(['\uFEFF' + csvContent], { type: 'text/csv;charset=utf-8;' });
            const url = URL.createObjectURL(blob);
            const a = document.createElement('a');
            const branchLabel = branchId === 'ALL' ? 'semua-cabang' : (branches.find(b => b.id === branchId)?.code || branchId);
            a.href = url;
            a.download = `absensi-${branchLabel}-${startDate}_${endDate}.csv`;
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
            URL.revokeObjectURL(url);
        } catch (error) {
            console.error('Export error:', error);
            alert('Gagal export CSV');
        } finally {
            setExporting(false);
        }
    };

    if (loading && records.length === 0) {
        return <TableSkeleton />;
    }

    return (
        <div className="min-h-screen bg-[#FAFAFA] dark:bg-[#0A0A0A] text-slate-900 dark:text-white font-sans p-6 lg:p-10 transition-colors">

            {/* Header */}
            <header className="flex flex-col md:flex-row justify-between items-start md:items-end mb-10 gap-6">
                <div>
                    <h1 className="text-4xl font-black tracking-tight mb-2">Rekap Absensi</h1>
                    <p className="text-gray-500 dark:text-gray-400">
                        {isSuperAdmin
                            ? 'Log kehadiran seluruh karyawan lintas cabang'
                            : 'Log kehadiran karyawan cabang Anda'}
                    </p>
                </div>

                <div className="flex flex-wrap items-center gap-3">
                    {/* Date filter (single day view) */}
                    <div className="flex items-center gap-2 bg-white dark:bg-[#111] p-2 rounded-xl border border-gray-100 dark:border-[#222] shadow-sm">
                        <Calendar className="text-gray-400 ml-2" size={18} />
                        <input
                            type="date"
                            value={date}
                            onChange={(e) => setDate(e.target.value)}
                            className="bg-transparent border-none outline-none font-bold text-sm uppercase dark:text-white"
                        />
                    </div>

                    <button
                        onClick={() => fetchAttendance()}
                        disabled={loading}
                        className="px-3 py-2 bg-gray-100 dark:bg-[#1A1A1A] hover:bg-gray-200 dark:hover:bg-[#222] text-xs font-bold rounded-xl flex items-center gap-2 transition-colors disabled:opacity-50"
                        title="Refresh data"
                    >
                        <RefreshCw size={14} className={loading ? 'animate-spin' : ''} />
                        Refresh
                    </button>

                    {/* Branch filter (super admin only) */}
                    {isSuperAdmin && branches.length > 0 && (
                        <div className="flex items-center gap-2 bg-white dark:bg-[#111] p-2 rounded-xl border border-gray-100 dark:border-[#222] shadow-sm">
                            <Store className="text-gray-400 ml-2" size={18} />
                            <select
                                value={branchId}
                                onChange={(e) => setBranchId(e.target.value)}
                                className="bg-transparent border-none outline-none font-bold text-sm uppercase dark:text-white cursor-pointer pr-2"
                            >
                                <option value="ALL">Semua Cabang</option>
                                {branches.map(b => (
                                    <option key={b.id} value={b.id}>{b.code} - {b.name}</option>
                                ))}
                            </select>
                        </div>
                    )}
                </div>
            </header>

            {/* Export bar */}
            <div className="bg-white dark:bg-[#111] p-4 rounded-2xl border border-gray-100 dark:border-[#222] shadow-sm mb-6 flex flex-col md:flex-row gap-3 items-stretch md:items-end">
                <div className="flex-1 grid grid-cols-1 sm:grid-cols-2 gap-3">
                    <div>
                        <label className="block text-[10px] font-black uppercase tracking-widest text-gray-500 mb-1">Dari Tanggal</label>
                        <input
                            type="date"
                            value={startDate}
                            onChange={(e) => setStartDate(e.target.value)}
                            className="w-full bg-gray-50 dark:bg-[#1A1A1A] border border-gray-200 dark:border-[#333] rounded-lg p-2 font-bold text-sm outline-none focus:ring-2 focus:ring-[#FFBF00] dark:text-white"
                        />
                    </div>
                    <div>
                        <label className="block text-[10px] font-black uppercase tracking-widest text-gray-500 mb-1">Sampai Tanggal</label>
                        <input
                            type="date"
                            value={endDate}
                            onChange={(e) => setEndDate(e.target.value)}
                            className="w-full bg-gray-50 dark:bg-[#1A1A1A] border border-gray-200 dark:border-[#333] rounded-lg p-2 font-bold text-sm outline-none focus:ring-2 focus:ring-[#FFBF00] dark:text-white"
                        />
                    </div>
                </div>
                <button
                    onClick={handleExport}
                    disabled={exporting}
                    className="px-5 py-3 bg-emerald-500 hover:bg-emerald-600 text-white font-black rounded-xl text-sm flex items-center justify-center gap-2 disabled:opacity-50 shadow-lg shadow-emerald-500/20 transition-all"
                >
                    <Download size={16} />
                    {exporting ? 'Mengekspor...' : 'Export CSV'}
                </button>
            </div>

            {records.length === 0 ? (
                <div className="flex flex-col items-center justify-center py-20 border-2 border-dashed border-gray-200 dark:border-[#222] rounded-2xl">
                    <div className="w-16 h-16 bg-gray-100 dark:bg-[#111] rounded-full flex items-center justify-center mb-4 text-gray-400">
                        <Clock size={24} />
                    </div>
                    <h3 className="text-lg font-black dark:text-white">Tidak Ada Data</h3>
                    {fetchError ? (
                        <p className="text-xs text-red-500 font-bold mt-2 px-4 text-center">
                            Error: {fetchError}
                        </p>
                    ) : (
                        <p className="text-xs font-bold text-gray-400 uppercase tracking-widest mt-1">Coba pilih tanggal atau cabang lain</p>
                    )}
                </div>
            ) : (
                <div className="space-y-4">
                    {records.map((rec) => (
                        <div key={rec.id} className="group bg-white dark:bg-[#111] p-4 rounded-xl border border-gray-100 dark:border-[#222] hover:border-[#FFBF00]/50 transition-all shadow-sm flex flex-col md:flex-row items-center gap-6">

                            {/* Time Badge */}
                            <div className={`w-full md:w-28 text-center p-3 rounded-lg ${rec.type === 'CLOCK_IN'
                                ? 'bg-green-50 dark:bg-green-900/20 text-green-600'
                                : 'bg-red-50 dark:bg-red-900/20 text-red-600'
                                }`}>
                                <p className="text-[10px] font-black uppercase mb-1 tracking-widest">{rec.type === 'CLOCK_IN' ? 'IN' : 'OUT'}</p>
                                <p className="text-xl font-black font-mono leading-none">
                                    {new Date(rec.timestamp).toLocaleTimeString('id-ID', { hour: '2-digit', minute: '2-digit' })}
                                </p>
                            </div>

                            {/* Employee Info */}
                            <div className="flex-1 text-center md:text-left">
                                <h3 className="text-lg font-black dark:text-white">{rec.employee.name}</h3>
                                <div className="flex items-center justify-center md:justify-start gap-2 mt-1 flex-wrap">
                                    <span className="text-xs font-bold text-gray-400 flex items-center gap-1">
                                        <User size={12} /> {rec.employee.role || 'Staff'}
                                    </span>
                                    {isSuperAdmin && rec.employee.branch && (
                                        <span className="text-[10px] font-black px-2 py-0.5 rounded uppercase bg-emerald-50 dark:bg-emerald-900/20 text-emerald-600 dark:text-emerald-400">
                                            {rec.employee.branch.code}
                                        </span>
                                    )}
                                    <span className={`text-[10px] font-black px-2 py-0.5 rounded uppercase ${
                                        rec.status === 'APPROVED' ? 'bg-blue-50 dark:bg-blue-900/20 text-blue-600'
                                        : rec.status === 'PENDING' ? 'bg-yellow-50 dark:bg-yellow-900/20 text-yellow-600'
                                        : rec.status === 'CORRECTED' ? 'bg-purple-50 dark:bg-purple-900/20 text-purple-600'
                                        : 'bg-red-50 dark:bg-red-900/20 text-red-600'
                                    }`}>
                                        {rec.status}
                                    </span>
                                    {rec.isMockLocation && (
                                        <span className="text-[10px] font-black px-2 py-0.5 rounded uppercase bg-red-100 dark:bg-red-900/30 text-red-600">
                                            Mock GPS
                                        </span>
                                    )}
                                    {rec.gpsAccuracy && rec.gpsAccuracy > 50 && (
                                        <span className="text-[10px] font-black px-2 py-0.5 rounded uppercase bg-orange-50 dark:bg-orange-900/20 text-orange-600" title={`Akurasi GPS ${Math.round(rec.gpsAccuracy)}m`}>
                                            GPS {Math.round(rec.gpsAccuracy)}m
                                        </span>
                                    )}
                                    {rec.notes && (
                                        <span className="text-[10px] font-mono text-gray-400" title={rec.notes}>
                                            📝 {rec.notes}
                                        </span>
                                    )}
                                </div>
                            </div>

                            {/* Actions */}
                            <div className="flex gap-2 w-full md:w-auto">
                                <button
                                    onClick={() => setSelectedPhoto(rec)}
                                    className="flex-1 md:flex-none py-2 px-4 rounded-lg bg-gray-50 dark:bg-[#1A1A1A] hover:bg-gray-100 dark:hover:bg-[#222] text-xs font-bold transition-colors flex items-center justify-center gap-2"
                                >
                                    <ImageIcon size={14} /> Foto
                                </button>
                                <button
                                    onClick={() => window.open(`https://www.google.com/maps?q=${rec.latitude},${rec.longitude}`, '_blank')}
                                    className="flex-1 md:flex-none py-2 px-4 rounded-lg bg-gray-50 dark:bg-[#1A1A1A] hover:bg-gray-100 dark:hover:bg-[#222] text-xs font-bold transition-colors flex items-center justify-center gap-2"
                                >
                                    <MapPin size={14} /> Lokasi
                                </button>
                                {(rec.status === 'PENDING' || rec.status === 'APPROVED') && (
                                    <button
                                        onClick={() => {
                                            setCorrectionTarget(rec);
                                            setCorrectionStatus('CORRECTED');
                                            setCorrectionNotes(rec.notes || '');
                                        }}
                                        className="flex-1 md:flex-none py-2 px-4 rounded-lg bg-amber-50 dark:bg-amber-900/20 hover:bg-amber-100 dark:hover:bg-amber-900/40 text-amber-700 dark:text-amber-500 text-xs font-bold transition-colors flex items-center justify-center gap-2"
                                    >
                                        Koreksi
                                    </button>
                                )}
                            </div>

                        </div>
                    ))}
                </div>
            )}

            {/* Correction Modal */}
            {correctionTarget && (
                <div className="fixed inset-0 z-50 bg-black/80 flex items-center justify-center p-4 backdrop-blur-sm" onClick={() => setCorrectionTarget(null)}>
                    <div className="bg-white dark:bg-[#111] p-6 rounded-2xl max-w-md w-full relative animate-in zoom-in-95 duration-200" onClick={e => e.stopPropagation()}>
                        <button onClick={() => setCorrectionTarget(null)} className="absolute -top-12 right-0 text-white flex items-center gap-2 font-bold text-sm hover:opacity-80">
                            TUTUP <div className="bg-white text-black p-1 rounded-full"><X size={14} /></div>
                        </button>
                        <h3 className="text-xl font-black dark:text-white mb-1">Koreksi Absensi</h3>
                        <p className="text-xs text-gray-500 mb-4">{correctionTarget.employee.name} - {new Date(correctionTarget.timestamp).toLocaleString('id-ID')}</p>

                        <label className="block text-xs font-black uppercase mb-2 dark:text-white">Status Baru</label>
                        <select
                            value={correctionStatus}
                            onChange={(e) => setCorrectionStatus(e.target.value)}
                            className="w-full mb-4 p-2 rounded-lg border border-gray-200 dark:border-[#222] dark:bg-[#1A1A1A] dark:text-white text-sm font-bold"
                        >
                            <option value="APPROVED">APPROVED - Sah</option>
                            <option value="REJECTED">REJECTED - Tolak</option>
                            <option value="CORRECTED">CORRECTED - Dikoreksi</option>
                        </select>

                        <label className="block text-xs font-black uppercase mb-2 dark:text-white">Catatan</label>
                        <textarea
                            value={correctionNotes}
                            onChange={(e) => setCorrectionNotes(e.target.value)}
                            rows={3}
                            placeholder="Alasan koreksi..."
                            className="w-full mb-4 p-2 rounded-lg border border-gray-200 dark:border-[#222] dark:bg-[#1A1A1A] dark:text-white text-sm"
                        />

                        <button
                            disabled={correcting}
                            onClick={async () => {
                                setCorrecting(true);
                                try {
                                    const res = await fetch(`/api/admin/attendance/${correctionTarget.id}`, {
                                        method: 'PATCH',
                                        headers: { 'Content-Type': 'application/json' },
                                        body: JSON.stringify({ status: correctionStatus, notes: correctionNotes }),
                                    });
                                    const data = await res.json();
                                    if (res.ok) {
                                        setRecords(prev => prev.map(r => r.id === correctionTarget.id ? { ...r, status: correctionStatus, notes: correctionNotes } : r));
                                        setCorrectionTarget(null);
                                    } else {
                                        alert(data.error || 'Gagal koreksi');
                                    }
                                } catch (err) {
                                    alert('Gagal terhubung ke server');
                                } finally {
                                    setCorrecting(false);
                                }
                            }}
                            className="w-full py-3 rounded-xl bg-amber-500 hover:bg-amber-600 text-white font-black text-sm disabled:opacity-50"
                        >
                            {correcting ? 'Menyimpan...' : 'Simpan Koreksi'}
                        </button>
                    </div>
                </div>
            )}

            {/* Photo Modal */}
            {selectedPhoto && (
                <div className="fixed inset-0 z-50 bg-black/80 flex items-center justify-center p-4 backdrop-blur-sm" onClick={() => setSelectedPhoto(null)}>
                    <div className="bg-white dark:bg-[#111] p-2 rounded-2xl max-w-md w-full relative animate-in zoom-in-95 duration-200" onClick={e => e.stopPropagation()}>
                        <button onClick={() => setSelectedPhoto(null)} className="absolute -top-12 right-0 text-white flex items-center gap-2 font-bold text-sm hover:opacity-80">
                            TUTUP <div className="bg-white text-black p-1 rounded-full"><X size={14} /></div>
                        </button>
                        {selectedPhoto.photoUrl ? (
                            <img
                                src={selectedPhoto.photoUrl}
                                alt="Bukti"
                                className="w-full rounded-xl"
                                onError={(e) => {
                                    (e.currentTarget as HTMLImageElement).style.display = 'none';
                                    const fallback = (e.currentTarget as HTMLImageElement).nextElementSibling as HTMLElement;
                                    if (fallback) fallback.style.display = 'flex';
                                }}
                            />
                        ) : null}
                        <div
                            className={`${selectedPhoto.photoUrl ? 'hidden' : 'flex'} w-full aspect-[3/4] bg-gray-100 dark:bg-[#1A1A1A] rounded-xl flex-col items-center justify-center text-gray-400 p-6 text-center`}
                            style={selectedPhoto.photoUrl ? { display: 'none' } : {}}
                        >
                            <ImageIcon size={48} className="mb-3 opacity-40" />
                            <p className="text-sm font-black uppercase tracking-widest mb-1">Foto Tidak Tersedia</p>
                            <p className="text-xs text-gray-500 max-w-xs">
                                Foto bukti absensi tidak terupload. Kemungkinan Supabase Storage tidak terkonfigurasi atau upload gagal saat clock-in.
                            </p>
                        </div>
                        <div className="p-4 text-center">
                            <h3 className="font-black text-lg dark:text-white uppercase">{selectedPhoto.employee.name}</h3>
                            <p className="text-xs font-mono font-bold text-gray-500">
                                {new Date(selectedPhoto.timestamp).toLocaleString('id-ID', { dateStyle: 'full', timeStyle: 'medium' })}
                            </p>
                        </div>
                    </div>
                </div>
            )}

        </div>
    );
}
