# How to Test Your App - Step by Step Guide

## 🚀 Step 1: Open the App in Browser

1. **Open your web browser** (Chrome, Firefox, Edge, etc.)

2. **Type in the address bar:**
   ```
   http://localhost:3000
   ```

3. **Press Enter**

4. **You should see:**
   - A page with "SaaS MVP" heading
   - Text: "Database connectivity setup complete."

✅ **If you see this, the app is working!**

---

## 👤 Step 2: Create Test Users

Since there's no UI for registration yet, we'll use the browser console:

### Method 1: Using Browser Console (Easiest)

1. **Open Browser Console:**
   - Press `F12` (or Right-click → Inspect)
   - Click on "Console" tab

2. **Copy and paste this code** (one at a time):

```javascript
// Create Admin User
fetch('/api/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'admin@test.com',
    password: 'admin123',
    name: 'Admin User',
    role: 'admin'
  })
}).then(r => r.json()).then(data => {
  if (data.user) {
    console.log('✅ Admin created:', data.user.email);
  } else {
    console.log('⚠️', data.error || 'User might already exist');
  }
});
```

```javascript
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
}).then(r => r.json()).then(data => {
  if (data.user) {
    console.log('✅ Lead Manager created:', data.user.email);
  } else {
    console.log('⚠️', data.error || 'User might already exist');
  }
});
```

```javascript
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
}).then(r => r.json()).then(data => {
  if (data.user) {
    console.log('✅ Salesperson created:', data.user.email);
  } else {
    console.log('⚠️', data.error || 'User might already exist');
  }
});
```

```javascript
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
}).then(r => r.json()).then(data => {
  if (data.user) {
    console.log('✅ Client created:', data.user.email);
  } else {
    console.log('⚠️', data.error || 'User might already exist');
  }
});
```

3. **After running each, check console for ✅ or ⚠️ messages**

---

## 🔐 Step 3: Login Helper Function

In the browser console, paste this helper function:

```javascript
// Login Helper Function
async function login(email, password) {
  try {
    const response = await fetch('/api/auth/login', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email, password })
    });
    const data = await response.json();
    if (data.user) {
      console.log('✅ Logged in as:', data.user.name, `(${data.user.role})`);
      window.location.reload();
      return data.user;
    } else {
      console.log('❌ Login failed:', data.error);
      return null;
    }
  } catch (error) {
    console.log('❌ Error:', error.message);
    return null;
  }
}

// Logout Helper
async function logout() {
  await fetch('/api/auth/logout', { method: 'POST' });
  console.log('✅ Logged out');
  window.location.reload();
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

Now you can use:
- `login('admin@test.com', 'admin123')` - to login
- `logout()` - to logout
- `whoami()` - to check current user

---

## 📋 Step 4: Test Each Feature

### Test 1: Lead Manager - Create Lead

1. **Login as Lead Manager:**
   ```javascript
   login('leadmanager@test.com', 'manager123')
   ```

2. **Navigate to Lead Form:**
   - In browser, go to: `http://localhost:3000/leads/new`
   - Or type in address bar: `localhost:3000/leads/new`

3. **Fill the form:**
   - Name: "John Doe"
   - Phone: "9876543210"
   - Email: "john@example.com"
   - Address: "123 Main Street"
   - Source: Select "Website"
   - Requirement: "Need water purifier for home"
   - Lead Quality: Select "High"

4. **Click "Create Lead"**

5. **You should see:** Success page with "Lead Created Successfully!"

---

### Test 2: Admin - View and Manage Leads

1. **Login as Admin:**
   ```javascript
   login('admin@test.com', 'admin123')
   ```

2. **Go to Admin Dashboard:**
   - Navigate to: `http://localhost:3000/admin/dashboard`

3. **You should see:**
   - Table with all leads
   - Columns: Name, Source, Stage, Lead Quality, Assigned Salesperson, Actions

4. **Assign Salesperson:**
   - Find a lead in the table
   - Use the dropdown in "Assigned Salesperson" column
   - Select "Sales Person"
   - Wait for "Updating..." to finish

5. **View Lead Details:**
   - Click "View Details" button on any lead
   - Modal should open showing full lead information
   - Close modal by clicking X or outside

---

### Test 3: Salesperson - Manage Assigned Leads

1. **Login as Salesperson:**
   ```javascript
   login('salesperson@test.com', 'sales123')
   ```

2. **Go to Salesperson Dashboard:**
   - Navigate to: `http://localhost:3000/salesperson/dashboard`

3. **You should see:**
   - Only leads assigned to this salesperson
   - Each lead in a card format

