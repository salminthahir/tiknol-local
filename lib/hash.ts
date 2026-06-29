import * as bcrypt from 'bcryptjs';

const SALT_ROUNDS = 10;

/**
 * Hash a PIN (or any short string) using bcrypt
 * @param pin - Plain text PIN (e.g., "123456")
 * @returns Hashed PIN string
 */
export async function hashPin(pin: string): Promise<string> {
    return bcrypt.hash(pin, SALT_ROUNDS);
}

/**
 * Verify a PIN against a stored hash
 * @param pin - Plain text PIN from user input
 * @param hash - Stored hash from database
 * @returns Boolean indicating match
 */
export async function verifyPin(pin: string, hash: string): Promise<boolean> {
    if (!pin || !hash) return false;
    return bcrypt.compare(pin, hash);
}

/**
 * Check if a stored PIN value is already hashed (bcrypt format)
 * Used during migration to avoid double-hashing
 * @param pinValue - Value from database
 * @returns Boolean
 */
export function isPinHashed(pinValue: string | null | undefined): boolean {
    if (!pinValue) return false;
    return pinValue.startsWith('$2a$') || pinValue.startsWith('$2b$') || pinValue.startsWith('$2y$');
}
