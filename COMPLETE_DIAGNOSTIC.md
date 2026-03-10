# Complete Diagnostic and Fix for HTTPS Not Working

## 🔍 Step 1: Run Complete Diagnostic

**SSH into VPS and run this diagnostic script:**

```bash
ssh root@148.135.138.15

# Complete diagnostic
echo "=== COMPLETE DIAGNOSTIC ==="
echo ""
echo "1. SSL Certificate:"
ls -la /etc/letsencrypt/live/ranksage.in/ 2>&1
echo ""

echo "2. Nginx Status:"
systemctl status nginx --no-pager | head -10
echo ""

echo "3. Nginx Config Test:"
nginx -t
echo ""

echo "4. Current Nginx Config:"
cat /etc/nginx/sites-available/ranksage.in
echo ""

echo "5. Site Enabled:"
ls -la /etc/nginx/sites-enabled/ | grep ranksage
echo ""

echo "6. PM2 Status:"
pm2 status
echo ""

echo "7. App Responding Locally:"
curl -I http://localhost:3000/login 2>&1 | head -5
echo ""

echo "8. Port 443 Listening:"
netstat -tulpn | grep :443
echo ""

echo "9. Port 80 Listening:"
netstat -tulpn | grep :80
echo ""

echo "10. Firewall Status:"
ufw status 2>&1
echo ""

echo "11. Test HTTPS from Server:"
curl -I https://ranksage.in/login 2>&1 | head -10
echo ""

echo "12. Nginx Error Log (last 20 lines):"
tail -20 /var/log/nginx/error.log 2>&1
echo ""

echo "13. DNS Check:"
nslookup ranksage.in 2>&1 | grep -A 2 "Name:"
echo ""

echo "=== DIAGNOSTIC COMPLETE ==="
```

**Copy the output and we'll identify the exact issue.**

## 🔧 Step 2: Complete Fix Script

**Run this complete fix (covers all scenarios):**

```bash
cd /var/www/ranksage.in

# 1. Ensure PM2 is running
pm2 restart ranksage-app
pm2 save

# 2. Verify app responds
curl -I http://localhost:3000/login

# 3. Check SSL certificate
if [ ! -f /etc/letsencrypt/live/ranksage.in/fullchain.pem ]; then
    echo "SSL certificate missing! Installing..."
    apt-get update
    apt-get install -y certbot python3-certbot-nginx
    certbot --nginx -d ranksage.in -d www.ranksage.in --non-interactive --agree-tos --email admin@ranksage.in --redirect
fi

# 4. Create proper Nginx config
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    listen [::]:80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl;
    listen [::]:443 ssl;
    server_name ranksage.in www.ranksage.in;
    
    ssl_certificate /etc/letsencrypt/live/ranksage.in/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/ranksage.in/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;
    
    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header X-Forwarded-Host $host;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_cache_bypass $http_upgrade;
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
    }
    
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
EOF

# 5. Enable site
rm -f /etc/nginx/sites-enabled/ranksage.in
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# 6. Remove default site (if exists)
rm -f /etc/nginx/sites-enabled/default

# 7. Test and reload
nginx -t
if [ $? -eq 0 ]; then
    systemctl reload nginx
    echo "✅ Nginx reloaded successfully"
else
    echo "❌ Nginx config test failed!"
    exit 1
fi

# 8. Ensure firewall allows ports
ufw allow 80/tcp
ufw allow 443/tcp

# 9. Verify
echo ""
echo "=== VERIFICATION ==="
echo "PM2 Status:"
pm2 status
echo ""
echo "Nginx Status:"
systemctl status nginx --no-pager | head -5
echo ""
echo "Testing HTTPS:"
curl -I https://ranksage.in/login 2>&1 | head -5
echo ""
echo "=== FIX COMPLETE ==="
```

## 🎯 Alternative: Minimal Working Config

**If above doesn't work, try this minimal config:**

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
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto https;
    }
}
EOF

ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl restart nginx
```

## 🔍 Check Specific Issues

### Issue 1: SSL Certificate Path Wrong

**Check:**
```bash
ls -la /etc/letsencrypt/live/ranksage.in/
```

**If different path, update config with correct path.**

### Issue 2: App Not Running

**Fix:**
```bash
cd /var/www/ranksage.in
pm2 restart ranksage-app
pm2 logs ranksage-app --lines 20
```

### Issue 3: Port Conflict

**Check:**
```bash
netstat -tulpn | grep :443
netstat -tulpn | grep :3000
```

**If port 443 is used by something else, that's the issue.**

### Issue 4: DNS Not Pointing Correctly

**Check:**
```bash
nslookup ranksage.in
# Should show: 148.135.138.15
```

**If different IP, DNS needs to be updated.**

### Issue 5: Firewall Blocking

**Fix:**
```bash
ufw status
ufw allow 80/tcp
ufw allow 443/tcp
iptables -L -n | grep -E "80|443"
```

## 🆘 Emergency: Use HTTP Temporarily

**If HTTPS still doesn't work, use HTTP to test:**

```bash
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    
    location / {
        proxy_pass http://127.0.0.1:3000;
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

**If HTTP works, the issue is specifically with SSL/HTTPS config.**

## 📋 What to Share

**After running diagnostic, share:**

1. Output of diagnostic script
2. Result of: `curl -I https://ranksage.in/login`
3. Nginx error log: `tail -50 /var/log/nginx/error.log`
4. PM2 status: `pm2 status`

**This will help identify the exact issue!**

