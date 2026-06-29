/**
 * Comprehensive Test Script for Attendance System
 * 
 * Tests:
 * 1. Staff login (JWT signed session)
 * 2. Attendance status check
 * 3. Clock-in with GPS (geofencing)
 * 4. Clock-out with GPS
 * 5. Admin attendance monitoring
 * 6. Device fingerprinting
 * 7. Rate limiting
 * 
 * Run with: npx ts-node scripts/test-attendance-flow.ts
 */

import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';
import { SignJWT } from 'jose';

const prisma = new PrismaClient();
const BASE_URL = 'http://localhost:3000';

// Coordinates for Titik Nol Malang (from actual branch data)
const MALANG_LAT = -7.943988;
const MALANG_LNG = 112.606133;
const TERNATE_LAT = 0.781132;
const TERNATE_LNG = 127.37826;
const BACAN_LAT = -0.650211;
const BACAN_LNG = 127.478279;

// Branch IDs (from actual database)
const MALANG_BRANCH_ID = 'cmlgiiwfm0000wcrdam1b05zu';
const TERNATE_BRANCH_ID = 'cmlg72x9p0000aw9xqls3ro1j';
const BACAN_BRANCH_ID = 'cmlh4clc60000bdh34gnyvpj6';

// Colors for console output
const C = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m',
  magenta: '\x1b[35m',
  bold: '\x1b[1m',
};

function log(section: string, message: string, status?: 'success' | 'error' | 'warning') {
  const color = status === 'success' ? C.green : status === 'error' ? C.red : status === 'warning' ? C.yellow : C.blue;
  const icon = status === 'success' ? '✅' : status === 'error' ? '❌' : status === 'warning' ? '⚠️' : '🔵';
  console.log(`${color}${icon} [${section}] ${C.reset}${message}`);
}

async function setupTestStaff() {
  log('SETUP', 'Creating test staff employees...', 'warning');

  // Check if test staff already exist
  const existingTestStaff = await prisma.employee.findMany({
    where: {
      id: { in: ['EMP-001', 'EMP-002', 'EMP-003', 'EMP-004'] }
    }
  });

  if (existingTestStaff.length > 0) {
    log('SETUP', `Found ${existingTestStaff.length} existing test staff. Skipping creation.`, 'warning');
    return existingTestStaff;
  }

  // Get branches
  const malangBranch = await prisma.branch.findUnique({ where: { id: MALANG_BRANCH_ID } });
  const ternateBranch = await prisma.branch.findUnique({ where: { id: TERNATE_BRANCH_ID } });
  const bacanBranch = await prisma.branch.findUnique({ where: { id: BACAN_BRANCH_ID } });

  if (!malangBranch) {
    log('SETUP', 'No Malang branch found! Database not properly initialized.', 'error');
    return [];
  }

  log('SETUP', `Using Malang branch: ${malangBranch.name} (${malangBranch.code})`, 'warning');

  // Create test staff with correct branch assignments
  const testStaff = [
    {
      id: 'EMP-001',
      name: 'Test Staff Malang',
      whatsapp: '081234567001',
      pin: '123456',
      role: 'STAFF' as const,
      branchId: malangBranch.id,
      deviceId: null
    },
    {
      id: 'EMP-002',
      name: 'Test Staff Ternate',
      whatsapp: '081234567002',
      pin: '234567',
      role: 'STAFF' as const,
      branchId: ternateBranch ? ternateBranch.id : malangBranch.id,
      deviceId: null
    },
    {
      id: 'EMP-003',
      name: 'Test Manager',
      whatsapp: '081234567003',
      pin: '345678',
      role: 'MANAGER' as const,
      branchId: malangBranch.id,
      deviceId: null
    },
    {
      id: 'EMP-004',
      name: 'Test Admin',
      whatsapp: '081234567004',
      pin: '456789',
      role: 'ADMIN' as const,
      branchId: malangBranch.id,
      deviceId: null
    }
  ];

  const created = [];
  for (const staff of testStaff) {
    try {
      const hashedPin = await bcrypt.hash(staff.pin, 10);
      const emp = await prisma.employee.create({
        data: {
          ...staff,
          pin: hashedPin,
          isActive: true,
          isGlobalAccess: false
        }
      });
      created.push(emp);
      log('SETUP', `Created: ${emp.id} - ${emp.name} (${emp.role})`, 'success');
    } catch (error) {
      log('SETUP', `Failed to create ${staff.id}: ${error}`, 'error');
    }
  }

  return created;
}

