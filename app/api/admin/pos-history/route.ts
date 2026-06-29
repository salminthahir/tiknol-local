import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { cookies } from "next/headers";
import { getAllowedBranchIds, getManagementSession, isSuperAdmin } from "@/lib/managementSession";

export const runtime = 'nodejs';

export async function GET(request: Request) {
  try {
    const cookieStore = await cookies();
    const staffSession = cookieStore.get('staff_session');
    const managementSession = staffSession ? null : await getManagementSession();

    const { searchParams } = new URL(request.url);
    const queryBranchId = searchParams.get('branchId');
    let branchFilter: any = {};

    // 1. Prioritize Staff Session
    if (staffSession) {
      const session = JSON.parse(staffSession.value);

      if (session.isGlobalAccess) {
        if (queryBranchId) {
          branchFilter = { branchId: queryBranchId };
        }
      } else {
        if (!session.branchId) {
          return NextResponse.json({ error: "Unauthorized: No branch context" }, { status: 403 });
        }
        branchFilter = { branchId: session.branchId };
      }
    }
    // 2. Fallback to Super Admin
    else if (managementSession) {
      if (isSuperAdmin(managementSession)) {
        if (queryBranchId) {
          branchFilter = { branchId: queryBranchId };
        }
      } else {
        const allowedBranchIds = getAllowedBranchIds(managementSession);
        if (allowedBranchIds.length === 0) {
          return NextResponse.json({ error: "Unauthorized: No branch access" }, { status: 403 });
        }
        if (queryBranchId) {
          if (!allowedBranchIds.includes(queryBranchId)) {
            return NextResponse.json({ error: "Access denied to this branch" }, { status: 403 });
          }
          branchFilter = { branchId: queryBranchId };
        } else {
          branchFilter = { branchId: { in: allowedBranchIds } };
        }
      }
    }
    // 3. Unauthorized
    else {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const orders = await prisma.order.findMany({
      where: {
        orderSource: "CASHIER_POS",
        ...branchFilter // Staff hanya lihat branch-nya, Super Admin lihat semua
      },
      include: {
        voucher: true,
        branch: {
          select: { name: true, code: true }
        }
      },
      orderBy: {
        createdAt: 'desc'
      }
    });

    return NextResponse.json(orders);
  } catch (error) {
    console.error("Gagal mengambil riwayat POS:", error);
    return NextResponse.json({ error: "Gagal mengambil data riwayat POS" }, { status: 500 });
  }
}
