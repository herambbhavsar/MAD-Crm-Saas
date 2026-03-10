# Fix 403 Error After Update

## 🔍 Common Causes of 403 Error

A 403 (Forbidden) error typically means:
- User is authenticated but doesn't have permission
- Session/cookie issues
- Middleware blocking access
- Nginx configuration issues

## 🔧 Quick Fixes

### Fix 1: Clear Browser Cookies

**The most common issue after updates:**

1. **Open browser DevTools** (F12)
2. **Go to Application tab** → **Cookies**
3. **Delete all cookies** for `ranksage.in`
4. **Refresh the page**
5. **Try logging in again**

**Or use browser console:**
```javascript
// Clear all cookies
document.cookie.split(";").forEach(c => {
  document.cookie = c.replace(/^ +/, "").replace(/=.*/, "=;expires=" + new Date().toUTCString() + ";path=/");
});
location.reload();
```

### Fix 2: Check Session Cookie Settings

**The issue might be with cookie domain/path settings.**

**Check on VPS:**

```bash
# SSH into VPS
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Check .env file
cat .env | grep NEXT_PUBLIC_APP_URL

# Should be:
# NEXT_PUBLIC_APP_URL=https://ranksage.in
```

### Fix 3: Verify Session Middleware

**Check if session is being read correctly:**

**In browser console, test:**
```javascript
// Check if you're logged in
fetch('/api/auth/me')
  .then(r => r.json())
  .then(data => {
    console.log('Auth status:', data);
    if (data.error) {
      console.log('Error:', data.error);
    } else {
      console.log('User:', data.user);
    }
  });
```

### Fix 4: Check Nginx Configuration

**If using HTTPS, cookies might need secure flag:**

**On VPS, check Nginx config:**
```bash
cat /etc/nginx/sites-available/ranksage.in | grep -A 5 "proxy_set_header"
```

**Ensure these headers are set:**
```nginx
proxy_set_header Host $host;
proxy_set_header X-Real-IP $remote_addr;
proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header X-Forwarded-Proto $scheme;
```

### Fix 5: Restart PM2 and Clear Cache

**On VPS:**
```bash
cd /var/www/ranksage.in

# Restart PM2
pm2 restart ranksage-app

# Clear Next.js cache
rm -rf .next/cache

# Rebuild (if needed)
npm run build

# Restart again
pm2 restart ranksage-app

# Check logs
pm2 logs ranksage-app --lines 50
```

## 🔍 Debugging Steps

### Step 1: Check What Error You're Getting

**In browser console (F12):**
```javascript
// Check the exact error
fetch('/api/auth/me')
  .then(r => {
    console.log('Status:', r.status);
    return r.json();
  })
  .then(data => console.log('Response:', data));
```

### Step 2: Check Cookies

**In browser console:**
```javascript
// List all cookies
console.log('Cookies:', document.cookie);

// Check if auth cookie exists
const cookies = document.cookie.split(';');
const authCookie = cookies.find(c => c.includes('auth-token') || c.includes('session'));
console.log('Auth cookie:', authCookie);
```

### Step 3: Test Login Again

**Try logging in fresh:**
1. Clear cookies
2. Go to `/login`
3. Login with: `admin@test.com` / `admin123`
4. Check if redirect works
5. Check browser console for errors

## 🛠️ Common Solutions

### Solution 1: Update Session Cookie Settings

**If cookies aren't being set properly, check `lib/session.ts`:**

The cookie should be set with:
- `httpOnly: true` (for security)
- `secure: true` (if using HTTPS)
- `sameSite: 'lax'` (for cross-site requests)

### Solution 2: Check JWT_SECRET

**On VPS:**
```bash
# Verify JWT_SECRET is set
cat .env | grep JWT_SECRET

# If missing or wrong, update it
nano .env
# Add: JWT_SECRET=your-secret-key-here

# Restart PM2
pm2 restart ranksage-app
```

### Solution 3: Verify Database Connection

**403 might be caused by database issues:**

```bash
# On VPS, test database
cd /var/www/ranksage.in
npx prisma db pull
```

### Solution 4: Check File Permissions

**Ensure files have correct permissions:**

```bash
# On VPS
cd /var/www/ranksage.in
chmod -R 755 app lib prisma
chmod 644 package.json server.js
```

## 🎯 Quick Fix Checklist

- [ ] Clear browser cookies
- [ ] Check `.env` file has correct `NEXT_PUBLIC_APP_URL`
- [ ] Verify `JWT_SECRET` is set
- [ ] Restart PM2: `pm2 restart ranksage-app`
- [ ] Clear Next.js cache: `rm -rf .next/cache`
- [ ] Check PM2 logs: `pm2 logs ranksage-app`
- [ ] Test login again
- [ ] Check browser console for errors

## 🔄 Complete Reset

**If nothing works, do a complete reset:**

```bash
# On VPS
cd /var/www/ranksage.in

# Stop PM2
pm2 stop ranksage-app

# Clear cache
rm -rf .next
rm -rf node_modules/.cache

# Rebuild
npm run build

# Restart
pm2 start ecosystem.config.js
pm2 save

# Check status
pm2 status
pm2 logs ranksage-app
```

**Then in browser:**
1. Clear all cookies
2. Clear cache (Ctrl+Shift+Delete)
3. Hard refresh (Ctrl+Shift+R)
4. Try login again

## 📝 Most Likely Fix

**90% of the time, it's a cookie issue:**

1. **Clear cookies** in browser
2. **Login again**
3. **Should work!**

If it still doesn't work, check PM2 logs for specific errors.

## 🆘 Still Not Working?

**Check PM2 logs for specific errors:**

```bash
ssh root@148.135.138.15
cd /var/www/ranksage.in
pm2 logs ranksage-app --lines 100
```

**Look for:**
- Database connection errors
- JWT errors
- Session errors
- Any other error messages

**Share the error message for further help!**

