import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { getAllowedBranchIds, getManagementSession, isSuperAdmin } from "@/lib/managementSession";

export const runtime = 'nodejs';

// GET: List all branches
export async function GET() {
    try {
        const session = await getManagementSession();
        if (!session) {
            return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
        }

        const isAdmin = isSuperAdmin(session);
        const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);
        if (!isAdmin && allowedBranchIds.length === 0) {
            return NextResponse.json({ error: "Unauthorized: No branch access" }, { status: 403 });
        }

        const branches = await prisma.branch.findMany({
            where: isAdmin ? undefined : { id: { in: allowedBranchIds } },
            orderBy: { createdAt: 'desc' }
        });
        return NextResponse.json(branches);
    } catch (error) {
        return NextResponse.json({ error: "Gagal mengambil data branch" }, { status: 500 });
    }
}

// POST: Create new branch (Super Admin only - check middleware or here)
export async function POST(request: Request) {
    try {
        const session = await getManagementSession();
        if (!session) {
            return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
        }

        if (!isSuperAdmin(session)) {
            return NextResponse.json({ error: "Forbidden: Super Admin only" }, { status: 403 });
        }

        const body = await request.json();

        // Basic validation
        if (!body.code || !body.name) {
            return NextResponse.json({ error: "Code and Name are required" }, { status: 400 });
        }

        const newBranch = await prisma.branch.create({
            data: {
                id: `branch_${Date.now()}_${Math.random().toString(36).slice(2, 8)}`,
                code: body.code,
                name: body.name,
                address: body.address,
                phone: body.phone,
                latitude: body.latitude || 0,
                longitude: body.longitude || 0,
                maxRadius: body.maxRadius || 100,
                isActive: body.isActive ?? true,
                openingHours: body.openingHours || null
            }
        });

        return NextResponse.json(newBranch);
    } catch (error: any) {
        console.error("Error creating branch:", error);
        if (error.code === 'P2002') {
            return NextResponse.json({ error: "Branch code already exists" }, { status: 400 });
        }
        return NextResponse.json({ error: "Gagal membuat branch" }, { status: 500 });
    }
}
