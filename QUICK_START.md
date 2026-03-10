# Quick Start - Testing Your SaaS App

## 🚀 Step 1: Start the Server

The development server should be starting. Wait a few seconds, then:

1. **Open your browser:** `http://localhost:3000`

2. **Check if server is running:**
   - You should see the homepage
   - If not, check terminal for errors

## 👤 Step 2: Create Test Users

### Option A: Using Browser Console (Easiest)

1. Open browser console (F12)
2. Go to Console tab
3. Run this code:

```javascript
// Create Admin
fetch('/api/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'admin@test.com',
    password: 'admin123',
    name: 'Admin User',
    role: 'admin'
  })
}).then(r => r.json()).then(console.log);

// Create Lead Manager
fetch('/api/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'leadmanager@test.com',
    password: 'manager123',
    name: 'Lead Manager',
    role: 'lead_manager'
  })
}).then(r => r.json()).then(console.log);

// Create Salesperson
fetch('/api/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'salesperson@test.com',
    password: 'sales123',
    name: 'Sales Person',
    role: 'salesperson'
  })
}).then(r => r.json()).then(console.log);

// Create Client
fetch('/api/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'client@test.com',
    password: 'client123',
    name: 'Test Client',
    role: 'client'
  })
}).then(r => r.json()).then(console.log);
```

### Option B: Using Node.js Script

```bash
node create-test-users.js
```

### Option C: Manual Registration

You'll need to create users manually through the registration endpoint or modify the register route to allow role selection.

## 🧪 Step 3: Test the App

### Test Credentials (after creating users):

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@test.com | admin123 |
| Lead Manager | leadmanager@test.com | manager123 |
| Salesperson | salesperson@test.com | sales123 |
| Client | client@test.com | client123 |

### Quick Test Flow:

1. **Login as Lead Manager:**
   - Use browser console or create a login page
   - Login: `POST /api/auth/login` with credentials
   - Navigate to: `/leads/new`
   - Create a test lead

2. **Login as Admin:**
   - Navigate to: `/admin/dashboard`
   - View all leads
   - Assign salesperson to a lead

3. **Login as Salesperson:**
   - Navigate to: `/salesperson/dashboard`
   - View assigned leads
   - Update lead stage to "payment" (with order amount)
   - Verify order is created

4. **Login as Client:**
   - Navigate to: `/client/dashboard`
   - View orders (if any linked)

5. **Test AMC (Admin):**
   - Navigate to: `/admin/amc`
   - Create AMC for completed orders

6. **Test Reports (Admin):**
   - Navigate to: `/admin/reports`
   - View sales and efficiency reports

## 🔧 Quick Login Helper (Browser Console)

```javascript
// Login helper function
async function login(email, password) {
  const response = await fetch('/api/auth/login', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email, password })
  });
  const data = await response.json();
  if (data.user) {
    console.log('✅ Logged in as:', data.user.name, `(${data.user.role})`);
    window.location.reload();
  } else {
    console.log('❌ Login failed:', data.error);
  }
}

// Usage:
// login('admin@test.com', 'admin123');
```

## 📋 Testing Checklist

- [ ] Server starts without errors
- [ ] Can create users
- [ ] Can login
- [ ] Lead Manager can create leads
- [ ] Admin can view and assign leads
- [ ] Salesperson can update stages
- [ ] Orders created on payment stage
- [ ] Admin can create AMC
- [ ] Client can view orders
- [ ] Reports work correctly

## 🐛 Troubleshooting

**Server not starting?**
- Check if port 3000 is already in use
- Check `.env` file exists with `DATABASE_URL` and `JWT_SECRET`
- Run `npm install` if dependencies missing

**Can't create users?**
- Check database connection
- Verify Prisma schema is synced: `npm run db:push`
- Check API routes are working: `GET /api/health`

**Authentication issues?**
- Verify `JWT_SECRET` is set in `.env`
- Clear browser cookies
- Check browser console for errors

## 📚 Full Testing Guide

See `TESTING_GUIDE.md` for comprehensive testing instructions.

## 🎯 Next Steps

1. Test all features
2. Fix any bugs
3. Add more test data
4. Prepare for deployment

Happy Testing! 🚀

