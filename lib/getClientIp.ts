import { NextRequest } from 'next/server';

/**
 * Ambil IP klien dari request. Memperhitungkan proxy CDN/Vercel via header
 * `x-forwarded-for` atau `x-real-ip`. Fallback ke socket peer addr bila tidak ada.
 * Dipakai oleh audit log & brute-force lockout (Tabel 4.9 A1).
 */
export function getClientIp(request: NextRequest | Request): string | null {
  // NextRequest extends standard Request; both expose headers
  const headers = request.headers;

  const xff = headers.get('x-forwarded-for');
  if (xff) {
    // Ambil IP pertama (paling kiri = origin client asli)
    return xff.split(',')[0].trim();
  }

  const xRealIp = headers.get('x-real-ip');
  if (xRealIp) return xRealIp.trim();

  // Vercel-specific
  const xVercel = headers.get('x-vercel-forwarded-for');
  if (xVercel) return xVercel.split(',')[0].trim();

  return null;
}