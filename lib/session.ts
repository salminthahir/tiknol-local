import { SignJWT, jwtVerify } from 'jose';

// Use SESSION_SECRET from env, or fallback to a combination of existing keys
const SESSION_SECRET = process.env.SESSION_SECRET || process.env.MIDTRANS_SERVER_KEY || 'titiknol-reserve-fallback-secret-key-2026';

// Convert to Uint8Array for jose
const getSecretKey = () => {
    const encoder = new TextEncoder();
    return encoder.encode(SESSION_SECRET);
};

const SECRET_KEY = getSecretKey();

export type StaffSessionPayload = {
    userId: string;
    name: string;
    role: string;
    isStaff: true;
    branchId: string;
    branchName: string;
    isGlobalAccess: boolean;
    additionalAccess: Array<{ branchId: string; branchName: string }>;
};

export type ManagementSessionPayload = {
    userId?: string;
    name?: string;
    role: 'ADMIN' | 'MANAGER';
    branchId?: string | null;
    branchName?: string | null;
    accessibleBranchIds: string[];
};

/**
 * Sign a staff session into a JWT
 * @param payload - Staff session data
 * @returns JWT string
 */
export async function signStaffSession(payload: StaffSessionPayload): Promise<string> {
    return new SignJWT({ ...payload, type: 'staff' })
        .setProtectedHeader({ alg: 'HS256' })
        .setIssuedAt()
        .setExpirationTime('24h')
        .setAudience('titiknol-reserve')
        .setIssuer('titiknol-auth')
        .sign(SECRET_KEY);
}

/**
 * Sign a management session into a JWT
 * @param payload - Management session data
 * @returns JWT string
 */
export async function signManagementSession(payload: ManagementSessionPayload): Promise<string> {
    return new SignJWT({ ...payload, type: 'management' })
        .setProtectedHeader({ alg: 'HS256' })
        .setIssuedAt()
        .setExpirationTime('24h')
        .setAudience('titiknol-reserve')
        .setIssuer('titiknol-auth')
        .sign(SECRET_KEY);
}

/**
 * Verify a staff session JWT
 * @param token - JWT string from cookie
 * @returns StaffSessionPayload or null
 */
export async function verifyStaffSession(token: string): Promise<StaffSessionPayload | null> {
    try {
        const { payload } = await jwtVerify(token, SECRET_KEY, {
            clockTolerance: 60,
            audience: 'titiknol-reserve',
            issuer: 'titiknol-auth',
        });
        
        if (payload.type !== 'staff') return null;
        
        return payload as unknown as StaffSessionPayload;
    } catch (error) {
        console.error('Staff session verification failed:', error);
        return null;
    }
}

/**
 * Verify a management session JWT
 * @param token - JWT string from cookie
 * @returns ManagementSessionPayload or null
 */
export async function verifyManagementSession(token: string): Promise<ManagementSessionPayload | null> {
    try {
        const { payload } = await jwtVerify(token, SECRET_KEY, {
            clockTolerance: 60,
            audience: 'titiknol-reserve',
            issuer: 'titiknol-auth',
        });
        
        if (payload.type !== 'management') return null;
        
        const role = payload.role === 'ADMIN' || payload.role === 'MANAGER' ? payload.role : null;
        if (!role) return null;
        
        return {
            userId: payload.userId as string | undefined,
            name: payload.name as string | undefined,
            role,
            branchId: (payload.branchId as string | undefined) ?? null,
            branchName: (payload.branchName as string | undefined) ?? null,
            accessibleBranchIds: Array.isArray(payload.accessibleBranchIds)
                ? (payload.accessibleBranchIds as string[]).filter(Boolean)
                : []
        };
    } catch (error) {
        console.error('Management session verification failed:', error);
        return null;
    }
}

/**
 * Decode a JWT without verifying (for middleware quick checks)
 * Returns null if invalid format
 */
export function decodeSession(token: string): { type: string } | null {
    try {
        const parts = token.split('.');
        if (parts.length !== 3) return null;
        const payload = JSON.parse(atob(parts[1]));
        return payload;
    } catch {
        return null;
    }
}
