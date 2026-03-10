# Fix 404 Error - Page Not Found

## 🔍 Issue: 404 on `/login`

The page `ranksage.in/login` is showing 404 "This Page Does Not Exist".

## 🔧 Quick Fixes

### Fix 1: Check if App is Running

**SSH into VPS and check:**

```bash
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Check PM2 status
pm2 status

# Check if app is running
pm2 logs ranksage-app --lines 50

# Check if port 3000 is listening
netstat -tulpn | grep 3000
```

**If PM2 shows stopped or error:**
```bash
# Restart
pm2 restart ranksage-app

# Or start if not running
pm2 start ecosystem.config.js
```

### Fix 2: Check Nginx Configuration

**Verify Nginx is routing correctly:**

```bash
# Check Nginx config
cat /etc/nginx/sites-available/ranksage.in

# Test Nginx config
nginx -t

# Check if Nginx is running
systemctl status nginx

# Restart Nginx if needed
systemctl restart nginx
```

**Nginx should proxy to `http://localhost:3000`**

### Fix 3: Rebuild Application

**The build might be corrupted:**

```bash
cd /var/www/ranksage.in

# Remove old build
rm -rf .next

# Rebuild
npm run build

# Restart PM2
pm2 restart ranksage-app

# Check logs
pm2 logs ranksage-app --lines 50
```

### Fix 4: Check File Structure

**Verify login page exists:**

```bash
# Check if login page file exists
ls -la app/login/page.tsx

# Check app structure
ls -la app/
```

**Should see:**
- `app/login/page.tsx` exists
- `app/` folder structure is correct

### Fix 5: Test Direct Access

**Test if Node.js app responds:**

```bash
# On VPS, test locally
curl http://localhost:3000/login

# Should return HTML, not 404
```

**If this works but browser shows 404, it's an Nginx issue.**

## 🎯 Most Likely Causes

### 1. PM2 Not Running

**Check:**
```bash
pm2 status
```

**Fix:**
```bash
pm2 start ecosystem.config.js
pm2 save
```

### 2. Build Missing or Corrupted

**Check:**
```bash
ls -la .next
```

**Fix:**
```bash
npm run build
pm2 restart ranksage-app
```

### 3. Nginx Not Routing Correctly

**Check Nginx config has:**
```nginx
location / {
    proxy_pass http://localhost:3000;
    ...
}
```

**Fix:**
```bash
# Edit Nginx config
nano /etc/nginx/sites-available/ranksage.in

# Ensure proxy_pass is correct
# Then:
nginx -t
systemctl reload nginx
```

### 4. Port 3000 Not Listening

**Check:**
```bash
netstat -tulpn | grep 3000
```

**If nothing, app isn't running on port 3000.**

## 🔄 Complete Reset

**If nothing works, do a complete reset:**

```bash
# SSH into VPS
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Stop PM2
pm2 stop ranksage-app
pm2 delete ranksage-app

# Clear everything
rm -rf .next
rm -rf node_modules/.cache

# Rebuild
npm run build

# Start fresh
pm2 start ecosystem.config.js
pm2 save
pm2 startup

# Check status
pm2 status
pm2 logs ranksage-app

# Test locally
curl http://localhost:3000/login
```

## 📋 Diagnostic Checklist

Run these commands on VPS:

```bash
cd /var/www/ranksage.in

# 1. Check PM2
echo "=== PM2 Status ==="
pm2 status

# 2. Check if app is listening
echo "=== Port Check ==="
netstat -tulpn | grep 3000

# 3. Check build
echo "=== Build Check ==="
ls -la .next

# 4. Check login page exists
echo "=== Login Page Check ==="
ls -la app/login/page.tsx

# 5. Test local access
echo "=== Local Test ==="
curl -I http://localhost:3000/login

# 6. Check Nginx
echo "=== Nginx Status ==="
systemctl status nginx
nginx -t
```

## 🆘 Quick Test Commands

**On VPS, run these one by one:**

```bash
# 1. Is PM2 running?
pm2 status

# 2. Is port 3000 open?
curl http://localhost:3000

# 3. Does login page exist?
cat app/login/page.tsx | head -5

# 4. Is build there?
ls .next/server/app/login/

# 5. Check Nginx
curl -I http://localhost
```

## 💡 Most Common Fix

**90% of the time, it's PM2 not running:**

```bash
pm2 restart ranksage-app
# or
pm2 start ecosystem.config.js
```

**Then test:** `curl http://localhost:3000/login`

If that works, the issue is Nginx routing.

## 🔍 Debug Steps

1. **Check PM2 logs** - Look for errors
2. **Check if app responds locally** - `curl http://localhost:3000`
3. **Check Nginx logs** - `/var/log/nginx/ranksage.in.error.log`
4. **Check file structure** - Ensure `app/login/page.tsx` exists
5. **Rebuild** - `npm run build`

## 📝 Next Steps

1. SSH into VPS
2. Run diagnostic commands above
3. Share the output
4. We'll fix based on what's wrong

The 404 means the route isn't being found - likely PM2 isn't running or Nginx isn't routing correctly.

