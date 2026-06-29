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
    const dateStr = searchParams.get('date'); // YYYY-MM-DD

    if (!dateStr) {
        return NextResponse.json({ error: 'Date is required' }, { status: 400 });
    }

    const startOfDay = new Date(dateStr);
    startOfDay.setHours(0, 0, 0, 0);

    const endOfDay = new Date(dateStr);
    endOfDay.setHours(23, 59, 59, 999);

    try {
        const whereClause: any = {
            timestamp: {
                gte: startOfDay,
                lte: endOfDay
            }
        };

        if (!isAdmin) {
            whereClause.branchId = { in: allowedBranchIds };
        }

        const attendances = await prisma.attendance.findMany({
            where: whereClause,
            include: {
                employee: {
                    select: { name: true, role: true }
                }
            },
            orderBy: {
                timestamp: 'desc'
            }
        });

        return NextResponse.json(attendances);
    } catch (error) {
        return NextResponse.json({ error: 'Failed to fetch attendance' }, { status: 500 });
    }
}
