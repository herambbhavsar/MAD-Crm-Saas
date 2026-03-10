// Quick script to create test users via API
// Run with: node create-test-users.js

const BASE_URL = 'http://localhost:3000';

const testUsers = [
  {
    email: 'admin@test.com',
    password: 'admin123',
    name: 'Admin User',
    role: 'admin'
  },
  {
    email: 'leadmanager@test.com',
    password: 'manager123',
    name: 'Lead Manager',
    role: 'lead_manager'
  },
  {
    email: 'salesperson@test.com',
    password: 'sales123',
    name: 'Sales Person',
    role: 'salesperson'
  },
  {
    email: 'client@test.com',
    password: 'client123',
    name: 'Test Client',
    role: 'client'
  }
];

async function createUser(user) {
  try {
    const response = await fetch(`${BASE_URL}/api/auth/register`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify(user),
    });

    const data = await response.json();

    if (response.ok) {
      console.log(`✅ Created: ${user.name} (${user.email})`);
      return true;
    } else {
      if (data.error && data.error.includes('already exists')) {
        console.log(`⚠️  Already exists: ${user.name} (${user.email})`);
        return true;
      }
      console.log(`❌ Failed: ${user.name} - ${data.error || 'Unknown error'}`);
      return false;
    }
  } catch (error) {
    console.log(`❌ Error creating ${user.name}:`, error.message);
    return false;
  }
}

async function createAllUsers() {
  console.log('Creating test users...\n');
  
  for (const user of testUsers) {
    await createUser(user);
  }
  
  console.log('\n✅ Test users creation complete!');
  console.log('\nYou can now login with:');
  testUsers.forEach(user => {
    console.log(`  - ${user.email} / ${user.password} (${user.role})`);
  });
}

// Check if fetch is available (Node.js 18+)
if (typeof fetch === 'undefined') {
  console.log('❌ This script requires Node.js 18+ or install node-fetch');
  console.log('Alternatively, use the API directly or browser console.');
  process.exit(1);
}

createAllUsers();

