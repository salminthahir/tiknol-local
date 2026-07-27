import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getAllowedBranchIds, getManagementSession, isSuperAdmin } from '@/lib/managementSession';

export async function GET(req: NextRequest) {
    try {
        const session = await getManagementSession();
        if (!session) {
            return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
        }

        const isAdmin = isSuperAdmin(session);
        const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);
        if (!isAdmin && allowedBranchIds.length === 0) {
            return NextResponse.json({ error: 'Unauthorized: No branch access' }, { status: 403 });
        }

        const today = new Date();
        today.setHours(0, 0, 0, 0);
        const tomorrow = new Date(today);
        tomorrow.setDate(tomorrow.getDate() + 1);

        const branchFilter = isAdmin ? {} : { branchId: { in: allowedBranchIds } };

        // === METRIC 1: Active Staff (CLOCK_IN today, no CLOCK_OUT yet) ===
        const todayClockIns = await prisma.attendance.findMany({
            where: { ...branchFilter, type: 'CLOCK_IN', timestamp: { gte: today, lt: tomorrow } },
            select: { employeeId: true, timestamp: true },
        });
        const todayClockOuts = await prisma.attendance.findMany({
            where: { ...branchFilter, type: 'CLOCK_OUT', timestamp: { gte: today, lt: tomorrow } },
            select: { employeeId: true },
        });
        const clockedInIds = new Set(todayClockIns.map(a => a.employeeId));
        const clockedOutIds = new Set(todayClockOuts.map(a => a.employeeId));
        const activeStaffCount = [...clockedInIds].filter(id => !clockedOutIds.has(id)).length;

        // === METRIC 2: Total Staff in scope ===
        const totalStaff = await prisma.employee.count({
            where: { ...branchFilter, isActive: true },
        });

        // === METRIC 3: Total Attendance (today) ===
        const todayAttendanceCount = todayClockIns.length;

        // === METRIC 4: Fraud events today ===
        const todayFraudCount = await prisma.auditLog.count({
            where: { ...branchFilter, timestamp: { gte: today, lt: tomorrow } },
        });

        // === METRIC 5: Unresolved fraud events (across all time) ===
        const unresolvedFraud = await prisma.auditLog.count({
            where: { ...branchFilter, resolved: false },
        });

        // === METRIC 6: Active branches ===
        const activeBranches = await prisma.branch.count({
            where: isAdmin ? { isActive: true } : { isActive: true, id: { in: allowedBranchIds } },
        });

        // === METRIC 7: Hourly attendance distribution (today) ===
        const traffic = Array(24).fill(0);
        todayClockIns.forEach(a => {
            traffic[new Date(a.timestamp).getHours()]++;
        });
        const chartData = [6, 8, 10, 12, 14, 16, 18, 20, 22].map(h => {
            const val = traffic[h] || 0;
            return { time: `${String(h).padStart(2, '0')}:00`, val, isPeak: false };
        });
        const peakVal = Math.max(...chartData.map(d => d.val));
        chartData.forEach(d => { if (d.val === peakVal && peakVal > 0) d.isPeak = true; });

        // === METRIC 8: Locked employees (brute-force) ===
        const lockedEmployees = await prisma.employee.count({
            where: { ...branchFilter, lockedUntil: { gt: new Date() } },
        });

        // === METRIC 9: Suspended employees (device mismatch) ===
        const suspendedEmployees = await prisma.employee.count({
            where: { ...branchFilter, suspendedUntil: { gt: new Date() } },
        });

        return NextResponse.json({
            activeStaff: activeStaffCount,
            totalStaff,
            todayAttendance: todayAttendanceCount,
            todayFraudEvents: todayFraudCount,
            unresolvedFraud,
            activeBranches,
            lockedEmployees,
            suspendedEmployees,
            traffic: chartData,
            systemStatus: {
                lastSync: new Date().toISOString(),
                maintenanceMode: false,
            },
        });
    } catch (error) {
        console.error('Dashboard API Error:', error);
        return NextResponse.json({ error: 'Failed to fetch dashboard data' }, { status: 500 });
    }
}
