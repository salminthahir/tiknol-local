import { NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getAllowedBranchIds, getManagementSession, isSuperAdmin } from '@/lib/managementSession';
import { hashPin } from '@/lib/hash';

// GET: List all employees
export async function GET(request: Request) {
  const session = await getManagementSession();
  if (!session) {
    return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  }

  const isAdmin = isSuperAdmin(session);
  const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);
  if (!isAdmin && allowedBranchIds.length === 0) {
    return NextResponse.json({ error: 'Unauthorized: No branch access' }, { status: 403 });
  }

  const { searchParams } = new URL(request.url);
  const branchId = searchParams.get('branchId');

  console.log('API /api/admin/employees hit', branchId ? `Filter: ${branchId}` : 'All');

  try {
    if (!prisma.employee) {
      throw new Error('Prisma Client not initialized');
    }

    const where: any = {};
    if (isAdmin) {
      if (branchId) {
        where.branchId = branchId;
      }
    } else {
      if (branchId) {
        if (!allowedBranchIds.includes(branchId)) {
          return NextResponse.json({ error: 'Access denied to this branch' }, { status: 403 });
        }
        where.branchId = branchId;
      } else {
        where.branchId = { in: allowedBranchIds };
      }
      where.role = { not: 'ADMIN' };
    }

    const employees = await prisma.employee.findMany({
      where,
      orderBy: { name: 'asc' },
      include: {
        branch: { select: { id: true, name: true, code: true } }, // Include Home Branch info
        accessibleBranches: {
          include: { branch: { select: { id: true, name: true } } }
        },
        _count: {
          select: { attendances: true }
        }
      }
    });

    return NextResponse.json(employees);
  } catch (error: any) {
    console.error('API Error:', error);
    return NextResponse.json({
      error: 'Failed to fetch employees',
      details: error?.message
    }, { status: 500 });
  }
}

// POST: Create a new employee
export async function POST(request: Request) {
  const session = await getManagementSession();
  if (!session) {
    return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  }

  const isAdmin = isSuperAdmin(session);
  const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);

  try {
    const body = await request.json();
    const { name, whatsapp, pin, role, branchId, isGlobalAccess, accessibleBranchIds } = body;

    if (!isAdmin) {
      if (role === 'ADMIN') {
        return NextResponse.json({ error: 'Forbidden: Super Admin role is restricted' }, { status: 403 });
      }
      if (!branchId || !allowedBranchIds.includes(branchId)) {
        return NextResponse.json({ error: 'Access denied to this branch' }, { status: 403 });
      }
      if (isGlobalAccess || (Array.isArray(accessibleBranchIds) && accessibleBranchIds.length > 0)) {
        return NextResponse.json({ error: 'Forbidden: Access control is super admin only' }, { status: 403 });
      }
    }

    if (!branchId) {
      return NextResponse.json({ error: 'Home Branch is required' }, { status: 400 });
    }

    // 0. Validate Branch Exists
    const branchExists = await prisma.branch.findUnique({ where: { id: branchId } });
    if (!branchExists) {
      return NextResponse.json({ error: 'Invalid Home Branch ID' }, { status: 400 });
    }

    // 1. Hash PIN outside retry loop (result is same each retry)
    const hashedPin = pin ? await hashPin(pin) : null;

    // 2. Generate Sequential ID with retry for race conditions
    let newEmployee;
    let retries = 0;
    const MAX_RETRIES = 5;

    while (retries < MAX_RETRIES) {
      retries++;

      // Fetch all EMP- IDs and find max numeric value
      // (in-memory sort avoids lexicographic ordering issue with cross-digit-boundary)
      const allEmployees = await prisma.employee.findMany({
        where: { id: { startsWith: 'EMP-' } },
        select: { id: true }
      });

      const maxNumber = allEmployees.reduce((max, emp) => {
        const num = parseInt(emp.id.replace('EMP-', ''));
        return isNaN(num) ? max : Math.max(max, num);
      }, 0);

      const newId = maxNumber === 0
        ? 'EMP-001'
        : `EMP-${String(maxNumber + 1).padStart(3, '0')}`;

      try {
        // 3. Create Employee with Branch Access
        newEmployee = await prisma.employee.create({
          data: {
            id: newId,
            name,
            whatsapp,
            pin: hashedPin,
            role: role || 'STAFF',
            branchId,
            isGlobalAccess: isGlobalAccess || false,
            accessibleBranches: {
              create: accessibleBranchIds?.map((bid: string) => ({ branchId: bid })) || []
            }
          },
          include: { branch: true }
        });
        break; // Success — exit retry loop
      } catch (error: any) {
        if (error?.code === 'P2002' && retries < MAX_RETRIES) {
          continue; // Race condition — retry with next ID
        }
        throw error; // Other error or max retries exceeded
      }
    }

    return NextResponse.json(newEmployee, { status: 201 });
  } catch (error: any) {
    console.error('API POST Error:', error);
    return NextResponse.json({
      error: 'Failed to create employee',
      details: error?.message
    }, { status: 500 });
  }
}

