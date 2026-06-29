import { NextResponse } from 'next/server';
import { cookies } from 'next/headers';
import { signStaffSession } from '@/lib/session';

// API ini dipanggil SETELAH login sukses di Client (Supabase/Credentials)
// Tujuannya: Membuat Secure Cookie agar Middleware bisa melindungi API
export async function POST(request: Request) {
    try {
        const body = await request.json();
        const { email, userId, role } = body;

        // Di sini kita bisa validasi token Supabase jika perlu (untuk extra security)
        // Untuk tahap ini, kita percaya data yang dikirim client setelah login sukses

        const cookieStore = await cookies();

        const sessionPayload = {
            userId,
            name: email || 'User',
            role: role || 'STAFF',
            isStaff: true as const,
            branchId: '',
            branchName: 'Unknown',
            isGlobalAccess: false,
            additionalAccess: []
        };

        // Sign JWT
        const jwt = await signStaffSession(sessionPayload);

        // Set Cookie 'staff_session' yang HTTP Only (Tidak bisa diakses JS)
        // Ini menggantikan document.cookie yang tidak aman
        cookieStore.set('staff_session', jwt, {
            httpOnly: true, // PENTING: Anti XSS
            secure: process.env.NODE_ENV === 'production',
            maxAge: 60 * 60 * 24, // 1 Hari
            path: '/',
            sameSite: 'lax'
        });

        return NextResponse.json({ success: true });
    } catch (error) {
        return NextResponse.json({ error: 'Failed to set session' }, { status: 500 });
    }
}
