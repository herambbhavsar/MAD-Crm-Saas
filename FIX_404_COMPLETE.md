# Complete Fix for 404 Error on https://ranksage.in/login

## 🔍 Problem
- ✅ App works on `localhost:3000/login`
- ❌ Shows 404 on `https://ranksage.in/login`

This is **100% an Nginx routing issue**.

## 🔧 Complete Fix - Step by Step

### Step 1: SSH into VPS

```bash
ssh root@148.135.138.15
```

### Step 2: Check Current Nginx Setup

```bash
# Check if config file exists
ls -la /etc/nginx/sites-available/ranksage.in

# Check if site is enabled
ls -la /etc/nginx/sites-enabled/ | grep ranksage

# Check current config
cat /etc/nginx/sites-available/ranksage.in
```

### Step 3: Create/Update Nginx Config

**If config doesn't exist or is wrong, create it:**

```bash
nano /etc/nginx/sites-available/ranksage.in
```

**Paste this EXACT configuration:**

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

    # CRITICAL: Proxy ALL requests to Node.js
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

### Step 4: Enable Site

```bash
# Remove old symlink if exists
rm -f /etc/nginx/sites-enabled/ranksage.in

# Create new symlink
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/ranksage.in

# Verify
ls -la /etc/nginx/sites-enabled/ | grep ranksage
```

### Step 5: Test and Reload Nginx

```bash
# Test configuration
nginx -t

# If test passes, reload
systemctl reload nginx

# If reload fails, restart
systemctl restart nginx

# Check status
systemctl status nginx
```

### Step 6: Verify Everything

```bash
# 1. Check PM2 is running
pm2 status

# 2. Check app responds locally
curl -I http://localhost:3000/login

# 3. Check Nginx proxies correctly
curl -I http://localhost/login

# 4. Check Nginx error logs
tail -20 /var/log/nginx/ranksage.in.error.log
```

## 🎯 Quick One-Liner Fix

**Run this complete fix script:**

```bash
# Create/update config
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name ranksage.in www.ranksage.in;
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;
    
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
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
    }
    
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
EOF

# Enable site
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test and reload
nginx -t && systemctl reload nginx

# Check status
systemctl status nginx
```

## 🔍 Diagnostic Commands

**Run these to see what's wrong:**

```bash
# 1. Is Nginx running?
systemctl status nginx

# 2. Is config valid?
nginx -t

# 3. Is site enabled?
ls -la /etc/nginx/sites-enabled/ | grep ranksage

# 4. What's in the config?
grep -A 5 "location /" /etc/nginx/sites-available/ranksage.in

# 5. Check error logs
tail -50 /var/log/nginx/ranksage.in.error.log

# 6. Check access logs
tail -20 /var/log/nginx/ranksage.in.access.log

# 7. Test local app
curl http://localhost:3000/login | head -20

# 8. Test via Nginx
curl http://localhost/login | head -20
```

## 🐛 Common Issues & Fixes

### Issue 1: Config File Doesn't Exist

**Fix:**
```bash
# Create config file (use nano or the one-liner above)
nano /etc/nginx/sites-available/ranksage.in
# Paste the config
# Save and enable
```

### Issue 2: Site Not Enabled

**Fix:**
```bash
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx
```

### Issue 3: Wrong proxy_pass

**Check:**
```bash
grep proxy_pass /etc/nginx/sites-available/ranksage.in
```

**Should be:** `proxy_pass http://localhost:3000;`

**If different, fix it:**
```bash
nano /etc/nginx/sites-available/ranksage.in
# Find proxy_pass line
# Change to: proxy_pass http://localhost:3000;
# Save and reload
```

### Issue 4: Nginx Not Running

**Fix:**
```bash
systemctl start nginx
systemctl enable nginx
systemctl status nginx
```

### Issue 5: SSL Certificate Missing

**If SSL cert doesn't exist, temporarily disable HTTPS:**

```bash
# Edit config to remove SSL temporarily
nano /etc/nginx/sites-available/ranksage.in

# Change listen 443 ssl to listen 80
# Remove SSL certificate lines
# Save and reload
```

**Or get SSL certificate:**
```bash
apt-get install -y certbot python3-certbot-nginx
certbot --nginx -d ranksage.in -d www.ranksage.in
```

## ✅ Verification Checklist

After fixing, verify:

- [ ] Nginx config test passes: `nginx -t`
- [ ] Site is enabled: `ls /etc/nginx/sites-enabled/ranksage.in`
- [ ] Nginx is running: `systemctl status nginx`
- [ ] App responds locally: `curl http://localhost:3000/login`
- [ ] Nginx proxies correctly: `curl http://localhost/login`
- [ ] Browser shows login page: `https://ranksage.in/login`

## 🆘 Still Not Working?

**Check these in order:**

1. **Nginx error logs:**
   ```bash
   tail -100 /var/log/nginx/ranksage.in.error.log
   ```

2. **PM2 logs:**
   ```bash
   pm2 logs ranksage-app --lines 50
   ```

3. **Test direct connection:**
   ```bash
   curl -v http://localhost:3000/login
   curl -v https://ranksage.in/login
   ```

4. **Check firewall:**
   ```bash
   ufw status
   # Should allow 80 and 443
   ```

**Share the error messages from logs for further help!**

