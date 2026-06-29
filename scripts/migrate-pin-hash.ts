/**
 * Migration Script: Hash Existing Plaintext PINs
 * 
 * This script runs ONCE to migrate all existing plaintext PINs
 * to bcrypt-hashed format. It checks if a PIN is already hashed
 * and skips those records.
 * 
 * Run with: npx ts-node scripts/migrate-pin-hash.ts
 * Or: npx tsx scripts/migrate-pin-hash.ts
 */

import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();
const SALT_ROUNDS = 10;

function isAlreadyHashed(pin: string | null): boolean {
    if (!pin) return false;
    return pin.startsWith('$2a$') || pin.startsWith('$2b$') || pin.startsWith('$2y$');
}

async function main() {
    console.log('🔐 Starting PIN migration...\n');

    try {
        // 1. Fetch all employees with PINs
        const employees = await prisma.employee.findMany({
            where: {
                pin: { not: null }
            },
            select: {
                id: true,
                name: true,
                pin: true,
                role: true
            }
        });

        console.log(`📊 Found ${employees.length} employees with PINs\n`);

        let migrated = 0;
        let skipped = 0;
        let failed = 0;

        for (const employee of employees) {
            const { id, name, pin, role } = employee;

            if (!pin) {
                console.log(`⏭️  ${id} (${name}): No PIN to migrate`);
                continue;
            }

            if (isAlreadyHashed(pin)) {
                console.log(`✅ ${id} (${name}): Already hashed — skipping`);
                skipped++;
                continue;
            }

            try {
                const hashed = await bcrypt.hash(pin, SALT_ROUNDS);
                
                await prisma.employee.update({
                    where: { id },
                    data: { pin: hashed }
                });

                console.log(`🔒 ${id} (${name}): ${role} — PIN hashed successfully`);
                migrated++;
            } catch (error) {
                console.error(`❌ ${id} (${name}): Failed to hash PIN`, error);
                failed++;
            }
        }

        console.log('\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        console.log('📋 Migration Summary:');
        console.log(`   ✅ Migrated: ${migrated}`);
        console.log(`   ⏭️  Skipped: ${skipped}`);
        console.log(`   ❌ Failed: ${failed}`);
        console.log(`   📊 Total: ${employees.length}`);
        console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');

        // 2. Handle MASTER PIN (optional)
        const masterPin = process.env.SUPER_ADMIN_PIN || '000000';
        if (masterPin && !isAlreadyHashed(masterPin)) {
            console.log('⚠️  Note: MASTER_PIN in .env is still plaintext.');
            console.log('   Consider adding MASTER_PIN_HASH to .env for production.');
            console.log('   Run the following to generate hash:\n');
            console.log(`   node -e "require('bcryptjs').hash('${masterPin}', 10).then(h => console.log(h))"\n`);
        }

        console.log('✨ Migration complete!\n');

    } catch (error) {
        console.error('💥 Migration failed:', error);
        process.exit(1);
    } finally {
        await prisma.$disconnect();
    }
}

main();
