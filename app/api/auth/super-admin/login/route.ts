import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { cookies } from 'next/headers';
import { verifyPin } from '@/lib/hash';
import { signManagementSession } from '@/lib/session';
import { getClientIp } from '@/lib/getClientIp';
import { writeAuditLog } from '@/lib/auditLogger';

async function getSettings() {
    const s = await prisma.settings.findFirst();
    return {
        maxLoginAttempts: s?.maxLoginAttempts ?? 5,
        lockoutDurationMs: s?.lockoutDurationMs ?? 15 * 60 * 1000,
    };
}

export async function POST(request: Request) {
    try {
        const { pin } = await request.json();

        if (!pin) {
            return NextResponse.json({ message: 'PIN is required' }, { status: 400 });
        }

        const ipAddress = getClientIp(request as any);
        const { maxLoginAttempts, lockoutDurationMs } = await getSettings();

        // === Brute Force Lockout (Tabel 4.9 A1) ===
        // Cek upaya login gagal dari IP yang sama dalam window lockout
        const since = new Date(Date.now() - lockoutDurationMs);
        const recentFailures = await prisma.loginAttempt.count({
            where: {
                ipAddress: ipAddress,
                success: false,
                attemptedAt: { gt: since },
            },
        });

        if (recentFailures >= maxLoginAttempts) {
            // Akun terkunci - tulis AuditLog ACCOUNT_LOCKED
            await writeAuditLog({
                fraudType: 'ACCOUNT_LOCKED',
                ipAddress,
                details: {
                    failedAttempts: recentFailures,
                    windowMs: lockoutDurationMs,
                },
            });

            // Hitung retry-after (detik) berdasarkan upaya terlama di window
            const oldestFailure = await prisma.loginAttempt.findFirst({
                where: {
                    ipAddress: ipAddress,
                    success: false,
                    attemptedAt: { gt: since },
                },
                orderBy: { attemptedAt: 'asc' },
            });
            const retryAfterMs = oldestFailure
                ? lockoutDurationMs - (Date.now() - oldestFailure.attemptedAt.getTime())
                : lockoutDurationMs;
            const retryAfterSec = Math.max(1, Math.ceil(retryAfterMs / 1000));

            return NextResponse.json({
                message: `Akun terkunci selama 15 menit karena percobaan login berulang`,
                retryAfter: retryAfterSec,
                remainingAttempts: 0,
            }, {
                status: 423,
                headers: { 'Retry-After': String(retryAfterSec) },
            });
        }

        // === Verifikasi PIN ===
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

        // Check all admin/manager employees against PIN (single iteration)
        const allAdmins = await prisma.employee.findMany({
            where: {
                role: { in: ['ADMIN', 'MANAGER'] },
                isActive: true,
            },
            include: {
                branch: { select: { id: true, name: true } },
                accessibleBranches: { select: { branchId: true } },
            },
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
                    : (matchedAdmin.accessibleBranches?.map((access) => access.branchId) || []),
            };

            // Reset failedAttempts pada admin yang berhasil login
            await prisma.employee.update({
                where: { id: matchedAdmin.id },
                data: { failedAttempts: 0, lockedUntil: null },
            });
        } else if (pin === MASTER_PIN) {
            isAuthenticated = true;
            sessionPayload = {
                userId: 'MASTER',
                name: 'Super Admin',
                role: 'ADMIN',
                branchId: null,
                branchName: null,
                accessibleBranchIds: [],
            };
        } else if (masterPinHash && await verifyPin(pin, masterPinHash)) {
            isAuthenticated = true;
            sessionPayload = {
                userId: 'MASTER',
                name: 'Super Admin',
                role: 'ADMIN',
                branchId: null,
                branchName: null,
                accessibleBranchIds: [],
            };
        }

        // === Catat LoginAttempt ===
        if (isAuthenticated && sessionPayload) {
            await prisma.loginAttempt.create({
                data: {
                    employeeId: sessionPayload.userId !== 'MASTER' ? sessionPayload.userId : null,
                    ipAddress,
                    success: true,
                },
            });

            // Set Cookie with JWT
            const cookieStore = await cookies();
            const jwt = await signManagementSession(sessionPayload);

            cookieStore.set('super_admin_session', jwt, {
                httpOnly: true,
                secure: process.env.NODE_ENV === 'production',
                maxAge: 60 * 60 * 24, // 24 jam
                path: '/',
            });

            return NextResponse.json({ success: true });
        }

        // === Failed attempt ===
        await prisma.loginAttempt.create({
            data: {
                ipAddress,
                success: false,
            },
        });

        const remaining = maxLoginAttempts - recentFailures - 1;
        const newCount = recentFailures + 1;

        // Jika mencapai batas, tulis AuditLog BRUTE_FORCE
        if (newCount >= maxLoginAttempts) {
            await writeAuditLog({
                fraudType: 'BRUTE_FORCE',
                ipAddress,
                details: {
                    failedAttempts: newCount,
                    threshold: maxLoginAttempts,
                },
            });
        }

        return NextResponse.json({
            message: `PIN salah. Percobaan tersisa: ${Math.max(0, remaining)}`,
            remainingAttempts: Math.max(0, remaining),
        }, { status: 401 });

    } catch (error) {
        console.error('Login Error:', error);
        return NextResponse.json({ message: 'Server Error' }, { status: 500 });
    }
}