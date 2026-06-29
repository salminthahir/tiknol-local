import { NextResponse } from 'next/server';
import { getManagementSession } from '@/lib/managementSession';

export async function GET() {
    try {
        const session = await getManagementSession();

        if (!session) {
            return NextResponse.json({ authenticated: false }, { status: 401 });
        }

        console.log('[DEBUG] Session returned:', {
            userId: session.userId,
            name: session.name,
            role: session.role,
            branchId: session.branchId
        });

        return NextResponse.json({
            authenticated: true,
            ...session
        });
    } catch (error) {
        console.error('Error reading super admin session:', error);
        return NextResponse.json({ authenticated: false }, { status: 500 });
    }
}
