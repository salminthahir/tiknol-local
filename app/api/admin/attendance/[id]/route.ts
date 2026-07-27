import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getManagementSession, isSuperAdmin, getAllowedBranchIds } from '@/lib/managementSession';

/**
 * PATCH /api/admin/attendance/[id]
 *
 * Memenuhi kebutuhan fungsional koreksi absensi (enum AttendanceStatus.PENDING/CORRECTED/REJECTED).
 * Hanya admin/super-admin yang dapat mengoreksi. Admin hanya bisa koreksi record di cabang yang
 * dikelolanya. Super admin dapat koreksi semua record.
 *
 * Body: { status: 'PENDING'|'APPROVED'|'REJECTED'|'CORRECTED', notes?: string }
 */
export async function PATCH(
    request: Request,
    { params }: { params: Promise<{ id: string }> }
) {
    try {
        const { id } = await params;
        const session = await getManagementSession();
        if (!session) {
            return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
        }

        const body = await request.json();
        const { status, notes } = body;

        if (!['PENDING', 'APPROVED', 'REJECTED', 'CORRECTED'].includes(status)) {
            return NextResponse.json({ error: 'Invalid status' }, { status: 400 });
        }

        // Ambil record untuk verifikasi scope cabang
        const record = await prisma.attendance.findUnique({
            where: { id },
            select: { branchId: true, employeeId: true },
        });

        if (!record) {
            return NextResponse.json({ error: 'Record not found' }, { status: 404 });
        }

        // Cek scope: super admin semua, admin hanya cabang yang dikelola
        if (!isSuperAdmin(session)) {
            const allowedBranchIds = getAllowedBranchIds(session);
            if (!allowedBranchIds.includes(record.branchId)) {
                return NextResponse.json({ error: 'Forbidden: di luar cakupan cabang Anda' }, { status: 403 });
            }
        }

        const updated = await prisma.attendance.update({
            where: { id },
            data: {
                status,
                notes: notes ?? undefined,
            },
        });

        // Update AuditLog resolution bila ada yang belum resolved
        await prisma.auditLog.updateMany({
            where: {
                attendanceId: id,
                resolved: false,
            },
            data: {
                resolved: true,
                resolvedAt: new Date(),
                resolvedBy: session.userId ?? null,
                resolutionNotes: notes ?? undefined,
            },
        }).catch(err => console.error('[AuditLog] resolve update gagal:', err));

        return NextResponse.json({ success: true, attendance: updated });
    } catch (error) {
        console.error('Attendance PATCH error:', error);
        return NextResponse.json({ error: 'Failed to update attendance' }, { status: 500 });
    }
}