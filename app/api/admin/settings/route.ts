import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getManagementSession, isSuperAdmin } from '@/lib/managementSession';

async function defaultSettings() {
    return {
        adminName: 'Super Admin',
        defaultGeofenceRadius: 100,
        gpsAccuracyThreshold: 50,
        rejectMockLocation: true,
        maxPhotoBytes: 524288,
        maintenanceMode: false,
        maxLoginAttempts: 5,
        lockoutDurationMs: 15 * 60 * 1000,
        maxDeviceMismatches: 3,
        mismatchWindowMs: 24 * 60 * 60 * 1000,
        mismatchSuspendMs: 60 * 60 * 1000,
        nonceDisabled: false,
    };
}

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
        return NextResponse.json(settings || await defaultSettings());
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
            defaultGeofenceRadius,
            gpsAccuracyThreshold,
            rejectMockLocation,
            maxPhotoBytes,
            maintenanceMode,
            maxLoginAttempts,
            lockoutDurationMs,
            maxDeviceMismatches,
            mismatchWindowMs,
            mismatchSuspendMs,
            nonceDisabled,
        } = body;

        const firstSetting = await prisma.settings.findFirst();

        const updateData: any = {};
        if (adminName !== undefined) updateData.adminName = adminName;
        if (defaultGeofenceRadius !== undefined) updateData.defaultGeofenceRadius = defaultGeofenceRadius;
        if (gpsAccuracyThreshold !== undefined) updateData.gpsAccuracyThreshold = gpsAccuracyThreshold;
        if (rejectMockLocation !== undefined) updateData.rejectMockLocation = rejectMockLocation;
        if (maxPhotoBytes !== undefined) updateData.maxPhotoBytes = maxPhotoBytes;
        if (maintenanceMode !== undefined) updateData.maintenanceMode = maintenanceMode;
        if (maxLoginAttempts !== undefined) updateData.maxLoginAttempts = maxLoginAttempts;
        if (lockoutDurationMs !== undefined) updateData.lockoutDurationMs = lockoutDurationMs;
        if (maxDeviceMismatches !== undefined) updateData.maxDeviceMismatches = maxDeviceMismatches;
        if (mismatchWindowMs !== undefined) updateData.mismatchWindowMs = mismatchWindowMs;
        if (mismatchSuspendMs !== undefined) updateData.mismatchSuspendMs = mismatchSuspendMs;
        if (nonceDisabled !== undefined) updateData.nonceDisabled = nonceDisabled;

        let settings;
        if (firstSetting) {
            settings = await prisma.settings.update({
                where: { id: firstSetting.id },
                data: updateData,
            });
        } else {
            // Create with provided fields + defaults for the rest
            const def = await defaultSettings();
            settings = await prisma.settings.create({
                data: { ...def, ...updateData },
            });
        }

        return NextResponse.json(settings);
    } catch (error) {
        console.error('Settings API Error:', error);
        return NextResponse.json({ error: 'Failed to update settings' }, { status: 500 });
    }
}