async function testStaffLogin(employeeId: string) {
  log('LOGIN', `Testing staff login for ${employeeId}...`, 'warning');

  try {
    const response = await fetch(`${BASE_URL}/api/auth/staff/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ employeeId })
    });

    const data = await response.json();

    if (response.ok && data.success) {
      log('LOGIN', `✅ Staff login successful: ${data.user.name}`, 'success');
      // Extract cookie from response headers
      const cookies = response.headers.get('set-cookie');
      if (cookies) {
        const match = cookies.match(/staff_session=([^;]+)/);
        if (match) {
          log('LOGIN', `🔐 JWT Session cookie received (length: ${match[1].length})`, 'success');
          return match[1];
        }
      }
      return data.user;
    } else {
      log('LOGIN', `❌ Staff login failed: ${data.message}`, 'error');
      return null;
    }
  } catch (error) {
    log('LOGIN', `❌ Error: ${error}`, 'error');
    return null;
  }
}

async function testSuperAdminLogin(pin: string) {
  log('LOGIN', `Testing super-admin login with PIN...`, 'warning');

  try {
    const response = await fetch(`${BASE_URL}/api/auth/super-admin/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ pin })
    });

    const data = await response.json();

    if (response.ok && data.success) {
      log('LOGIN', `✅ Super-admin login successful`, 'success');
      const cookies = response.headers.get('set-cookie');
      if (cookies) {
        const match = cookies.match(/super_admin_session=([^;]+)/);
        if (match) {
          log('LOGIN', `🔐 JWT Session cookie received (length: ${match[1].length})`, 'success');
          return match[1];
        }
      }
      return true;
    } else {
      log('LOGIN', `❌ Super-admin login failed: ${data.message}`, 'error');
      return null;
    }
  } catch (error) {
    log('LOGIN', `❌ Error: ${error}`, 'error');
    return null;
  }
}

async function testAttendanceStatus(employeeId: string) {
  log('STATUS', `Checking attendance status for ${employeeId}...`, 'warning');

  try {
    const response = await fetch(`${BASE_URL}/api/attendance/status?employeeId=${employeeId}`);
    const data = await response.json();

    if (response.ok) {
      log('STATUS', `✅ Status: ${data.status}`, 'success');
      log('STATUS', `   Last clock-in: ${data.lastClockIn || 'None'}`, 'success');
      log('STATUS', `   Server time: ${data.serverTime}`, 'success');
      return data.status;
    } else {
      log('STATUS', `❌ Failed: ${data.error}`, 'error');
      return null;
    }
  } catch (error) {
    log('STATUS', `❌ Error: ${error}`, 'error');
    return null;
  }
}

async function testClockIn(employeeId: string, lat: number, lng: number, deviceId: string) {
  log('CLOCK-IN', `Testing clock-in for ${employeeId}...`, 'warning');
  log('CLOCK-IN', `   GPS: ${lat}, ${lng}`, 'warning');

  // Create a simple base64 image (1x1 white pixel)
  const base64Image = 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////wAALCAABAAEBAREA/8QAFAABAAAAAAAAAAAAAAAAAAAAA//EABQQAQAAAAAAAAAAAAAAAAAAAAD/2gAIAQEAAD8Af//Z';

  try {
    const response = await fetch(`${BASE_URL}/api/attendance/clock`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        employeeId,
        type: 'CLOCK_IN',
        photoBase64: base64Image,
        latitude: lat,
        longitude: lng,
        deviceId
      })
    });

    const data = await response.json();

    if (response.ok && data.success) {
      log('CLOCK-IN', `✅ Success: ${data.message}`, 'success');
      if (data.warning) {
        log('CLOCK-IN', `⚠️ Warning: ${data.warning}`, 'warning');
      }
      log('CLOCK-IN', `   Photo URL: ${data.attendance.photoUrl}`, 'success');
      log('CLOCK-IN', `   Distance: ${data.attendance.distance || 'N/A'}`, 'success');
      return data.attendance;
    } else {
      log('CLOCK-IN', `❌ Failed: ${data.error || 'Unknown error'}`, 'error');
      return null;
    }
  } catch (error) {
    log('CLOCK-IN', `❌ Error: ${error}`, 'error');
    return null;
  }
}

