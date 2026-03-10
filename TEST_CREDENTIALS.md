# Test User Credentials

## 🔐 Default Test Users

These are the default test users you can create and use for testing:

| Role | Email | Password | Dashboard URL |
|------|-------|----------|---------------|
| **Admin** | `admin@test.com` | `admin123` | `/admin/dashboard` |
| **Lead Manager** | `leadmanager@test.com` | `manager123` | `/leads/new` |
| **Salesperson** | `salesperson@test.com` | `sales123` | `/salesperson/dashboard` |
| **Client** | `client@test.com` | `client123` | `/client/dashboard` |

## 📝 Quick Reference

### Admin
- **Email:** `admin@test.com`
- **Password:** `admin123`
- **Access:** Full access to all features
- **Dashboard:** `/admin/dashboard`

### Lead Manager
- **Email:** `leadmanager@test.com`
- **Password:** `manager123`
- **Access:** Can create leads only
- **Dashboard:** `/leads/new`

### Salesperson
- **Email:** `salesperson@test.com`
- **Password:** `sales123`
- **Access:** Can view and update assigned leads
- **Dashboard:** `/salesperson/dashboard`

### Client
- **Email:** `client@test.com`
- **Password:** `client123`
- **Access:** Can view own orders and AMC
- **Dashboard:** `/client/dashboard`

## 🚀 How to Create Test Users

### Option 1: Using Browser Console (Easiest)

1. Open your app in browser: `http://localhost:3000` (or `https://ranksage.in` on production)
2. Press `F12` to open Developer Tools
3. Go to **Console** tab
4. Copy and paste each code block below:

**Create Admin:**
```javascript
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

**Create Lead Manager:**
```javascript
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

**Create Salesperson:**
```javascript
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

**Create Client:**
```javascript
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

### Option 2: Using Node.js Script

**On your local machine:**

```bash
cd "C:\Users\Lenovo\Downloads\Saas Project"
node create-test-users.js
```

**On VPS (after deployment):**

```bash
cd /var/www/ranksage.in
node create-test-users.js
```

**Note:** Update `BASE_URL` in `create-test-users.js` to your production URL if running on VPS.

### Option 3: Using Admin Panel (After First Admin is Created)

1. Login as Admin (`admin@test.com` / `admin123`)
2. Go to `/admin/add-user`
3. Create additional users through the form

## 🔑 Login Instructions

### Using Login Page

1. Go to: `http://localhost:3000/login` (or `https://ranksage.in/login` on production)
2. Enter email and password
3. Click "Login"
4. You'll be redirected to your role-specific dashboard

### Using Browser Console

**Paste this helper function in browser console:**

```javascript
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
    return data.user;
  } else {
    console.log('❌ Login failed:', data.error);
    return null;
  }
}
```

**Then use:**
```javascript
// Login as Admin
login('admin@test.com', 'admin123');

// Login as Lead Manager
login('leadmanager@test.com', 'manager123');

// Login as Salesperson
login('salesperson@test.com', 'sales123');

// Login as Client
login('client@test.com', 'client123');
```

## 🧪 Testing Workflow

1. **Create all test users** (using browser console or script)
2. **Login as Lead Manager** → Create a test lead
3. **Login as Admin** → View leads, assign salesperson
4. **Login as Salesperson** → Update lead stage, create order
5. **Login as Admin** → Create AMC for completed order
6. **Login as Client** → View orders and AMC
7. **Login as Admin** → View reports

## ⚠️ Important Notes

- **These are test credentials only** - Change passwords in production!
- **Users must be created first** - They don't exist by default
- **Email must be unique** - If user already exists, you'll get an error
- **Password requirements:** Minimum 6 characters, maximum 128 characters
- **Role must be valid:** `admin`, `lead_manager`, `salesperson`, or `client`

## 🔒 Security Reminder

**For Production:**
- Change all default passwords
- Use strong, unique passwords
- Consider implementing password complexity requirements
- Never share production credentials
- Use environment variables for sensitive data

## 📋 Quick Copy-Paste Credentials

```
Admin:
Email: admin@test.com
Password: admin123

Lead Manager:
Email: leadmanager@test.com
Password: manager123

Salesperson:
Email: salesperson@test.com
Password: sales123

Client:
Email: client@test.com
Password: client123
```

## ✅ Verification

**Check if users exist:**

```javascript
// In browser console
fetch('/api/auth/me').then(r => r.json()).then(console.log);
```

**Or login and check dashboard access.**

---

**Remember:** These users need to be created first before you can login with them!

