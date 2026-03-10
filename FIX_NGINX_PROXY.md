# Fix: App Works on localhost:3000 But Not on Domain

## ✅ Confirmed: App is Working
- App responds on `localhost:3000/login` ✅
- PM2 is running ✅
- Issue is **Nginx proxy configuration** ❌

## 🔧 Complete Fix

### Step 1: Check Current Nginx Setup

```bash
# Check if Nginx is running
systemctl status nginx

# Check current config
cat /etc/nginx/sites-available/ranksage.in

# Check if site is enabled
ls -la /etc/nginx/sites-enabled/ | grep ranksage
```

### Step 2: Create/Update Nginx Config

**Run this complete fix:**

```bash
# Create proper Nginx config
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    
    # Redirect HTTP to HTTPS if SSL exists
    # If no SSL, remove this line and keep HTTP only
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    server_name ranksage.in www.ranksage.in;
    
    # SSL Certificate (if exists)
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;
    
    # Proxy to localhost:3000
    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

# Enable site
rm -f /etc/nginx/sites-enabled/default
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test config
nginx -t

# If test passes, restart Nginx
systemctl restart nginx

# Check status
systemctl status nginx
```

### Step 3: If SSL Certificate Doesn't Exist

**Use HTTP-only config temporarily:**

```bash
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    
    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
EOF

ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl restart nginx
```

**Then test:** `http://ranksage.in/login` (without https)

## 🎯 Quick One-Liner Fix

**If SSL exists, run this:**

```bash
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$host$request_uri;
}
server {
    listen 443 ssl;
    server_name ranksage.in www.ranksage.in;
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;
    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Proto https;
    }
}
EOF
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default
nginx -t && systemctl restart nginx && sleep 2 && curl -I https://ranksage.in/login
```

## 🔍 Verify Everything

**After fix, test:**

```bash
# 1. Test local app (should work)
curl -I http://localhost:3000/login

# 2. Test via Nginx HTTP (should redirect or work)
curl -I http://ranksage.in/login

# 3. Test via Nginx HTTPS (should work)
curl -I https://ranksage.in/login

# 4. Check Nginx is running
systemctl status nginx

# 5. Check PM2 is running
pm2 status
```

## 🐛 Common Issues

### Issue 1: Site Not Enabled

**Fix:**
```bash
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl reload nginx
```

### Issue 2: Default Site Blocking

**Fix:**
```bash
rm -f /etc/nginx/sites-enabled/default
nginx -t && systemctl reload nginx
```

### Issue 3: Wrong proxy_pass

**Check:**
```bash
grep proxy_pass /etc/nginx/sites-available/ranksage.in
```

**Should be:** `proxy_pass http://127.0.0.1:3000;` or `proxy_pass http://localhost:3000;`

### Issue 4: Nginx Not Running

**Fix:**
```bash
systemctl start nginx
systemctl enable nginx
systemctl status nginx
```

## ✅ Success Checklist

After fix:
- [ ] Nginx config test passes: `nginx -t`
- [ ] Nginx is running: `systemctl status nginx`
- [ ] Site is enabled: `ls /etc/nginx/sites-enabled/ranksage.in`
- [ ] App responds locally: `curl http://localhost:3000/login`
- [ ] Domain works: `curl https://ranksage.in/login` (or HTTP if no SSL)
- [ ] Browser shows login page

## 🎯 Most Likely Fix

**Since app works on localhost, it's definitely Nginx. Run:**

```bash
# Remove default site
rm -f /etc/nginx/sites-enabled/default

# Create proper config
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_set_header Host $host;
    }
}
EOF

# Enable and restart
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl restart nginx

# Test
curl -I http://ranksage.in/login
```

**This should work immediately!**

