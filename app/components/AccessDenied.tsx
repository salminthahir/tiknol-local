'use client';

import Link from 'next/link';

export default function AccessDenied({
    title = 'Akses dibatasi',
    description = 'Halaman ini hanya bisa diakses oleh Super Admin.',
}: {
    title?: string;
    description?: string;
}) {
    return (
        <div className="min-h-screen bg-[#FAFAFA] dark:bg-[#0A0A0A] text-slate-900 dark:text-white font-sans flex items-center justify-center p-6">
            <div className="max-w-md text-center bg-white dark:bg-[#111] border border-gray-100 dark:border-[#222] rounded-2xl p-8 shadow-sm">
                <h1 className="text-2xl font-black mb-3">{title}</h1>
                <p className="text-sm text-gray-500 dark:text-gray-400 mb-6">{description}</p>
                <Link
                    href="/super-admin/dashboard"
                    className="inline-flex items-center justify-center px-4 py-2 rounded-xl bg-black text-white dark:bg-white dark:text-black text-sm font-bold"
                >
                    Kembali ke Dashboard
                </Link>
            </div>
        </div>
    );
}
