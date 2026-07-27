// middleware.ts
import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';
import { middlewareRateLimit } from '@/lib/rateLimiter';
import { verifyStaffSession, verifyManagementSession } from '@/lib/session';

export async function middleware(request: NextRequest) {
  // 0. RATE LIMITING CHECK (Apply to all API routes first)
  if (request.nextUrl.pathname.startsWith('/api/')) {
    const rateLimitResponse = middlewareRateLimit(request);
    if (rateLimitResponse) {
      return rateLimitResponse;
    }
  }

  const { searchParams } = new URL(request.url);

  // 2. Protect Super Admin Routes
  if (request.nextUrl.pathname.startsWith('/super-admin')) {
    const isLoginPage = request.nextUrl.pathname === '/super-admin/login';
    const hasSession = request.cookies.has('super_admin_session');

    if (!hasSession && !isLoginPage) {
      return NextResponse.redirect(new URL('/super-admin/login', request.url));
    }

    if (hasSession && isLoginPage) {
      // Verify JWT is valid before redirecting
      const token = request.cookies.get('super_admin_session')?.value;
      if (token) {
        const session = await verifyManagementSession(token);
        if (session) {
          return NextResponse.redirect(new URL('/super-admin/dashboard', request.url));
        }
      }
      // Invalid token, let them stay on login page
    }
  }

// 3. Protect Management API Routes (/api/admin/*)
  if (request.nextUrl.pathname.startsWith('/api/admin')) {
    const adminToken = request.cookies.get('super_admin_session')?.value;
    const adminSession = adminToken ? await verifyManagementSession(adminToken) : null;
    const staffToken = request.cookies.get('staff_session')?.value;
    const staffSession = staffToken ? await verifyStaffSession(staffToken) : null;

    if (!adminSession && !staffSession) {
      return NextResponse.json({ message: 'Unauthorized' }, { status: 401 });
    }

    // Branch Access Validation (staff session only; super-admin bypasses via accessibleBranchIds)
    const targetBranchId = searchParams.get('branchId');
    if (targetBranchId && staffSession && !adminSession) {
      if (staffSession.isGlobalAccess) {
        // global access
      } else if (staffSession.branchId === targetBranchId) {
        // home branch
      } else if (Array.isArray(staffSession.additionalAccess) && staffSession.additionalAccess.some((acc: any) => acc.branchId === targetBranchId)) {
        // additional access
      } else {
        return NextResponse.json({ error: 'Access Denied to this Branch' }, { status: 403 });
      }
    }
  }

  return NextResponse.next();
}

// Tentukan middleware ini aktif di mana saja
export const config = {
  matcher: [
    '/menu',
    '/super-admin/:path*',
    '/api/admin/:path*', // PROTECT MANAGEMENT API
    '/api/auth/:path*',  // RATE LIMIT AUTH
    '/api/attendance/:path*' // RATE LIMIT ATTENDANCE
  ],
};
