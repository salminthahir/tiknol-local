import { prisma } from '@/lib/prisma';
import type { FraudType } from '@prisma/client';

/**
 * Helper untuk menulis AuditLog.
 * AuditLog adalah basis perhitungan Detection Rate (§3.6) -
 * fraud yang berhasil dideteksi / total fraud dijalankan.
 */
export interface WriteAuditParams {
  employeeId?: string | null;
  branchId?: string | null;
  attendanceId?: string | null;
  fraudType: FraudType;
  details?: Record<string, unknown> | null;
  ipAddress?: string | null;
}

export async function writeAuditLog(params: WriteAuditParams) {
  try {
    const log = await prisma.auditLog.create({
      data: {
        employeeId: params.employeeId ?? null,
        branchId: params.branchId ?? null,
        attendanceId: params.attendanceId ?? null,
        fraudType: params.fraudType,
        details: (params.details ?? null) as any,
        ipAddress: params.ipAddress ?? null,
      },
    });

    // Bump lastFraudAt di Employee bila ada
    if (params.employeeId) {
      await prisma.employee.update({
        where: { id: params.employeeId },
        data: { lastFraudAt: new Date() },
      }).catch(() => { /* toleran: employee mungkin sudah dihapus */ });
    }

    return log;
  } catch (err) {
    // Audit log failure TIDAK boleh menggagalkan alur absensi utama - tetap log ke console
    console.error('[AuditLog] Gagal menulis audit log:', err);
    return null;
  }
}