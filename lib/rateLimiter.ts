import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';

// In-memory rate limiter (sufficient for skripsi, no Redis needed)
// Structure: { [key: string]: { count: number, resetTime: number } }
const rateLimitMap = new Map<string, { count: number; resetTime: number }>();

// Clean up expired entries every 5 minutes
setInterval(() => {
    const now = Date.now();
    const entries = Array.from(rateLimitMap.entries());
    for (const [key, value] of entries) {
        if (value.resetTime < now) {
            rateLimitMap.delete(key);
        }
    }
}, 5 * 60 * 1000);

export type RateLimitConfig = {
    maxRequests: number;
    windowMs: number;
};

// Default configurations
// NOTE: AUTH_CONFIG sengaja dibuat lebih longgar (30 req/15min) supaya brute-force
// lockout per-akun (DB LoginAttempt + Settings.maxLoginAttempts, Tabel 4.9 A1)
// dapat memicu response 423 "akun terkunci" sebelum IP rate limiter menangkap.
// IP rate limiter tetap berfungsi sebagai anti-DDoS lapisan luarnya.
const AUTH_CONFIG: RateLimitConfig = { maxRequests: 30, windowMs: 15 * 60 * 1000 };     // 30 req / 15 min (anti-DDoS luarnya)
const ATTENDANCE_CONFIG: RateLimitConfig = { maxRequests: 30, windowMs: 15 * 60 * 1000 }; // 30 req / 15 min
const ADMIN_CONFIG: RateLimitConfig = { maxRequests: 100, windowMs: 15 * 60 * 1000 };     // 100 req / 15 min
const DEFAULT_CONFIG: RateLimitConfig = { maxRequests: 200, windowMs: 15 * 60 * 1000 };   // 200 req / 15 min

function getClientIP(request: NextRequest): string {
    // Try X-Forwarded-For first (for production/proxy)
    const forwarded = request.headers.get('x-forwarded-for');
    if (forwarded) {
        return forwarded.split(',')[0].trim();
    }
    // Fallback to direct IP (NextRequest might not expose ip in all versions)
    const directIp = (request as any).ip;
    return directIp || '127.0.0.1';
}

function getConfig(pathname: string): RateLimitConfig {
    if (pathname.startsWith('/api/auth')) {
        return AUTH_CONFIG;
    }
    if (pathname.startsWith('/api/attendance')) {
        return ATTENDANCE_CONFIG;
    }
    if (pathname.startsWith('/api/admin')) {
        return ADMIN_CONFIG;
    }
    return DEFAULT_CONFIG;
}

function getRateLimitKey(request: NextRequest): string {
    const ip = getClientIP(request);
    const pathname = request.nextUrl.pathname;
    return `${ip}:${pathname}`;
}

/**
 * Check if a request is rate limited
 * @returns { isLimited: boolean, retryAfter: number, remaining: number }
 */
export function checkRateLimit(request: NextRequest): { isLimited: boolean; retryAfter: number; remaining: number } {
    const key = getRateLimitKey(request);
    const config = getConfig(request.nextUrl.pathname);
    const now = Date.now();
    
    const record = rateLimitMap.get(key);
    
    if (!record || record.resetTime < now) {
        // New window
        rateLimitMap.set(key, {
            count: 1,
            resetTime: now + config.windowMs
        });
        return {
            isLimited: false,
            retryAfter: 0,
            remaining: config.maxRequests - 1
        };
    }
    
    // Existing window
    if (record.count >= config.maxRequests) {
        const retryAfter = Math.ceil((record.resetTime - now) / 1000);
        return {
            isLimited: true,
            retryAfter,
            remaining: 0
        };
    }
    
    record.count += 1;
    rateLimitMap.set(key, record);
    
    return {
        isLimited: false,
        retryAfter: 0,
        remaining: config.maxRequests - record.count
    };
}

/**
 * Create a rate limit response
 */
export function createRateLimitResponse(retryAfter: number): NextResponse {
    return NextResponse.json(
        {
            error: 'Too many requests',
            message: 'Rate limit exceeded. Please try again later.',
            retryAfter
        },
        {
            status: 429,
            headers: {
                'Retry-After': String(retryAfter),
                'X-RateLimit-Limit': '5',
                'X-RateLimit-Window': '900'
            }
        }
    );
}

/**
 * Middleware-compatible rate limit check
 * Returns NextResponse if limited, null if allowed
 */
export function middlewareRateLimit(request: NextRequest): NextResponse | null {
    const result = checkRateLimit(request);
    
    if (result.isLimited) {
        return createRateLimitResponse(result.retryAfter);
    }
    
    return null;
}

/**
 * Get rate limit info for headers (optional, for debugging)
 */
export function getRateLimitInfo(request: NextRequest): {
    limit: number;
    remaining: number;
    resetTime: number;
} {
    const key = getRateLimitKey(request);
    const config = getConfig(request.nextUrl.pathname);
    const record = rateLimitMap.get(key);
    
    if (!record) {
        return {
            limit: config.maxRequests,
            remaining: config.maxRequests,
            resetTime: Date.now() + config.windowMs
        };
    }
    
    return {
        limit: config.maxRequests,
        remaining: Math.max(0, config.maxRequests - record.count),
        resetTime: record.resetTime
    };
}