async function testClockOut(employeeId: string, lat: number, lng: number, deviceId: string) {
  log('CLOCK-OUT', `Testing clock-out for ${employeeId}...`, 'warning');

  const base64Image = 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////wAALCAABAAEBAREA/8QAFAABAAAAAAAAAAAAAAAAAAAAA//EABQQAQAAAAAAAAAAAAAAAAAAAAD/2gAIAQEAAD8Af//Z';

  try {
    const response = await fetch(`${BASE_URL}/api/attendance/clock`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        employeeId,
        type: 'CLOCK_OUT',
        photoBase64: base64Image,
        latitude: lat,
        longitude: lng,
        deviceId
      })
    });

    const data = await response.json();

    if (response.ok && data.success) {
      log('CLOCK-OUT', `✅ Success: ${data.message}`, 'success');
      return data.attendance;
    } else {
      log('CLOCK-OUT', `❌ Failed: ${data.error || 'Unknown error'}`, 'error');
      return null;
    }
  } catch (error) {
    log('CLOCK-OUT', `❌ Error: ${error}`, 'error');
    return null;
  }
}

async function testAdminAttendance(date: string) {
  log('ADMIN', `Testing admin attendance monitoring for ${date}...`, 'warning');

  try {
    const response = await fetch(`${BASE_URL}/api/admin/attendance?date=${date}`);
    const data = await response.json();

    if (response.ok && Array.isArray(data)) {
      log('ADMIN', `✅ Found ${data.length} attendance records`, 'success');
      data.forEach((record, i) => {
        log('ADMIN', `   ${i + 1}. ${record.employee?.name} - ${record.type} at ${new Date(record.timestamp).toLocaleTimeString()}`, 'success');
      });
      return data;
    } else if (data.error) {
      log('ADMIN', `❌ Failed: ${data.error}`, 'error');
      return null;
    } else {
      log('ADMIN', `ℹ️ No records found`, 'warning');
      return [];
    }
  } catch (error) {
    log('ADMIN', `❌ Error: ${error}`, 'error');
    return null;
  }
}

async function testGeofencingFail(employeeId: string) {
  log('GEOFENCE', `Testing geofencing rejection (far location)...`, 'warning');

  // Use coordinates very far from Malang (e.g., Jakarta)
  const JAKARTA_LAT = -6.2088;
  const JAKARTA_LNG = 106.8456;

  const base64Image = 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////wAALCAABAAEBAREA/8QAFAABAAAAAAAAAAAAAAAAAAAAA//EABQQAQAAAAAAAAAAAAAAAAAAAAD/2gAIAQEAAD8Af//Z';

  try {
    const response = await fetch(`${BASE_URL}/api/attendance/clock`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        employeeId,
        type: 'CLOCK_IN',
        photoBase64: base64Image,
        latitude: JAKARTA_LAT,
        longitude: JAKARTA_LNG,
        deviceId: 'test-device-far-away'
      })
    });

    const data = await response.json();

    if (!response.ok && data.error) {
      log('GEOFENCE', `✅ Correctly rejected: ${data.error}`, 'success');
      return true;
    } else if (data.success) {
      log('GEOFENCE', `⚠️ Warning: Geofencing did not block! (branch might not have coordinates set)`, 'warning');
      return false;
    } else {
      log('GEOFENCE', `❌ Unexpected response: ${JSON.stringify(data)}`, 'error');
      return false;
    }
  } catch (error) {
    log('GEOFENCE', `❌ Error: ${error}`, 'error');
    return false;
  }
}

async function testRateLimiting() {
  log('RATE', `Testing rate limiting (auth endpoint)...`, 'warning');

  const attempts = 7;
  let blocked = 0;

  for (let i = 0; i < attempts; i++) {
    try {
      const response = await fetch(`${BASE_URL}/api/auth/staff/login`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ employeeId: 'INVALID-ID' })
      });

      if (response.status === 429) {
        blocked++;
        log('RATE', `🚫 Attempt ${i + 1}: Rate limited (429)`, 'success');
      } else {
        log('RATE', `🔵 Attempt ${i + 1}: Status ${response.status}`, 'warning');
      }
    } catch (error) {
      log('RATE', `❌ Error on attempt ${i + 1}: ${error}`, 'error');
    }
  }

  if (blocked > 0) {
    log('RATE', `✅ Rate limiting works! Blocked ${blocked}/${attempts} requests`, 'success');
  } else {
    log('RATE', `⚠️ Rate limiting may not be active or limit is too high`, 'warning');
  }
}

