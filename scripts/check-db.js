const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function main() {
  const branches = await prisma.branch.findMany();
  console.log('=== BRANCHES ===');
  branches.forEach(b => {
    console.log(b.id + ' | ' + b.name + ' | ' + b.code + ' | lat:' + b.latitude + ' | lng:' + b.longitude + ' | radius:' + b.maxRadius);
  });
  
  const employees = await prisma.employee.findMany({
    select: { id: true, name: true, role: true, branchId: true, pin: true }
  });
  console.log('=== EMPLOYEES ===');
  employees.forEach(e => {
    console.log(e.id + ' | ' + e.name + ' | ' + e.role + ' | pin:' + (e.pin ? (e.pin.startsWith('$2') ? 'HASHED' : 'PLAINTEXT') : 'NONE'));
  });
  
  await prisma.$disconnect();
}

main().catch(e => { console.error(e); process.exit(1); });
