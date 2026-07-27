import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getAllowedBranchIds, getManagementSession, isSuperAdmin } from '@/lib/managementSession';

export async function GET(request: Request) {
    const session = await getManagementSession();
    if (!session) {
        return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const isAdmin = isSuperAdmin(session);
    const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);
    if (!isAdmin && allowedBranchIds.length === 0) {
        return NextResponse.json({ error: 'Unauthorized: No branch access' }, { status: 403 });
    }

    const { searchParams } = new URL(request.url);
    const dateStr = searchParams.get('date');
    const startDateStr = searchParams.get('startDate');
    const endDateStr = searchParams.get('endDate');
    const branchId = searchParams.get('branchId');

    let startOfDay: Date;
    let endOfDay: Date;

    if (startDateStr && endDateStr) {
        startOfDay = new Date(startDateStr);
        startOfDay.setHours(0, 0, 0, 0);
        endOfDay = new Date(endDateStr);
        endOfDay.setHours(23, 59, 59, 999);
    } else if (dateStr) {
        startOfDay = new Date(dateStr);
        startOfDay.setHours(0, 0, 0, 0);
        endOfDay = new Date(dateStr);
        endOfDay.setHours(23, 59, 59, 999);
    } else {
        return NextResponse.json({ error: 'date or startDate+endDate is required' }, { status: 400 });
    }

    try {
        const whereClause: any = {
            timestamp: {
                gte: startOfDay,
                lte: endOfDay
            }
        };

        if (isAdmin) {
            if (branchId && branchId !== 'ALL') {
                whereClause.branchId = branchId;
            }
        } else {
            if (branchId && branchId !== 'ALL' && allowedBranchIds.includes(branchId)) {
                whereClause.branchId = branchId;
            } else {
                whereClause.branchId = { in: allowedBranchIds };
            }
        }

        const attendances = await prisma.attendance.findMany({
            where: whereClause,
            include: {
                employee: {
                    select: { name: true, role: true, id: true, branchId: true, branch: { select: { name: true, code: true } } }
                }
            },
            orderBy: {
                timestamp: 'desc'
            }
        });

        return NextResponse.json(attendances);
    } catch (error) {
        console.error('Attendance fetch error:', error);
        return NextResponse.json({ error: 'Failed to fetch attendance' }, { status: 500 });
    }
}
