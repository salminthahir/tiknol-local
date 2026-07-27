'use client';

import Link from 'next/link';
import { Building2, Settings, ChevronRight, Clock } from 'lucide-react';
import AccessDenied from '@/app/components/AccessDenied';
import { useSuperAdminSession } from '@/app/components/SuperAdminSessionProvider';

export default function ManageHubPage() {
    const { session, loading } = useSuperAdminSession();

    if (loading) {
        return <div className="min-h-screen bg-[#FAFAFA] dark:bg-[#0A0A0A] p-6" />;
    }

    if (!session) {
        return <AccessDenied />;
    }

    const isSuperAdmin = session.role === 'ADMIN';

    const manageItems = isSuperAdmin
        ? [
            {
                href: '/super-admin/branches',
                label: 'Manajemen Cabang',
                description: 'Kelola cabang, lokasi & jam operasional',
                icon: <Building2 size={24} />,
                color: 'bg-blue-500',
                glow: 'shadow-blue-500/20',
            },
            {
                href: '/super-admin/settings',
                label: 'Pengaturan',
                description: 'Pengaturan global aplikasi',
                icon: <Settings size={24} />,
                color: 'bg-gray-500',
                glow: 'shadow-gray-500/20',
            },
        ]
        : [
            {
                href: '/super-admin/branches',
                label: 'Jam Operasional',
                description: 'Atur jam buka cabang Anda',
                icon: <Clock size={24} />,
                color: 'bg-amber-500',
                glow: 'shadow-amber-500/20',
            },
        ];

    return (
        <div className="min-h-screen bg-[#FAFAFA] dark:bg-[#0A0A0A] text-slate-900 dark:text-white font-sans p-6 lg:p-10">
            <header className="mb-8">
                <h1 className="text-4xl font-black tracking-tight mb-2">Kelola</h1>
                <p className="text-gray-500 dark:text-gray-400">
                    {isSuperAdmin
                        ? 'Kelola cabang dan pengaturan sistem'
                        : 'Konfigurasi jam operasional cabang Anda'}
                </p>
            </header>

            <div className="grid gap-4">
                {manageItems.map((item) => (
                    <Link
                        key={item.href}
                        href={item.href}
                        className="group bg-white dark:bg-[#111] rounded-2xl border border-gray-100 dark:border-[#222] p-5 flex items-center gap-4 hover:border-[#FFBF00]/50 transition-all shadow-sm hover:shadow-lg active:scale-[0.98]"
                    >
                        <div className={`w-12 h-12 rounded-xl ${item.color} flex items-center justify-center text-white shadow-lg ${item.glow} group-hover:scale-110 transition-transform`}>
                            {item.icon}
                        </div>
                        <div className="flex-1 min-w-0">
                            <h3 className="font-black text-lg dark:text-white">{item.label}</h3>
                            <p className="text-xs text-gray-500 dark:text-gray-400 mt-0.5">{item.description}</p>
                        </div>
                        <ChevronRight size={20} className="text-gray-300 dark:text-gray-600 group-hover:text-[#FFBF00] transition-colors" />
                    </Link>
                ))}
            </div>
        </div>
    );
}
