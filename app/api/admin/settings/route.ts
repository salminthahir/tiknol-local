import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getManagementSession, isSuperAdmin } from '@/lib/managementSession';

export async function GET() {
    try {
        const session = await getManagementSession();
        if (!session) {
            return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
        }
        if (!isSuperAdmin(session)) {
            return NextResponse.json({ error: 'Forbidden: Super Admin only' }, { status: 403 });
        }

        const settings = await prisma.settings.findFirst();
        return NextResponse.json(settings || {
            adminName: 'Super Admin'
        });
    } catch (error) {
        return NextResponse.json({ error: 'Failed to fetch settings' }, { status: 500 });
    }
}

export async function POST(request: Request) {
    try {
        const session = await getManagementSession();
        if (!session) {
            return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
        }
        if (!isSuperAdmin(session)) {
            return NextResponse.json({ error: 'Forbidden: Super Admin only' }, { status: 403 });
        }

        const body = await request.json();
        const {
            adminName,
        } = body;

        // Upsert mechanism: update if exists, create if not
        const firstSetting = await prisma.settings.findFirst();

        const updateData: any = {};

        // Only include fields that are provided
        if (adminName !== undefined) updateData.adminName = adminName;

        let settings;
        if (firstSetting) {
            settings = await prisma.settings.update({
                where: { id: firstSetting.id },
                data: updateData
            });
        } else {
            settings = await prisma.settings.create({
                data: {
                    adminName: adminName || 'Super Admin',
                }
            });
        }

        return NextResponse.json(settings);
    } catch (error) {
        console.error('Settings API Error:', error);
        return NextResponse.json({ error: 'Failed to update settings' }, { status: 500 });
    }
}
