'use client';

import { useState, useEffect } from 'react';
import { Plus, Search, MapPin, Edit, Trash2, Building2, RotateCcw, Clock, Save, X } from 'lucide-react';
import BranchFormModal from '@/components/BranchFormModal';
import { Branch } from '@/components/BranchSelector';
import AccessDenied from '@/app/components/AccessDenied';
import { useSuperAdminSession } from '@/app/components/SuperAdminSessionProvider';

const DAY_LABELS: Array<{ key: string; label: string }> = [
    { key: 'monday', label: 'Senin' },
    { key: 'tuesday', label: 'Selasa' },
    { key: 'wednesday', label: 'Rabu' },
    { key: 'thursday', label: 'Kamis' },
    { key: 'friday', label: 'Jumat' },
    { key: 'saturday', label: 'Sabtu' },
    { key: 'sunday', label: 'Minggu' },
];

export default function BranchManagementPage() {
    const [branches, setBranches] = useState<Branch[]>([]);
    const [loading, setLoading] = useState(true);
    const [search, setSearch] = useState('');
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [selectedBranch, setSelectedBranch] = useState<Branch | null>(null);
    const [showInactive, setShowInactive] = useState(false);
    const [hoursBranch, setHoursBranch] = useState<Branch | null>(null);
    const { session, loading: sessionLoading } = useSuperAdminSession();

    const isSuperAdmin = session?.role === 'ADMIN';

    const fetchBranches = async () => {
        setLoading(true);
        try {
            const res = await fetch('/api/admin/branches');
            const data = await res.json();
            if (Array.isArray(data)) {
                setBranches(data);
            }
        } catch (error) {
            console.error('Failed to fetch branches', error);
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => {
        if (sessionLoading || !session) return;
        fetchBranches();
    }, [sessionLoading, session]);

    const handleDelete = async (id: string, name: string) => {
        const confirmed = confirm(
            `PERINGATAN: Hapus permanen cabang "${name}"?\n\n` +
            `Tindakan ini akan MENGHAPUS:\n` +
            `• Semua karyawan yang home branch di sini\n` +
            `• Semua riwayat absensi karyawan tersebut\n` +
            `• Semua audit log terkait\n` +
            `• Semua login attempts terkait\n\n` +
            `Yakin lanjut?`
        );
        if (!confirmed) return;

        try {
            const res = await fetch(`/api/admin/branches/${id}`, { method: 'DELETE' });
            const data = await res.json();
            if (res.ok) {
                const d = data.deleted || {};
                alert(
                    `Cabang berhasil dihapus permanen.\n\n` +
                    `Dihapus: ${d.deletedEmployees || 0} karyawan, ${d.deletedAttendances || 0} absensi, ${d.deletedAuditLogs || 0} audit log, ${d.deletedLoginAttempts || 0} login attempt, ${d.deletedEmployeeAccess || 0} akses.`
                );
                fetchBranches();
            } else {
                alert(data.error || 'Gagal menghapus cabang');
            }
        } catch (error) {
            console.error(error);
            alert('Terjadi kesalahan');
        }
    };

    const filteredBranches = branches.filter(b => {
        const matchesSearch = b.name.toLowerCase().includes(search.toLowerCase()) ||
            b.code.toLowerCase().includes(search.toLowerCase());
        const matchesActive = showInactive || isSuperAdmin ? true : b.isActive !== false;
        return matchesSearch && matchesActive;
    });

    if (sessionLoading) {
        return <div className="min-h-screen bg-[#FAFAFA] dark:bg-[#0A0A0A] p-6" />;
    }

    if (!session) {
        return <AccessDenied />;
    }

    return (
        <div className="p-6 md:p-8 max-w-7xl mx-auto">
            <div className="flex flex-col md:flex-row justify-between items-start md:items-center gap-4 mb-8">
                <div>
                    <h1 className="text-3xl font-black text-zinc-900 dark:text-white flex items-center gap-3">
                        <Building2 className="text-emerald-500" size={32} />
                        Manajemen Cabang
                    </h1>
                    <p className="text-zinc-500 dark:text-zinc-400 mt-1">
                        {isSuperAdmin
                            ? 'Kelola daftar cabang outlet.'
                            : 'Konfigurasi jam operasional cabang Anda.'}
                    </p>
                </div>
                {isSuperAdmin && (
                    <button
                        onClick={() => { setSelectedBranch(null); setIsModalOpen(true); }}
                        className="flex items-center gap-2 bg-emerald-500 text-white px-5 py-2.5 rounded-xl font-bold hover:bg-emerald-600 transition-all shadow-lg shadow-emerald-500/20 active:scale-95"
                    >
                        <Plus size={20} />
                        Tambah Cabang
                    </button>
                )}
            </div>

            {/* Filter */}
            <div className="bg-white dark:bg-zinc-900 p-4 rounded-2xl shadow-sm border border-zinc-100 dark:border-zinc-800 mb-6 sticky top-20 z-10">
                <div className="flex flex-col md:flex-row gap-3">
                    <div className="relative flex-1">
                        <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-zinc-400" size={20} />
                        <input
                            type="text"
                            placeholder="Cari cabang (Nama, Kode)..."
                            value={search}
                            onChange={(e) => setSearch(e.target.value)}
                            className="w-full pl-10 pr-4 py-3 bg-zinc-50 dark:bg-zinc-800 border-none rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none transition-all dark:text-white"
                        />
                    </div>
                    {isSuperAdmin && (
                        <label className="flex items-center gap-2 px-4 py-2 bg-zinc-50 dark:bg-zinc-800 rounded-xl cursor-pointer text-sm font-bold text-zinc-600 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 transition-colors whitespace-nowrap">
                            <input
                                type="checkbox"
                                checked={showInactive}
                                onChange={(e) => setShowInactive(e.target.checked)}
                                className="w-4 h-4 rounded border-zinc-300 text-emerald-500 focus:ring-emerald-500"
                            />
                            Tampilkan Non-Aktif
                        </label>
                    )}
                </div>
            </div>

            {/* Grid */}
            {loading ? (
                <div className="text-center py-20 text-zinc-500">Memuat cabang...</div>
            ) : filteredBranches.length === 0 ? (
                <div className="text-center py-20 text-zinc-500 bg-zinc-50 rounded-3xl border border-dashed border-zinc-200">
                    <Building2 size={48} className="mx-auto mb-4 opacity-20" />
                    <p>Tidak ada cabang ditemukan</p>
                </div>
            ) : (
                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                    {filteredBranches.map((branch) => {
                        const isInactive = branch.isActive === false;
                        return (
                            <div key={branch.id} className={`group bg-white dark:bg-zinc-900 border p-5 rounded-2xl hover:shadow-xl transition-all duration-300 ${isInactive
                                ? 'border-zinc-200 dark:border-zinc-800 opacity-60'
                                : 'border-zinc-100 dark:border-zinc-800 hover:border-emerald-500/30'
                                }`}>
                                <div className="flex justify-between items-start mb-4">
                                    <div className="flex items-center gap-2">
                                        <div className={`font-mono font-bold px-3 py-1 rounded-lg text-sm ${isInactive
                                            ? 'bg-zinc-100 dark:bg-zinc-800 text-zinc-500'
                                            : 'bg-emerald-100 dark:bg-emerald-900/30 text-emerald-600 dark:text-emerald-400'
                                            }`}>
                                            {branch.code}
                                        </div>
                                        {isInactive && (
                                            <span className="text-[10px] font-black uppercase px-2 py-0.5 rounded bg-red-100 dark:bg-red-900/30 text-red-600">
                                                Non-Aktif
                                            </span>
                                        )}
                                    </div>
                                    <div className="flex gap-2 opacity-0 group-hover:opacity-100 transition-opacity">
                                        <button
                                            onClick={() => setHoursBranch(branch)}
                                            className="p-2 bg-zinc-100 hover:bg-amber-100 text-zinc-600 hover:text-amber-600 rounded-lg transition-colors"
                                            title="Atur Jam Operasional"
                                        >
                                            <Clock size={16} />
                                        </button>
                                        {isSuperAdmin && (
                                            <>
                                                <button
                                                    onClick={() => { setSelectedBranch(branch); setIsModalOpen(true); }}
                                                    className="p-2 bg-zinc-100 hover:bg-blue-100 text-zinc-600 hover:text-blue-600 rounded-lg transition-colors"
                                                    title="Edit"
                                                >
                                                    <Edit size={16} />
                                                </button>
                                                {isInactive && (
                                                    <button
                                                        onClick={async () => {
                                                            await fetch(`/api/admin/branches/${branch.id}`, {
                                                                method: 'PUT',
                                                                headers: { 'Content-Type': 'application/json' },
                                                                body: JSON.stringify({ ...branch, isActive: true })
                                                            });
                                                            fetchBranches();
                                                        }}
                                                        className="p-2 bg-zinc-100 hover:bg-emerald-100 text-zinc-600 hover:text-emerald-600 rounded-lg transition-colors"
                                                        title="Aktifkan Kembali"
                                                    >
                                                        <RotateCcw size={16} />
                                                    </button>
                                                )}
                                                <button
                                                    onClick={() => handleDelete(branch.id, branch.name)}
                                                    className="p-2 bg-zinc-100 hover:bg-red-100 text-zinc-600 hover:text-red-600 rounded-lg transition-colors"
                                                    title="Hapus Permanen"
                                                >
                                                    <Trash2 size={16} />
                                                </button>
                                            </>
                                        )}
                                    </div>
                                </div>

                                <h3 className={`font-bold text-lg mb-2 ${isInactive ? 'text-zinc-500 dark:text-zinc-400 line-through' : 'text-zinc-900 dark:text-white'}`}>
                                    {branch.name}
                                </h3>

                                {branch.address && (
                                    <div className="flex items-start gap-2 text-zinc-500 dark:text-zinc-400 text-sm mb-4 min-h-[40px]">
                                        <MapPin size={16} className="mt-0.5 shrink-0" />
                                        <p className="line-clamp-2">{branch.address}</p>
                                    </div>
                                )}

                                <div className="text-[10px] font-bold uppercase text-zinc-400 border-t border-zinc-100 dark:border-zinc-800 pt-3 mt-3">
                                    <Clock size={10} className="inline mr-1" />
                                    {branch.openingHours && Object.keys(branch.openingHours).length > 0
                                        ? `${Object.keys(branch.openingHours).length} hari buka`
                                        : 'Belum diatur'}
                                </div>
                            </div>
                        );
                    })}
                </div>
            )}

            {isSuperAdmin && (
                <BranchFormModal
                    isOpen={isModalOpen}
                    onClose={() => setIsModalOpen(false)}
                    onSuccess={fetchBranches}
                    branch={selectedBranch}
                />
            )}

            {hoursBranch && (
                <OpeningHoursModal
                    branch={hoursBranch}
                    onClose={() => setHoursBranch(null)}
                    onSaved={() => {
                        setHoursBranch(null);
                        fetchBranches();
                    }}
                />
            )}
        </div>
    );
}

function OpeningHoursModal({ branch, onClose, onSaved }: { branch: Branch; onClose: () => void; onSaved: () => void }) {
    const [hours, setHours] = useState<Record<string, string>>(branch.openingHours || {});
    const [saving, setSaving] = useState(false);
    const [error, setError] = useState<string | null>(null);

    const handleSave = async () => {
        setSaving(true);
        setError(null);
        try {
            const res = await fetch(`/api/admin/branches/${branch.id}`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ openingHours: hours }),
            });
            const data = await res.json();
            if (res.ok) {
                onSaved();
            } else {
                setError(data.error || 'Gagal menyimpan');
            }
        } catch (e: any) {
            setError(e.message);
        } finally {
            setSaving(false);
        }
    };

    return (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-sm flex items-center justify-center p-4 overflow-y-auto">
            <div className="bg-white dark:bg-zinc-900 rounded-2xl w-full max-w-lg shadow-xl border border-zinc-200 dark:border-zinc-800 my-8 max-h-[calc(100vh-4rem)] flex flex-col">
                <div className="bg-zinc-100 dark:bg-zinc-950 px-6 py-4 flex justify-between items-center border-b border-zinc-200 dark:border-zinc-800 sticky top-0 z-10 rounded-t-2xl">
                    <div>
                        <h2 className="text-xl font-bold dark:text-white">Jam Operasional</h2>
                        <p className="text-xs text-zinc-500 mt-0.5">{branch.code} - {branch.name}</p>
                    </div>
                    <button onClick={onClose} className="p-2 hover:bg-zinc-200 dark:hover:bg-zinc-800 rounded-lg transition-colors">
                        <X size={20} className="dark:text-zinc-400" />
                    </button>
                </div>

                <div className="flex-1 overflow-y-auto p-6 space-y-4">
                    <p className="text-[10px] text-zinc-500">Format HH:MM-HH:MM. Absensi di luar jam ini akan ditolak. Kosongkan untuk tutup.</p>

                    {error && (
                        <div className="bg-red-50 text-red-600 p-3 rounded-lg text-sm font-medium border border-red-200">
                            {error}
                        </div>
                    )}

                    <div className="space-y-2">
                        {DAY_LABELS.map(({ key, label }) => {
                            const val = hours[key] || '';
                            return (
                                <div key={key} className="flex items-center gap-3">
                                    <span className="text-xs font-bold uppercase text-zinc-600 dark:text-zinc-400 w-20">{label}</span>
                                    <input
                                        type="text"
                                        placeholder="08:00-22:00 (kosong = tutup)"
                                        value={val}
                                        onChange={(e) => setHours({ ...hours, [key]: e.target.value })}
                                        className="flex-1 px-3 py-2 bg-zinc-50 dark:bg-zinc-800 border border-zinc-200 dark:border-zinc-700 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none text-xs font-mono"
                                    />
                                    <button
                                        type="button"
                                        onClick={() => {
                                            const next = { ...hours };
                                            if (next[key]) {
                                                delete next[key];
                                            } else {
                                                next[key] = '08:00-22:00';
                                            }
                                            setHours(next);
                                        }}
                                        className={`text-[10px] font-bold px-2 py-1 rounded ${hours[key]
                                            ? 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-400'
                                            : 'bg-zinc-100 text-zinc-500 dark:bg-zinc-800'
                                            }`}
                                    >
                                        {hours[key] ? 'ON' : 'OFF'}
                                    </button>
                                </div>
                            );
                        })}
                    </div>
                </div>

                <div className="flex gap-3 p-6 border-t border-zinc-100 dark:border-zinc-800 bg-white dark:bg-zinc-900">
                    <button
                        type="button"
                        onClick={onClose}
                        className="flex-1 px-4 py-2 bg-zinc-100 dark:bg-zinc-800 text-zinc-600 dark:text-zinc-300 rounded-xl font-bold hover:bg-zinc-200 dark:hover:bg-zinc-700 transition-colors"
                    >
                        Batal
                    </button>
                    <button
                        onClick={handleSave}
                        disabled={saving}
                        className="flex-1 px-4 py-2 bg-emerald-500 text-white rounded-xl font-bold hover:bg-emerald-600 transition-colors flex items-center justify-center gap-2 disabled:opacity-50"
                    >
                        {saving ? 'Menyimpan...' : (
                            <>
                                <Save size={18} />
                                Simpan Jam Operasional
                            </>
                        )}
                    </button>
                </div>
            </div>
        </div>
    );
}
