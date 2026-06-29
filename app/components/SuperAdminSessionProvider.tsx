'use client';

import { createContext, useContext, useEffect, useState } from 'react';

export type SuperAdminSession = {
    authenticated: true;
    role: 'ADMIN' | 'MANAGER';
    userId?: string;
    name?: string;
    branchId?: string | null;
    branchName?: string | null;
    accessibleBranchIds?: string[];
};

type SessionContextValue = {
    session: SuperAdminSession | null;
    loading: boolean;
};

const SuperAdminSessionContext = createContext<SessionContextValue>({
    session: null,
    loading: true
});

export function SuperAdminSessionProvider({ children }: { children: React.ReactNode }) {
    const [session, setSession] = useState<SuperAdminSession | null>(null);
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        let isMounted = true;

        const loadSession = async () => {
            try {
                const res = await fetch('/api/auth/super-admin/me', {
                    method: 'GET',
                    credentials: 'include', // Always include cookies
                    headers: {
                        'Cache-Control': 'no-cache, no-store, must-revalidate',
                        'Pragma': 'no-cache',
                        'Expires': '0'
                    }
                });
                if (!isMounted) return;
                if (res.ok) {
                    const data = await res.json();
                    console.log('[SessionProvider] Loaded session:', data.name, '(' + data.role + ')');
                    setSession(data);
                } else {
                    setSession(null);
                }
            } catch (error) {
                console.error('[SessionProvider] Error loading session:', error);
                if (isMounted) {
                    setSession(null);
                }
            } finally {
                if (isMounted) setLoading(false);
            }
        };

        loadSession();

        return () => {
            isMounted = false;
        };
    }, []);

    return (
        <SuperAdminSessionContext.Provider value={{ session, loading }}>
            {children}
        </SuperAdminSessionContext.Provider>
    );
}

export function useSuperAdminSession() {
    return useContext(SuperAdminSessionContext);
}
