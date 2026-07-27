'use client';

import React, { useEffect, useState } from 'react';
import { motion } from 'framer-motion';
import {
    Users,
    Activity,
    AlertTriangle,
    CheckCircle2,
    RefreshCw,
    ShieldAlert,
    Building2,
    Lock,
    PauseCircle
} from 'lucide-react';

import DashboardSkeleton from '@/app/components/skeletons/DashboardSkeleton';
import { useSuperAdminSession } from '@/app/components/SuperAdminSessionProvider';

export default function SuperAdminDashboard() {
    const [stats, setStats] = useState<any>(null);
    const [loading, setLoading] = useState(true);
    const { session } = useSuperAdminSession();

    useEffect(() => {
        const fetchStats = async () => {
            try {
                const res = await fetch('/api/super-admin/dashboard');
                if (res.ok) {
                    const data = await res.json();
                    setStats(data);
                }
            } catch (error) {
                console.error('Failed to fetch dashboard stats', error);
            } finally {
                setLoading(false);
            }
        };
        fetchStats();
    }, []);

    if (loading) {
        return <DashboardSkeleton />;
    }

    const fadeIn = {
        hidden: { opacity: 0 },
        visible: { opacity: 1, transition: { duration: 0.3 } },
    };

    return (
        <motion.div
            initial="hidden"
            animate="visible"
            variants={fadeIn}
            className="p-6 md:p-8 pb-32 max-w-[1600px] mx-auto flex flex-col gap-6 md:gap-8"
        >
            <header className="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-2">
                <div>
                    <h1 className="text-3xl font-black dark:text-white tracking-tight mb-1">
                        Dashboard Absensi
                    </h1>
                    <p className="text-sm text-slate-600 dark:text-neutral-400">
                        Selamat datang, <span className="font-bold">{session?.name || 'Admin'}</span>. Pemantauan absensi multi-layer security.
                    </p>
                    <p className="text-[10px] uppercase tracking-widest text-slate-500 dark:text-neutral-500 font-bold mt-1">
                        {session?.role === 'ADMIN' ? 'Super Admin' : 'Manager'}
                    </p>
                </div>
                <motion.button
                    whileTap={{ scale: 0.95 }}
                    onClick={() => window.location.reload()}
                    className="flex-1 md:flex-none justify-center px-4 py-3 md:py-2 bg-white dark:bg-[#1A1A1A] border border-gray-200 dark:border-[#333] rounded-xl text-sm font-bold flex items-center gap-2 hover:bg-gray-50 transition-colors shadow-sm"
                >
                    <RefreshCw size={16} />
                    Refresh
                </motion.button>
            </header>

            {/* STATS CARDS */}
            <div className="grid grid-cols-1 md:grid-cols-4 gap-4 md:gap-6">
                <Card
                    label="Staff Hadir"
                    value={stats?.activeStaff ?? 0}
                    sub={`dari ${stats?.totalStaff ?? 0} total`}
                    icon={<Users size={20} />}
                    color="green"
                />
                <Card
                    label="Absensi Hari Ini"
                    value={stats?.todayAttendance ?? 0}
                    sub="clock-in"
                    icon={<Activity size={20} />}
                    color="blue"
                />
                <Card
                    label="Fraud Hari Ini"
                    value={stats?.todayFraudEvents ?? 0}
                    sub={stats?.unresolvedFraud ? `${stats.unresolvedFraud} belum diselesaikan` : 'semua ter-handle'}
                    icon={<ShieldAlert size={20} />}
                    color={stats?.unresolvedFraud ? 'red' : 'green'}
                />
                <Card
                    label="Cabang Aktif"
                    value={stats?.activeBranches ?? 0}
                    sub="beroperasi"
                    icon={<Building2 size={20} />}
                    color="yellow"
                />
            </div>

            {/* SECURITY ALERTS */}
            <div className="grid grid-cols-1 md:grid-cols-3 gap-4 md:gap-6">
                <div className="bg-white dark:bg-[#111] p-6 rounded-2xl border border-gray-100 dark:border-[#222] shadow-sm">
                    <div className="flex items-start gap-4">
                        <div className="p-3 rounded-lg bg-red-500/10 text-red-500">
                            <Lock size={20} />
                        </div>
                        <div>
                            <p className="text-[10px] font-black uppercase tracking-widest text-slate-500 dark:text-neutral-400">Akun Terkunci</p>
                            <h3 className="text-2xl font-black dark:text-white mt-1">{stats?.lockedEmployees ?? 0}</h3>
                            <p className="text-xs text-slate-500 dark:text-neutral-500 mt-1">Brute-force lockout aktif</p>
                        </div>
                    </div>
                </div>
                <div className="bg-white dark:bg-[#111] p-6 rounded-2xl border border-gray-100 dark:border-[#222] shadow-sm">
                    <div className="flex items-start gap-4">
                        <div className="p-3 rounded-lg bg-orange-500/10 text-orange-500">
                            <PauseCircle size={20} />
                        </div>
                        <div>
                            <p className="text-[10px] font-black uppercase tracking-widest text-slate-500 dark:text-neutral-400">Suspended</p>
                            <h3 className="text-2xl font-black dark:text-white mt-1">{stats?.suspendedEmployees ?? 0}</h3>
                            <p className="text-xs text-slate-500 dark:text-neutral-500 mt-1">Device-mismatch auto-suspend</p>
                        </div>
                    </div>
                </div>
                <div className="bg-white dark:bg-[#111] p-6 rounded-2xl border border-gray-100 dark:border-[#222] shadow-sm">
                    <div className="flex items-start gap-4">
                        <div className="p-3 rounded-lg bg-yellow-500/10 text-yellow-500">
                            <AlertTriangle size={20} />
                        </div>
                        <div>
                            <p className="text-[10px] font-black uppercase tracking-widest text-slate-500 dark:text-neutral-400">Fraud Belum Selesai</p>
                            <h3 className="text-2xl font-black dark:text-white mt-1">{stats?.unresolvedFraud ?? 0}</h3>
                            <p className="text-xs text-slate-500 dark:text-neutral-500 mt-1">AuditLog terbuka</p>
                        </div>
                    </div>
                </div>
            </div>

            {/* HOURLY CHART */}
            <div className="bg-white dark:bg-[#111] p-6 md:p-8 rounded-2xl border border-gray-100 dark:border-[#222] shadow-sm">
                <div className="flex justify-between items-center mb-8">
                    <div>
                        <h3 className="text-lg font-black dark:text-white">Distribusi Clock-In Hari Ini</h3>
                        <p className="text-sm text-slate-500">Kepadatan karyawan masuk per jam</p>
                    </div>
                </div>
                <div className="flex-1 flex items-end gap-2 sm:gap-6 h-[200px] md:h-[250px] w-full border-b border-gray-100 dark:border-[#222] pb-2 relative overflow-x-auto">
                    {stats?.traffic?.map((bar: any, idx: number) => {
                        const maxVal = Math.max(...stats.traffic.map((b: any) => b.val)) || 1;
                        const heightPct = Math.max(8, (bar.val / maxVal) * 100) + '%';
                        return (
                            <div key={idx} className="flex-1 flex flex-col justify-end items-center gap-3 h-full min-w-[30px]">
                                <div
                                    className={`w-full max-w-[40px] rounded-t-sm transition-all relative ${bar.isPeak ? 'bg-[#FFBF00]' : 'bg-gray-200 dark:bg-[#333]'}`}
                                    style={{ height: heightPct }}
                                >
                                    <div className="absolute -top-8 left-1/2 -translate-x-1/2 bg-black text-white text-[10px] font-bold py-1 px-2 rounded opacity-100 whitespace-nowrap z-20">
                                        {bar.val}
                                    </div>
                                </div>
                                <span className="text-[10px] font-mono font-bold text-slate-400">{bar.time}</span>
                            </div>
                        );
                    })}
                </div>
            </div>

            {/* SYSTEM STATUS */}
            <div className="bg-black text-white p-8 rounded-2xl border border-gray-800 relative overflow-hidden">
                <div className="absolute -top-20 -right-20 w-64 h-64 bg-[#FFBF00]/20 rounded-full blur-3xl pointer-events-none" />
                <div className="relative z-10 flex flex-col md:flex-row justify-between items-center gap-6">
                    <div className="flex items-center gap-4">
                        <div className="w-3 h-3 rounded-full bg-green-500 animate-pulse shadow-[0_0_10px_#22c55e]" />
                        <div>
                            <h3 className="text-xl font-black">Sistem Beroperasi Normal</h3>
                            <p className="text-gray-400 text-sm">Multi-layer attendance security aktif di semua cabang</p>
                        </div>
                    </div>
                    <div className="flex gap-4">
                        <div className="flex flex-col items-center px-6 border-r border-gray-800">
                            <span className="text-[10px] text-gray-500 uppercase tracking-widest mb-1">Last Sync</span>
                            <span className="font-mono font-bold text-green-400">
                                {stats?.systemStatus?.lastSync ? new Date(stats.systemStatus.lastSync).toLocaleTimeString('id-ID') : '--'}
                            </span>
                        </div>
                        <div className="flex flex-col items-center px-6">
                            <span className="text-[10px] text-gray-500 uppercase tracking-widest mb-1">Maintenance</span>
                            <span className="font-mono font-bold text-green-400 flex items-center gap-1">
                                <CheckCircle2 size={12} /> OFF
                            </span>
                        </div>
                    </div>
                </div>
            </div>
        </motion.div>
    );
}

function Card({ label, value, sub, icon, color }: { label: string; value: any; sub: string; icon: React.ReactNode; color: 'green' | 'blue' | 'red' | 'yellow' }) {
    const colorMap = {
        green: 'bg-green-500/10 text-green-500',
        blue: 'bg-blue-500/10 text-blue-500',
        red: 'bg-red-500/10 text-red-500',
        yellow: 'bg-yellow-500/10 text-yellow-500',
    } as const;
    return (
        <motion.div
            whileTap={{ scale: 0.98 }}
            className="bg-white dark:bg-[#111] p-6 rounded-2xl border border-gray-100 dark:border-[#222] shadow-sm"
        >
            <div className="flex justify-between items-start">
                <div className="flex flex-col gap-1">
                    <p className="text-slate-500 dark:text-neutral-400 text-[10px] font-black uppercase tracking-widest">{label}</p>
                    <h3 className="text-3xl font-black dark:text-white tracking-tight">{value}</h3>
                    <p className="text-xs text-slate-500 dark:text-neutral-500 mt-1">{sub}</p>
                </div>
                <div className={`p-2 rounded-lg ${colorMap[color]}`}>{icon}</div>
            </div>
        </motion.div>
    );
}