4. **Update Lead Stage:**
   - Find a lead card
   - Use the "Update Stage" dropdown
   - Change from "Enquiry" to "Assessment Call"
   - Wait for update to complete

5. **Create Order (Move to Payment):**
   - Change stage to "Approval"
   - Enter an order amount (e.g., "50000")
   - Change stage to "Payment"
   - **You should see:** Alert "Order created successfully! Lead moved to completed stage."
   - Lead should now show "Completed" stage

---

### Test 4: Admin - AMC Management

1. **Login as Admin:**
   ```javascript
   login('admin@test.com', 'admin123')
   ```

2. **Go to AMC Management:**
   - Navigate to: `http://localhost:3000/admin/amc`
   - Or click "📅 Manage AMC" link from admin dashboard

3. **You should see:**
   - List of completed orders
   - "Create AMC" button for orders without AMC

4. **Create AMC:**
   - Find a completed order
   - Click "Create AMC" button
   - Fill the form:
     - Start Date: Today's date
     - Next Due Date: 1 year from today
     - Enable Reminder: Checked
   - Click "Save"

5. **View Upcoming AMCs:**
   - Scroll to top
   - Should see "Upcoming AMC Due Dates" section if any AMCs are due soon

6. **Edit AMC:**
   - Find an order with AMC
   - Click "Edit AMC"
   - Change dates
   - Save

---

### Test 5: Client - View Orders

1. **First, link an order to client:**
   - As admin, create an order for a lead with email matching client
   - Or manually link in database

2. **Login as Client:**
   ```javascript
   login('client@test.com', 'client123')
   ```

3. **Go to Client Dashboard:**
   - Navigate to: `http://localhost:3000/client/dashboard`

4. **You should see:**
   - Your orders (if any linked)
   - Order details: amount, payment date, status
   - AMC information (if exists)

5. **Test Call Support:**
   - Click "Call Support" button
   - Should prompt for phone call

---

### Test 6: Admin - Reports

1. **Login as Admin:**
   ```javascript
   login('admin@test.com', 'admin123')
   ```

2. **Go to Reports:**
   - Navigate to: `http://localhost:3000/admin/reports`
   - Or click "📊 View Reports" from admin dashboard

3. **Monthly Sales Report:**
   - Should be on "Monthly Sales Report" tab by default
   - Select date range (start and end dates)
   - Click "Refresh"
   - Should see:
     - Summary cards: Date Range, Total Orders, Total Revenue
     - Table with order details

4. **Salesperson Efficiency Report:**
   - Click "Salesperson Efficiency Report" tab
   - Should see table with:
     - Salesperson name
     - Assigned leads count
     - Completed orders
     - Conversion rate (percentage)
     - Total revenue

---

## 🔄 Quick Test Flow Summary

1. ✅ Open `http://localhost:3000` → See homepage
2. ✅ Create users (browser console)
3. ✅ Login as Lead Manager → Create lead at `/leads/new`
4. ✅ Login as Admin → View leads at `/admin/dashboard` → Assign salesperson
5. ✅ Login as Salesperson → View leads at `/salesperson/dashboard` → Update stage → Create order
6. ✅ Login as Admin → Create AMC at `/admin/amc`
7. ✅ Login as Client → View orders at `/client/dashboard`
8. ✅ Login as Admin → View reports at `/admin/reports`

---

## 🎯 Test Credentials

After creating users, use these to login:

| Role | Email | Password | Dashboard URL |
|------|-------|----------|---------------|
| Admin | admin@test.com | admin123 | `/admin/dashboard` |
| Lead Manager | leadmanager@test.com | manager123 | `/leads/new` |
| Salesperson | salesperson@test.com | sales123 | `/salesperson/dashboard` |
| Client | client@test.com | client123 | `/client/dashboard` |

---

## 💡 Tips

1. **Keep browser console open** (F12) to see any errors
2. **Use the login helper function** for easy switching between users
3. **Check Network tab** (F12 → Network) to see API calls
4. **Refresh page** after login to see updated UI
5. **Clear browser cache** if something seems stuck

---

## 🐛 If Something Doesn't Work

1. **Check browser console** (F12) for errors
2. **Check terminal** where server is running for errors
3. **Verify you're logged in:** Run `whoami()` in console
4. **Try logging out and back in:** `logout()` then `login(...)`
5. **Check the URL** is correct (no typos)

---

## ✅ Success Indicators

- ✅ Can create users
- ✅ Can login/logout
- ✅ Can navigate to all dashboards
- ✅ Can create leads
- ✅ Can assign salespersons
- ✅ Can update lead stages
- ✅ Orders created automatically
- ✅ AMC can be created
- ✅ Reports show data
- ✅ No console errors

Happy Testing! 🚀

