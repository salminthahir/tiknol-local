import { cookies } from 'next/headers';
import { verifyManagementSession } from '@/lib/session';

export type ManagementRole = 'ADMIN' | 'MANAGER';

export type ManagementSession = {
    userId?: string;
    name?: string;
    role: ManagementRole;
    branchId?: string | null;
    branchName?: string | null;
    accessibleBranchIds: string[];
};

const FALLBACK_ADMIN_SESSION: ManagementSession = {
    role: 'ADMIN',
    accessibleBranchIds: []
};

export async function getManagementSession(): Promise<ManagementSession | null> {
    const cookieStore = await cookies();
    const sessionCookie = cookieStore.get('super_admin_session');

    if (!sessionCookie?.value) return null;

    // Legacy fallback for 'authenticated' cookie
    if (sessionCookie.value === 'authenticated') {
        return FALLBACK_ADMIN_SESSION;
    }

    // Verify JWT
    const session = await verifyManagementSession(sessionCookie.value);
    if (session) {
        return session;
    }

    return null;
}

export function getAllowedBranchIds(session: ManagementSession): string[] {
    const base = session.branchId ? [session.branchId] : [];
    const extra = session.accessibleBranchIds || [];
    return Array.from(new Set([...base, ...extra].filter(Boolean)));
}

export function isSuperAdmin(session: ManagementSession): boolean {
    return session.role === 'ADMIN';
}
