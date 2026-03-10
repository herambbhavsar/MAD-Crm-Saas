# Fix Nginx Routing - App Works on localhost:3000 but Not on Domain

## 🔍 Issue: App works on `localhost:3000/login` but shows 404 on `ranksage.in/login`

This means:
- ✅ Node.js app is running correctly
- ✅ PM2 is working
- ❌ Nginx is not routing requests to the app

## 🔧 Quick Fix

### Step 1: Check Current Nginx Config

**SSH into VPS:**

```bash
ssh root@148.135.138.15

# Check current Nginx config
cat /etc/nginx/sites-available/ranksage.in

# Check if site is enabled
ls -la /etc/nginx/sites-enabled/ | grep ranksage
```

### Step 2: Verify Nginx is Routing to Port 3000

**The config should have:**

```nginx
location / {
    proxy_pass http://localhost:3000;
    ...
}
```

### Step 3: Fix Nginx Configuration

**Edit Nginx config:**

```bash
nano /etc/nginx/sites-available/ranksage.in
```

**Ensure it has this configuration:**

```nginx
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name ranksage.in www.ranksage.in;

    # SSL Certificate
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;

    # SSL Configuration
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;

    # Security Headers
    add_header X-Frame-Options "DENY" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;

    # Proxy to Node.js app
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        # Timeouts
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
    }

    # Logging
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
```

**Save:** `Ctrl + X`, then `Y`, then `Enter`

### Step 4: Enable Site and Test

```bash
# Ensure site is enabled
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test configuration
nginx -t

# If test passes, reload Nginx
systemctl reload nginx

# Or restart if reload doesn't work
systemctl restart nginx
```

### Step 5: Check Nginx Status

```bash
# Check if Nginx is running
systemctl status nginx

# Check Nginx error logs
tail -f /var/log/nginx/ranksage.in.error.log
```

## 🎯 Quick One-Liner Fix

**If you just need to reload Nginx:**

```bash
nginx -t && systemctl reload nginx
```

## 🔍 Diagnostic Commands

**Run these to diagnose:**

```bash
# 1. Check if Nginx is running
systemctl status nginx

# 2. Test Nginx config
nginx -t

# 3. Check if site is enabled
ls -la /etc/nginx/sites-enabled/

# 4. Check Nginx error logs
tail -20 /var/log/nginx/ranksage.in.error.log

# 5. Check access logs
tail -20 /var/log/nginx/ranksage.in.access.log

# 6. Test proxy connection
curl -I http://localhost:3000
```

## 🐛 Common Issues

### Issue 1: Site Not Enabled

**Fix:**
```bash
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx
```

### Issue 2: Wrong proxy_pass URL

**Check:**
```bash
grep proxy_pass /etc/nginx/sites-available/ranksage.in
```

**Should show:** `proxy_pass http://localhost:3000;`

**If different, fix it.**

### Issue 3: Nginx Not Running

**Fix:**
```bash
systemctl start nginx
systemctl enable nginx
systemctl status nginx
```

### Issue 4: Port 3000 Not Accessible

**Check if app is listening:**
```bash
netstat -tulpn | grep 3000
```

**Should show Node.js process listening on port 3000.**

## ✅ Verification

**After fixing, test:**

1. **Test locally on server:**
   ```bash
   curl http://localhost:3000/login
   ```
   Should return HTML.

2. **Test via Nginx:**
   ```bash
   curl http://localhost/login
   # or
   curl https://ranksage.in/login
   ```
   Should also return HTML.

3. **Test in browser:**
   - Visit: `https://ranksage.in/login`
   - Should see login page, not 404

## 📝 Complete Fix Script

**Run this on VPS:**

```bash
cd /var/www/ranksage.in

# 1. Ensure site is enabled
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# 2. Test config
nginx -t

# 3. Reload Nginx
systemctl reload nginx

# 4. Check status
systemctl status nginx

# 5. Test
curl -I http://localhost:3000/login
curl -I https://ranksage.in/login
```

## 🎯 Most Likely Fix

**90% of the time, it's one of these:**

1. **Site not enabled:**
   ```bash
   ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
   nginx -t && systemctl reload nginx
   ```

2. **Nginx needs restart:**
   ```bash
   systemctl restart nginx
   ```

3. **Wrong proxy_pass:**
   - Check config has `proxy_pass http://localhost:3000;`
   - Fix if different
   - Reload Nginx

## 🆘 Still Not Working?

**Check Nginx error logs:**

```bash
tail -50 /var/log/nginx/ranksage.in.error.log
```

**Look for:**
- Connection refused (app not running)
- Permission denied (file permissions)
- Configuration errors

**Share the error message for further help!**