async function testSessionValidation() {
  log('SESSION', `Testing session cookie validation...`, 'warning');

  // Try to access protected endpoint with no cookie
  try {
    const response = await fetch(`${BASE_URL}/api/admin/attendance?date=2024-01-01`);
    const data = await response.json();

    if (response.status === 401) {
      log('SESSION', `✅ Protected endpoint correctly returns 401 without session`, 'success');
    } else {
      log('SESSION', `⚠️ Unexpected status: ${response.status}`, 'warning');
    }
  } catch (error) {
    log('SESSION', `❌ Error: ${error}`, 'error');
  }
}

async function runTests() {
  console.log(`${C.bold}${C.cyan}`);
  console.log('╔════════════════════════════════════════════════════════════════╗');
  console.log('║     TITIK NOL RESERVE - ATTENDANCE SYSTEM TEST SUITE          ║');
  console.log('╚════════════════════════════════════════════════════════════════╝');
  console.log(`${C.reset}\n`);

  // Check if server is running
  try {
    await fetch(`${BASE_URL}/api/attendance/status?employeeId=TEST`);
  } catch (error) {
    log('INIT', '⚠️ Cannot connect to server at localhost:3000', 'error');
    log('INIT', 'Please start the dev server first: npm run dev', 'error');
    process.exit(1);
  }

  log('INIT', '✅ Server is running at localhost:3000', 'success');

  // Setup test staff
  const testStaff = await setupTestStaff();

  if (testStaff.length === 0) {
    log('INIT', '❌ No test staff available. Aborting tests.', 'error');
    await prisma.$disconnect();
    process.exit(1);
  }

  const testEmployee = testStaff[0];
  const today = new Date().toISOString().split('T')[0];

  console.log(`\n${C.bold}${C.magenta}━━━ PHASE 1: AUTHENTICATION ━━━${C.reset}\n`);

  // Test 1: Staff login
  const staffSession = await testStaffLogin(testEmployee.id);

  // Test 2: Super-admin login
  const adminSession = await testSuperAdminLogin('000000');

  console.log(`\n${C.bold}${C.magenta}━━━ PHASE 2: ATTENDANCE STATUS ━━━${C.reset}\n`);

  // Test 3: Check status
  const status = await testAttendanceStatus(testEmployee.id);

  console.log(`\n${C.bold}${C.magenta}━━━ PHASE 3: GEOFENCING & CLOCK-IN ━━━${C.reset}\n`);

  // Test 4: Geofencing rejection (far away)
  await testGeofencingFail(testEmployee.id);

  // Test 5: Clock-in (at branch location)
  const clockIn = await testClockIn(
    testEmployee.id,
    MALANG_LAT,
    MALANG_LNG,
    'test-fingerprint-device-001'
  );

  // Test 6: Check status after clock-in
  if (clockIn) {
    await testAttendanceStatus(testEmployee.id);
  }

  console.log(`\n${C.bold}${C.magenta}━━━ PHASE 4: CLOCK-OUT ━━━${C.reset}\n`);

  // Test 7: Clock-out
  const clockOut = await testClockOut(
    testEmployee.id,
    MALANG_LAT,
    MALANG_LNG,
    'test-fingerprint-device-001'
  );

  // Test 8: Check status after clock-out
  if (clockOut) {
    await testAttendanceStatus(testEmployee.id);
  }

  console.log(`\n${C.bold}${C.magenta}━━━ PHASE 5: ADMIN MONITORING ━━━${C.reset}\n`);

  // Test 9: Admin attendance view
  await testAdminAttendance(today);

  console.log(`\n${C.bold}${C.magenta}━━━ PHASE 6: SECURITY TESTS ━━━${C.reset}\n`);

  // Test 10: Session validation
  await testSessionValidation();

  // Test 11: Rate limiting
  await testRateLimiting();

  console.log(`\n${C.bold}${C.green}`);
  console.log('╔════════════════════════════════════════════════════════════════╗');
  console.log('║              TEST SUITE COMPLETED                             ║');
  console.log('╚════════════════════════════════════════════════════════════════╝');
  console.log(`${C.reset}\n`);

  await prisma.$disconnect();
}

runTests().catch(error => {
  console.error(`${C.red}💥 Fatal error: ${error}${C.reset}`);
  process.exit(1);
});
