import { createClient, type SupabaseClient } from '@supabase/supabase-js';
import { writeFile, mkdir } from 'fs/promises';
import { existsSync } from 'fs';
import path from 'path';

// Pastikan environment variables ini tersedia (terutama SUPABASE_SERVICE_ROLE_KEY di server-side)
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || '';
const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY || '';

if (!supabaseUrl || !supabaseServiceKey) {
    console.warn('⚠️ Missing Supabase URL or Service Role Key in environment variables. Photo upload akan fallback ke local storage.');
}

let client: SupabaseClient | null = null;
let useLocalFallback = false;

function getClient(): SupabaseClient {
    if (client) return client;
    if (!supabaseUrl || !supabaseServiceKey) {
        useLocalFallback = true;
        return {} as SupabaseClient;
    }
    client = createClient(supabaseUrl, supabaseServiceKey, {
        auth: {
            autoRefreshToken: false,
            persistSession: false,
        },
    });
    return client;
}

async function uploadLocal(filename: string, buffer: Buffer): Promise<{ data: { path: string } | null; error: any }> {
    try {
        const uploadDir = path.join(process.cwd(), 'public', 'uploads', 'attendance');
        if (!existsSync(uploadDir)) {
            await mkdir(uploadDir, { recursive: true });
        }
        const filepath = path.join(uploadDir, filename);
        await writeFile(filepath, buffer);
        return { data: { path: `/uploads/attendance/${filename}` }, error: null };
    } catch (err: any) {
        return { data: null, error: { message: err.message || 'Local upload failed' } };
    }
}

function getLocalPublicUrl(filename: string): string {
    return `/uploads/attendance/${filename}`;
}

export const supabaseAdmin = new Proxy({} as SupabaseClient, {
    get(_t, prop) {
        if (prop === 'storage') {
            return {
                from: (bucket: string) => ({
                    upload: async (filename: string, buffer: Buffer | Uint8Array, options?: any) => {
                        if (useLocalFallback) {
                            return uploadLocal(filename, Buffer.from(buffer));
                        }
                        try {
                            const c = getClient();
                            const result = await c.storage.from(bucket).upload(filename, buffer, options);
                            if (result.error && (result.error.message?.includes('fetch') || result.error.message?.includes('network'))) {
                                console.warn('[Supabase] Network error, falling back to local storage');
                                useLocalFallback = true;
                                return uploadLocal(filename, Buffer.from(buffer));
                            }
                            return result;
                        } catch (err: any) {
                            console.warn('[Supabase] Upload exception, falling back to local:', err.message);
                            useLocalFallback = true;
                            return uploadLocal(filename, Buffer.from(buffer));
                        }
                    },
                    getPublicUrl: (filename: string) => {
                        if (useLocalFallback) {
                            return { data: { publicUrl: getLocalPublicUrl(filename) } };
                        }
                        try {
                            const c = getClient();
                            return c.storage.from(bucket).getPublicUrl(filename);
                        } catch {
                            return { data: { publicUrl: getLocalPublicUrl(filename) } };
                        }
                    },
                }),
            };
        }
        const c = getClient();
        const v = (c as any)[prop];
        return typeof v === 'function' ? v.bind(c) : v;
    },
});