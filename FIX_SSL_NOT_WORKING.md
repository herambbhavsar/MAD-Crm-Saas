# Fix SSL Installed But Site Not Opening

## 🔍 Issue: ERR_QUIC_PROTOCOL_ERROR

SSL is installed but `https://ranksage.in/login` shows "This site can't be reached" with `ERR_QUIC_PROTOCOL_ERROR`.

## 🔧 Quick Fixes

### Fix 1: Check Nginx Configuration

**SSH into VPS and verify Nginx config:**

```bash
ssh root@148.135.138.15

# Check if Nginx config was updated by Certbot
cat /etc/nginx/sites-available/ranksage.in

# Should show SSL configuration
```

**If SSL config is missing, Certbot might not have updated it properly.**

### Fix 2: Verify SSL Certificate

```bash
# Check certificate exists
ls -la /etc/letsencrypt/live/ranksage.in/

# Test certificate
openssl x509 -in /etc/letsencrypt/live/ranksage.in/cert.pem -text -noout | grep -A 2 "Subject:"
```

### Fix 3: Check Nginx Status

```bash
# Check if Nginx is running
systemctl status nginx

# Check Nginx error logs
tail -50 /var/log/nginx/error.log

# Check site-specific error log
tail -50 /var/log/nginx/ranksage.in.error.log 2>/dev/null || echo "Log file doesn't exist"
```

### Fix 4: Test HTTPS Connection

```bash
# Test from server
curl -I https://ranksage.in/login

# Test with verbose output
curl -v https://ranksage.in/login 2>&1 | head -30
```

**If curl fails, there's a server-side issue.**

## 🎯 Complete Fix - Reconfigure Nginx

**If Certbot didn't configure Nginx properly, do it manually:**

```bash
# Create proper HTTPS config
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name ranksage.in www.ranksage.in;

    # SSL Certificate (installed by Certbot)
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;
    
    # SSL Configuration
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 10m;

    # Security Headers
    add_header X-Frame-Options "DENY" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;

    # Proxy to Node.js app
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        
        # Essential headers
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header X-Forwarded-Host $host;
        
        # WebSocket support
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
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
EOF

# Enable site
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test configuration
nginx -t

# If test passes, reload
systemctl reload nginx

# Check status
systemctl status nginx
```

### Fix 5: Disable QUIC/HTTP3 (If Issue Persists)

**QUIC protocol can cause issues. Disable it in Nginx:**

```bash
# Edit Nginx config
nano /etc/nginx/sites-available/ranksage.in

# Change this line:
# listen 443 ssl http2;
# To:
# listen 443 ssl;

# Save and reload
nginx -t && systemctl reload nginx
```

### Fix 6: Check Firewall

**Ensure ports 80 and 443 are open:**

```bash
# Check firewall status
ufw status

# Allow HTTP and HTTPS if blocked
ufw allow 80/tcp
ufw allow 443/tcp

# Check if ports are listening
netstat -tulpn | grep :443
netstat -tulpn | grep :80
```

## 🔍 Diagnostic Commands

**Run these to diagnose:**

```bash
# 1. Check SSL certificate
echo "=== SSL Certificate ==="
ls -la /etc/letsencrypt/live/ranksage.in/

# 2. Check Nginx config
echo "=== Nginx Config ==="
nginx -t

# 3. Check Nginx status
echo "=== Nginx Status ==="
systemctl status nginx --no-pager | head -10

# 4. Check if app is running
echo "=== PM2 Status ==="
pm2 status

# 5. Test local app
echo "=== Test Local App ==="
curl -I http://localhost:3000/login

# 6. Test HTTPS
echo "=== Test HTTPS ==="
curl -I https://ranksage.in/login

# 7. Check Nginx logs
echo "=== Nginx Error Log ==="
tail -20 /var/log/nginx/error.log
```

## 🎯 Most Likely Issues

### Issue 1: Nginx Not Reloaded After SSL Install

**Fix:**
```bash
nginx -t
systemctl reload nginx
# or
systemctl restart nginx
```

### Issue 2: Certbot Didn't Update Config

**Fix:**
- Run the complete fix script above
- Manually configure Nginx with SSL

### Issue 3: App Not Running

**Fix:**
```bash
pm2 status
# If not running:
cd /var/www/ranksage.in
pm2 start ecosystem.config.js
pm2 save
```

### Issue 4: Port 443 Not Open

**Fix:**
```bash
# Check
netstat -tulpn | grep :443

# If nothing, check firewall
ufw allow 443/tcp
```

## ✅ Complete Fix Script

**Run this complete fix:**

```bash
# 1. Verify SSL certificate
if [ ! -f /etc/letsencrypt/live/ranksage.in/fullchain.pem ]; then
    echo "SSL certificate not found! Run: certbot --nginx -d ranksage.in"
    exit 1
fi

# 2. Create proper Nginx config
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl;
    server_name ranksage.in www.ranksage.in;
    
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_cache_bypass $http_upgrade;
    }
    
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
EOF

# 3. Enable and test
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl reload nginx

# 4. Verify
echo "=== Testing ==="
curl -I https://ranksage.in/login 2>&1 | head -10
```

## 🆘 Still Not Working?

**Check these:**

1. **DNS is correct:**
   ```bash
   nslookup ranksage.in
   # Should show your VPS IP: 148.135.138.15
   ```

2. **Nginx error logs:**
   ```bash
   tail -100 /var/log/nginx/error.log
   ```

3. **PM2 logs:**
   ```bash
   pm2 logs ranksage-app --lines 50
   ```

4. **Try HTTP first:**
   ```bash
   curl http://ranksage.in/login
   # If this works, issue is with HTTPS/SSL config
   ```

## 💡 Quick Browser Fix

**In Chrome, try:**

1. Clear browser cache: `Ctrl + Shift + Delete`
2. Disable QUIC: `chrome://flags/#enable-quic` → Disable
3. Try incognito mode
4. Try different browser (Firefox, Edge)

**The issue is likely Nginx not properly configured for HTTPS after SSL install.**

