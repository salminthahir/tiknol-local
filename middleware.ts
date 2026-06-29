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

  // 1. Cek Middleware Menu (Existing)
  const { searchParams } = new URL(request.url);
  const orderId = searchParams.get('order_id');

  // Cek apakah user sedang mengakses halaman /menu DAN membawa order_id
  if (request.nextUrl.pathname.startsWith('/menu') && orderId) {
    // LANGSUNG LEMPAR KE HALAMAN TIKET (Server Side Redirect)
    const ticketUrl = new URL(`/ticket/${orderId}`, request.url);
    return NextResponse.redirect(ticketUrl);
  }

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

  // 3. Protect Staff / Admin Routes (POS, Dashboard, AND API)
  // Include /api/admin protection
  if (request.nextUrl.pathname.startsWith('/admin') || request.nextUrl.pathname.startsWith('/api/admin')) {

    const staffToken = request.cookies.get('staff_session')?.value;
    const adminToken = request.cookies.get('super_admin_session')?.value;
    
    let staffSession = null;
    let adminSession = null;
    
    if (staffToken) {
      staffSession = await verifyStaffSession(staffToken);
    }
    
    if (adminToken) {
      adminSession = await verifyManagementSession(adminToken);
    }
    
    const hasValidSession = !!staffSession || !!adminSession;

    // Allow access if user has EITHER staff OR super_admin session
    if (!hasValidSession) {
      // Jika request API -> Return 401 JSON
      if (request.nextUrl.pathname.startsWith('/api/')) {
        return NextResponse.json({ message: 'Unauthorized' }, { status: 401 });
      }
      // Jika request Page -> Redirect Login
      return NextResponse.redirect(new URL('/login', request.url));
    }

    // --- NEW: Branch Access Validation (The "Satpam") ---
    // Only check if specific branch is requested via query param
    const targetBranchId = searchParams.get('branchId');
    if (targetBranchId && staffSession) {
      // 1. Global Access?
      if (staffSession.isGlobalAccess) {
        // Safe to proceed
      }
      // 2. Home Branch?
      else if (staffSession.branchId === targetBranchId) {
        // Safe to proceed
      }
      // 3. Additional Access?
      else if (staffSession.additionalAccess && Array.isArray(staffSession.additionalAccess)) {
        const hasAccess = staffSession.additionalAccess.some((acc: any) => acc.branchId === targetBranchId);
        if (!hasAccess) {
          if (request.nextUrl.pathname.startsWith('/api/')) {
            return NextResponse.json({ error: 'Access Denied to this Branch' }, { status: 403 });
          }
          return NextResponse.redirect(new URL('/unauthorized', request.url));
        }
      }
      else {
        // No matching access found
        if (request.nextUrl.pathname.startsWith('/api/')) {
          return NextResponse.json({ error: 'Access Denied to this Branch' }, { status: 403 });
        }
        return NextResponse.redirect(new URL('/unauthorized', request.url));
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
    '/admin/:path*',
    '/api/admin/:path*', // PROTECT THE API!
    '/api/auth/:path*',  // RATE LIMIT AUTH!
    '/api/attendance/:path*' // RATE LIMIT ATTENDANCE!
  ],
};
