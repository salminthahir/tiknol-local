import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { getAllowedBranchIds, getManagementSession, isSuperAdmin } from "@/lib/managementSession";

export const runtime = 'nodejs';

// PUT: Update branch
//   - Super Admin (ADMIN): bisa update semua field
//   - Manager (MANAGER): hanya boleh update openingHours untuk branch mereka sendiri
export async function PUT(request: Request, { params }: { params: Promise<{ id: string }> }) {
    try {
        const session = await getManagementSession();
        if (!session) return NextResponse.json({ error: "Unauthorized" }, { status: 401 });

        const { id } = await params;
        const body = await request.json();

        if (!isSuperAdmin(session)) {
            const allowedBranchIds = getAllowedBranchIds(session);
            if (!allowedBranchIds.includes(id)) {
                return NextResponse.json({ error: "Forbidden: Anda hanya dapat mengubah cabang yang Anda kelola" }, { status: 403 });
            }
            if (!body.openingHours || typeof body.openingHours !== 'object') {
                return NextResponse.json({ error: "Manager hanya dapat mengubah jam operasional" }, { status: 403 });
            }
        }

        const updateData: any = {};
        if (isSuperAdmin(session)) {
            updateData.code = body.code;
            updateData.name = body.name;
            updateData.address = body.address;
            updateData.phone = body.phone;
            updateData.latitude = body.latitude;
            updateData.longitude = body.longitude;
            updateData.maxRadius = body.maxRadius;
            updateData.isActive = body.isActive;
        }
        if (body.openingHours !== undefined) {
            updateData.openingHours = body.openingHours ?? null;
        }

        const updatedBranch = await prisma.branch.update({
            where: { id },
            data: updateData,
        });

        return NextResponse.json(updatedBranch);
    } catch (error: any) {
        console.error("Error updating branch:", error);
        return NextResponse.json({ error: "Gagal update branch" }, { status: 500 });
    }
}

// DELETE: Hard delete branch + cascade (employees, attendance, audit logs)
export async function DELETE(request: Request, { params }: { params: Promise<{ id: string }> }) {
    try {
        const session = await getManagementSession();
        if (!session) return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
        if (!isSuperAdmin(session)) return NextResponse.json({ error: "Forbidden: Super Admin only" }, { status: 403 });

        const { id } = await params;

        const existing = await prisma.branch.findUnique({ where: { id } });
        if (!existing) {
            return NextResponse.json({ error: "Cabang tidak ditemukan" }, { status: 404 });
        }

        const result = await prisma.$transaction(async (tx) => {
            const employeeIds = await tx.employee.findMany({
                where: { branchId: id },
                select: { id: true },
            });
            const empIds = employeeIds.map(e => e.id);

            let deletedAttendances = 0;
            let deletedAuditLogs = 0;
            let deletedLoginAttempts = 0;

            // Hapus attendance langsung berdasarkan branchId
            const attByBranch = await tx.attendance.deleteMany({ where: { branchId: id } });
            deletedAttendances += attByBranch.count;

            // Hapus attendance orphan (employee branch ini tapi branchId berbeda)
            if (empIds.length > 0) {
                const attByEmp = await tx.attendance.deleteMany({
                    where: { employeeId: { in: empIds }, branchId: { not: id } },
                });
                deletedAttendances += attByEmp.count;

                const auditEmp = await tx.auditLog.deleteMany({ where: { employeeId: { in: empIds } } });
                deletedAuditLogs += auditEmp.count;

                const login = await tx.loginAttempt.deleteMany({ where: { employeeId: { in: empIds } } });
                deletedLoginAttempts = login.count;
            }

            const accessDel = await tx.employeeAccess.deleteMany({ where: { branchId: id } });
            const deletedEmployeeAccess = accessDel.count;

            const auditBranch = await tx.auditLog.deleteMany({ where: { branchId: id } });
            deletedAuditLogs += auditBranch.count;

            const empDel = await tx.employee.deleteMany({ where: { branchId: id } });
            const deletedEmployees = empDel.count;

            await tx.branch.delete({ where: { id } });

            return {
                deletedEmployees,
                deletedAttendances,
                deletedAuditLogs,
                deletedLoginAttempts,
                deletedEmployeeAccess,
            };
        });

        return NextResponse.json({
            success: true,
            method: "hard",
            message: `Cabang dan ${result.deletedEmployees} karyawan + ${result.deletedAttendances} absensi terkait berhasil dihapus permanen`,
            deleted: result,
        });

    } catch (error: any) {
        console.error("Error deleting branch:", error);
        if (error.code === 'P2003') {
            return NextResponse.json({
                error: "Foreign key constraint violation. Hapus data terkait terlebih dahulu.",
            }, { status: 409 });
        }
        return NextResponse.json({ error: "Gagal hapus branch" }, { status: 500 });
    }
}