// PATCH: Update employee
export async function PATCH(request: Request) {
  const session = await getManagementSession();
  if (!session) {
    return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  }

  const isAdmin = isSuperAdmin(session);
  const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);

  try {
    const body = await request.json();
    const { id, action, ...data } = body;
    const targetId = body.oldId || id;

    if (!targetId) return NextResponse.json({ error: 'ID required' }, { status: 400 });

    if (!isAdmin) {
      if (allowedBranchIds.length === 0) {
        return NextResponse.json({ error: 'Unauthorized: No branch access' }, { status: 403 });
      }

      const targetEmployee = await prisma.employee.findUnique({
        where: { id: targetId },
        select: { role: true, branchId: true }
      });

      if (!targetEmployee) {
        return NextResponse.json({ error: 'Employee not found' }, { status: 404 });
      }

      if (targetEmployee.role === 'ADMIN') {
        return NextResponse.json({ error: 'Forbidden: Super Admin access is restricted' }, { status: 403 });
      }

      if (!allowedBranchIds.includes(targetEmployee.branchId)) {
        return NextResponse.json({ error: 'Access denied to this branch' }, { status: 403 });
      }

      if (action === 'UPDATE_ACCESS') {
        return NextResponse.json({ error: 'Forbidden: Access control is super admin only' }, { status: 403 });
      }

      if (action === 'UPDATE_PROFILE') {
        if (data.role === 'ADMIN') {
          return NextResponse.json({ error: 'Forbidden: Super Admin role is restricted' }, { status: 403 });
        }
        if (data.branchId && !allowedBranchIds.includes(data.branchId)) {
          return NextResponse.json({ error: 'Access denied to this branch' }, { status: 403 });
        }
      }
    }

    let updateData: any = {};

    if (action === 'RESET_DEVICE') {
      updateData = { deviceId: null };
    } else if (action === 'TOGGLE_STATUS') {
      const current = await prisma.employee.findUnique({ where: { id: targetId } });
      if (current) updateData = { isActive: !current.isActive };
    } else if (action === 'UPDATE_ACCESS') {
      // NEW: Handle Branch Access Update
      const { branchId, isGlobalAccess, accessibleBranchIds } = data;

      // 1. Update basic fields first
      if (branchId) {
        const branchExists = await prisma.branch.findUnique({ where: { id: branchId } });
        if (!branchExists) return NextResponse.json({ error: 'Invalid Branch ID' }, { status: 400 });
      }

      updateData = {
        branchId,
        isGlobalAccess
      };

      // 2. Handle accessibleBranches via transaction logic inside update
      // Prisma update can handle nested writes
      updateData.accessibleBranches = {
        deleteMany: {}, // Remove all existing
        create: accessibleBranchIds?.map((bid: string) => ({ branchId: bid })) || [] // Add new
      };

    } else if (action === 'UPDATE_PROFILE') {
      updateData = {
        name: data.name,
        whatsapp: data.whatsapp,
        role: data.role,
        branchId: data.branchId // Allow branch transfer in profile update
      };
      if (data.pin) {
        updateData.pin = await hashPin(data.pin);
      }

      // Handle ID change logic... (omitted for brevity standard update)
      // Assuming ID change is rare and handled separately or safely
      // Keeping original ID change logic if safe:
      if (id && id !== targetId) {
        const exists = await prisma.employee.findUnique({ where: { id: id } });
        if (exists) return NextResponse.json({ error: 'ID already in use' }, { status: 400 });
        updateData.id = id;
      }
    } else {
      if (!isAdmin) {
        return NextResponse.json({ error: 'Forbidden' }, { status: 403 });
      }
      updateData = data;
    }

    const updatedEmployee = await prisma.employee.update({
      where: { id: targetId },
      data: updateData,
      include: { branch: true, accessibleBranches: true }
    });

    return NextResponse.json(updatedEmployee);
  } catch (error: any) {
    console.error('API PATCH Error:', error);
    return NextResponse.json({ error: 'Failed to update employee', details: error?.message }, { status: 500 });
  }
}

// DELETE: Remove employee
export async function DELETE(request: Request) {
  const session = await getManagementSession();
  if (!session) {
    return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  }

  const isAdmin = isSuperAdmin(session);
  const allowedBranchIds = isAdmin ? [] : getAllowedBranchIds(session);

  try {
    const { searchParams } = new URL(request.url);
    const id = searchParams.get('id');

    if (!id) {
      return NextResponse.json({ error: 'Employee ID is required' }, { status: 400 });
    }

    if (!isAdmin) {
      if (allowedBranchIds.length === 0) {
        return NextResponse.json({ error: 'Unauthorized: No branch access' }, { status: 403 });
      }

      const targetEmployee = await prisma.employee.findUnique({
        where: { id },
        select: { role: true, branchId: true }
      });

      if (!targetEmployee) {
        return NextResponse.json({ error: 'Employee not found' }, { status: 404 });
      }

      if (targetEmployee.role === 'ADMIN') {
        return NextResponse.json({ error: 'Forbidden: Super Admin access is restricted' }, { status: 403 });
      }

      if (!allowedBranchIds.includes(targetEmployee.branchId)) {
        return NextResponse.json({ error: 'Access denied to this branch' }, { status: 403 });
      }
    }

    // Prisma schema has onDelete: Cascade on EmployeeAccess and Attendance
    // so related records are automatically cleaned up
    await prisma.employee.delete({
      where: { id },
    });

    return NextResponse.json({ success: true });
  } catch (error: any) {
    console.error('API DELETE Error:', error);
    return NextResponse.json({
      error: 'Failed to delete employee',
      details: error?.message
    }, { status: 500 });
  }
}
