import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
    console.log('🔍 Verifying attendance system data...');

    try {
        const headOffice = await prisma.branch.findUnique({
            where: { code: 'HQ' }
        });

        if (!headOffice) {
            console.error('❌ Head Office branch NOT found!');
            return;
        }
        console.log('✅ Head Office found:', headOffice.id);

        const counts = {
            employees: await prisma.employee.count({ where: { branchId: headOffice.id } }),
            attendances: await prisma.attendance.count({ where: { branchId: headOffice.id } }),
            auditLogs: await prisma.auditLog.count({ where: { branchId: headOffice.id } }),
            employeeAccess: await prisma.employeeAccess.count({ where: { branchId: headOffice.id } })
        };

        console.log('📊 Branch Stats (in Head Office):');
        console.log('   Employees:      ', counts.employees);
        console.log('   Attendances:    ', counts.attendances);
        console.log('   AuditLogs:      ', counts.auditLogs);
        console.log('   EmployeeAccess: ', counts.employeeAccess);

        if (counts.employees > 0) {
            console.log('✅ Attendance system data is intact.');
        } else {
            console.log('⚠️  No employees in HQ branch (Check seed).');
        }

    } catch (e: any) {
        console.error('❌ Verification failed:', e.message);
    } finally {
        await prisma.$disconnect();
    }
}

main();
