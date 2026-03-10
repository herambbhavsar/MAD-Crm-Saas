# What to Do After Creating Test Users

## ✅ Step 1: Verify Users Were Created

**In browser console, check if users exist:**

```javascript
// Try to login (this will verify user exists)
fetch('/api/auth/login', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'admin@test.com',
    password: 'admin123'
  })
}).then(r => r.json()).then(data => {
  if (data.user) {
    console.log('✅ User exists!', data.user);
  } else {
    console.log('❌ Login failed:', data.error);
  }
});
```

## 🔐 Step 2: Login Using the Login Page

**You're already on the login page!** (`ranksage.in/login`)

1. **Enter credentials:**
   - **Email:** `admin@test.com`
   - **Password:** `admin123`

2. **Click "Login" button**

3. **You should be redirected to:** `/admin/dashboard`

## 🧪 Step 3: Test Each Role

### Test 1: Admin Dashboard

**Login as Admin:**
- Email: `admin@test.com`
- Password: `admin123`

**What to test:**
- ✅ View all leads
- ✅ Assign salesperson to leads
- ✅ View lead details
- ✅ Navigate to "Add User" page
- ✅ Navigate to "Manage AMC" page
- ✅ Navigate to "View Reports" page

### Test 2: Lead Manager

**Logout first, then login as Lead Manager:**
- Email: `leadmanager@test.com`
- Password: `manager123`

**What to test:**
- ✅ Should redirect to `/leads/new`
- ✅ Create a new lead with all fields
- ✅ Submit form and see success page

### Test 3: Salesperson

**Logout, then login as Salesperson:**
- Email: `salesperson@test.com`
- Password: `sales123`

**What to test:**
- ✅ Should redirect to `/salesperson/dashboard`
- ✅ View assigned leads (if any)
- ✅ Update lead stage
- ✅ Create order (when stage = "payment")

### Test 4: Client

**Logout, then login as Client:**
- Email: `client@test.com`
- Password: `client123`

**What to test:**
- ✅ Should redirect to `/client/dashboard`
- ✅ View orders (if any linked)
- ✅ View AMC information

## 🔄 Quick Login Helper

**Paste this in browser console for easy login:**

```javascript
// Login Helper
async function login(email, password) {
  const response = await fetch('/api/auth/login', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email, password })
  });
  const data = await response.json();
  if (data.user) {
    console.log('✅ Logged in as:', data.user.name, `(${data.user.role})`);
    window.location.href = '/login'; // Redirect to login page to see form
    setTimeout(() => window.location.reload(), 1000);
    return data.user;
  } else {
    console.log('❌ Login failed:', data.error);
    alert('Login failed: ' + (data.error || 'Unknown error'));
    return null;
  }
}

// Logout Helper
async function logout() {
  await fetch('/api/auth/logout', { method: 'POST' });
  console.log('✅ Logged out');
  window.location.href = '/login';
}

// Check Current User
async function whoami() {
  const response = await fetch('/api/auth/me');
  const data = await response.json();
  if (data.user) {
    console.log('Current user:', data.user.name, `(${data.user.role})`);
    return data.user;
  } else {
    console.log('Not logged in');
    return null;
  }
}
```

**Usage:**
```javascript
// Login as Admin
login('admin@test.com', 'admin123');

// Login as Lead Manager
login('leadmanager@test.com', 'manager123');

// Login as Salesperson
login('salesperson@test.com', 'sales123');

// Login as Client
login('client@test.com', 'client123');

// Logout
logout();

// Check who's logged in
whoami();
```

## 📋 Complete Testing Workflow

### 1. Create Test Data Flow

**Step-by-step:**

1. **Login as Lead Manager** (`leadmanager@test.com` / `manager123`)
   - Go to `/leads/new`
   - Create a test lead:
     - Name: "John Doe"
     - Phone: "9876543210"
     - Email: "john@example.com"
     - Address: "123 Main Street"
     - Source: "Website"
     - Requirement: "Need water purifier"
     - Lead Quality: "High"
   - Submit form

2. **Login as Admin** (`admin@test.com` / `admin123`)
   - Go to `/admin/dashboard`
   - Find the lead you just created
   - Assign a salesperson (select "Sales Person" from dropdown)
   - View lead details

3. **Login as Salesperson** (`salesperson@test.com` / `sales123`)
   - Go to `/salesperson/dashboard`
   - You should see the assigned lead
   - Update stage: "Enquiry" → "Assessment Call" → "Quotation" → "Follow Up" → "Approval"
   - When at "Approval", update to "Payment"
   - Enter order amount (e.g., "50000")
   - Click "Confirm Payment"
   - Lead should move to "Completed" stage
   - Order should be created automatically

4. **Login as Admin** (`admin@test.com` / `admin123`)
   - Go to `/admin/amc`
   - Find the completed order
   - Click "Create AMC"
   - Set start date and next due date
   - Save

5. **Login as Client** (`client@test.com` / `client123`)
   - Go to `/client/dashboard`
   - View orders (if email matches lead email)
   - View AMC information

6. **Login as Admin** (`admin@test.com` / `admin123`)
   - Go to `/admin/reports`
   - View Monthly Sales Report
   - View Salesperson Efficiency Report

## 🐛 Troubleshooting Login Issues

### Issue: 401 Unauthorized Errors

**What you're seeing:** `Failed to load resource: the server responded with a status of 401 (Unauthorized)`

**This is NORMAL** when you're not logged in. The app checks authentication on page load.

**Solution:**
- Just login using the form
- After login, these errors should stop

### Issue: Can't Login

**Check:**
1. **User exists?** Try creating user again (might already exist)
2. **Correct credentials?** Double-check email and password
3. **Server running?** Check if app is running on server
4. **Database connected?** Check server logs

**Debug in console:**
```javascript
// Try login and see error
fetch('/api/auth/login', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'admin@test.com',
    password: 'admin123'
  })
}).then(r => r.json()).then(console.log);
```

### Issue: Redirect Not Working

**If login succeeds but doesn't redirect:**
- Check browser console for errors
- Manually navigate to dashboard URL
- Clear browser cache and cookies

## ✅ Success Indicators

After login, you should see:
- ✅ No 401 errors in console
- ✅ Redirected to role-specific dashboard
- ✅ Can see dashboard content
- ✅ Can navigate to other pages
- ✅ Can logout and login again

## 🎯 Next Steps After Login

1. **Explore your dashboard** - Familiarize yourself with the interface
2. **Create test data** - Add leads, orders, AMCs
3. **Test all features** - Try every button and form
4. **Check mobile view** - Test on mobile device or resize browser
5. **Test different roles** - Login as each role and test permissions

## 📝 Quick Checklist

- [ ] Users created successfully
- [ ] Can login as Admin
- [ ] Can login as Lead Manager
- [ ] Can login as Salesperson
- [ ] Can login as Client
- [ ] Each role redirects to correct dashboard
- [ ] Can logout and login again
- [ ] No critical errors in console (401 is normal when not logged in)

## 🚀 You're Ready!

Your app is working! The 401 errors you see are normal - they happen when checking if you're logged in. Once you login, everything should work perfectly.

**Start testing by logging in with:**
- Email: `admin@test.com`
- Password: `admin123`

Happy testing! 🎉

