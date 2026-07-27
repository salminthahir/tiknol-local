import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getManagementSession } from '@/lib/managementSession';

/**
 * GET /api/admin/audit-stats
 *
 * Menghitung metrik Detection Rate & False Positive Rate (Bab 3.6).
 *   Detection Rate = fraud terdeteksi / total fraud dijalankan (diuji via test script)
 *   Per FraudType membantu pengujian FT-01..FT-05.
 */
export async function GET(request: Request) {
    const session = await getManagementSession();
    if (!session) {
        return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { searchParams } = new URL(request.url);
    const sinceStr = searchParams.get('since'); // ISO date
    const since = sinceStr ? new Date(sinceStr) : new Date(Date.now() - 24 * 60 * 60 * 1000);

    const byType = await prisma.auditLog.groupBy({
        by: ['fraudType'],
        where: { timestamp: { gte: since } },
        _count: { fraudType: true },
    });

    const totalFraud = byType.reduce((sum, r) => sum + r._count.fraudType, 0);

    const resolved = await prisma.auditLog.count({
        where: { timestamp: { gte: since }, resolved: true },
    });

    // Pending attendances (false positive proxy - absensi sah yang ditolak/PENDING)
    const pendingAttendance = await prisma.attendance.count({
        where: { status: 'PENDING', timestamp: { gte: since } },
    });

    const rejectedAttendance = await prisma.attendance.count({
        where: { status: 'REJECTED', timestamp: { gte: since } },
    });

    return NextResponse.json({
        since: since.toISOString(),
        byType: byType.reduce((acc, r) => {
            acc[r.fraudType] = r._count.fraudType;
            return acc;
        }, {} as Record<string, number>),
        totalFraudDetected: totalFraud,
        resolvedCount: resolved,
        pendingAttendanceCount: pendingAttendance,
        rejectedAttendanceCount: rejectedAttendance,
    });
}