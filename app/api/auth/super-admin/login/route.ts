import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { cookies } from 'next/headers';
import { verifyPin, hashPin } from '@/lib/hash';
import { signManagementSession } from '@/lib/session';

export async function POST(request: Request) {
    try {
        const { pin } = await request.json();

        if (!pin) {
            return NextResponse.json({ message: 'PIN is required' }, { status: 400 });
        }

        // 1. Check against Environment Variable "Master Key" (Fallback)
        const MASTER_PIN = process.env.SUPER_ADMIN_PIN || '000000';
        const masterPinHash = process.env.MASTER_PIN_HASH;

        let isAuthenticated = false;
        let sessionPayload: {
            userId?: string;
            name?: string;
            role: 'ADMIN' | 'MANAGER';
            branchId?: string | null;
            branchName?: string | null;
            accessibleBranchIds: string[];
        } | null = null;

        // 2. Check against Database Employees (Role ADMIN or MANAGER)
        const admin = await prisma.employee.findFirst({
            where: {
                role: { in: ['ADMIN', 'MANAGER'] },
                isActive: true
            },
            include: {
                branch: { select: { id: true, name: true } },
                accessibleBranches: { select: { branchId: true } }
            }
        });

        // Check all admin/manager employees since we removed pin from WHERE clause
        const allAdmins = await prisma.employee.findMany({
            where: {
                role: { in: ['ADMIN', 'MANAGER'] },
                isActive: true
            },
            include: {
                branch: { select: { id: true, name: true } },
                accessibleBranches: { select: { branchId: true } }
            }
        });

        let matchedAdmin = null;
        for (const emp of allAdmins) {
            if (emp.pin && await verifyPin(pin, emp.pin)) {
                matchedAdmin = emp;
                break;
            }
        }

        if (matchedAdmin) {
            isAuthenticated = true;
            const matchedRole = matchedAdmin.role === 'ADMIN' || matchedAdmin.role === 'MANAGER' ? matchedAdmin.role : 'MANAGER';
            sessionPayload = {
                userId: matchedAdmin.id,
                name: matchedAdmin.name,
                role: matchedRole,
                branchId: matchedAdmin.branchId,
                branchName: matchedAdmin.branch?.name || null,
                accessibleBranchIds: matchedAdmin.role === 'ADMIN'
                    ? []
                    : (matchedAdmin.accessibleBranches?.map((access) => access.branchId) || [])
            };
        } else if (pin === MASTER_PIN) {
            // Master PIN still works for emergency access
            isAuthenticated = true;
            sessionPayload = {
                userId: 'MASTER',
                name: 'Super Admin',
                role: 'ADMIN',
                branchId: null,
                branchName: null,
                accessibleBranchIds: []
            };
        } else if (masterPinHash && await verifyPin(pin, masterPinHash)) {
            // Hashed master PIN (for production)
            isAuthenticated = true;
            sessionPayload = {
                userId: 'MASTER',
                name: 'Super Admin',
                role: 'ADMIN',
                branchId: null,
                branchName: null,
                accessibleBranchIds: []
            };
        }

        if (isAuthenticated && sessionPayload) {
            // Set Cookie with JWT
            const cookieStore = await cookies();
            const jwt = await signManagementSession(sessionPayload);

            cookieStore.set('super_admin_session', jwt, {
                httpOnly: true,
                secure: process.env.NODE_ENV === 'production',
                maxAge: 60 * 60 * 24, // 1 Day
                path: '/',
            });

            return NextResponse.json({ success: true });
        }

        return NextResponse.json({ message: 'Invalid Credentials' }, { status: 401 });

    } catch (error) {
        console.error('Login Error:', error);
        return NextResponse.json({ message: 'Server Error' }, { status: 500 });
    }
}
