# Fix HTTPS to HTTP Proxy Issue

## 🔍 Problem
- Domain: `https://ranksage.in` (HTTPS)
- App: `http://localhost:3000` (HTTP)
- Issue: Nginx needs to properly proxy HTTPS requests to HTTP backend

## 🔧 Solution: Proper HTTPS to HTTP Proxy

### Step 1: Check SSL Certificate

**On VPS:**

```bash
# Check if SSL certificate exists
ls -la /etc/letsencrypt/live/ranksage.in/

# If missing, install it:
apt-get install -y certbot python3-certbot-nginx
certbot --nginx -d ranksage.in -d www.ranksage.in
```

### Step 2: Update Nginx Config for HTTPS

**The key is proper SSL configuration and proxy headers:**

```bash
nano /etc/nginx/sites-available/ranksage.in
```

**Use this configuration:**

```nginx
# HTTP to HTTPS redirect
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    return 301 https://$server_name$request_uri;
}

# HTTPS server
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
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 10m;

    # Security Headers
    add_header X-Frame-Options "DENY" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;

    # CRITICAL: Proxy HTTPS requests to HTTP backend
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        
        # Essential headers for HTTPS to HTTP proxy
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;  # This tells app it's HTTPS
        proxy_set_header X-Forwarded-Host $host;
        proxy_set_header X-Forwarded-Port $server_port;
        
        # WebSocket support
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_cache_bypass $http_upgrade;
        
        # Timeouts
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
        
        # Buffer settings
        proxy_buffering off;
        proxy_request_buffering off;
    }

    # Logging
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
```

**Save:** `Ctrl + X`, then `Y`, then `Enter`

### Step 3: Enable and Reload

```bash
# Enable site
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test config
nginx -t

# Reload Nginx
systemctl reload nginx

# Check status
systemctl status nginx
```

## 🎯 Quick Fix Script

**Run this complete fix:**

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
        proxy_set_header X-Forwarded-Host $host;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_cache_bypass $http_upgrade;
    }
    
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
EOF

# Enable and reload
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl reload nginx
```

## 🔍 If SSL Certificate is Missing

**Option 1: Install SSL Certificate**

```bash
# Install Certbot
apt-get update
apt-get install -y certbot python3-certbot-nginx

# Get SSL certificate
certbot --nginx -d ranksage.in -d www.ranksage.in

# Follow prompts:
# - Enter email
# - Agree to terms (A)
# - Redirect HTTP to HTTPS (2)
```

**Option 2: Temporarily Use HTTP Only**

**If SSL cert doesn't exist yet, use HTTP temporarily:**

```bash
cat > /etc/nginx/sites-available/ranksage.in << 'EOF'
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;
    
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

ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t && systemctl reload nginx
```

**Then access:** `http://ranksage.in/login` (without https)

## ✅ Verification

**After fixing, test:**

```bash
# 1. Test HTTPS
curl -I https://ranksage.in/login

# 2. Test HTTP redirect
curl -I http://ranksage.in/login

# 3. Check Nginx logs
tail -20 /var/log/nginx/ranksage.in.access.log
tail -20 /var/log/nginx/ranksage.in.error.log
```

**In browser:**
- Visit: `https://ranksage.in/login`
- Should see login page (not 404)

## 🔑 Key Points

1. **X-Forwarded-Proto header** - Tells Next.js the original request was HTTPS
2. **SSL certificate must exist** - Or use HTTP temporarily
3. **Proxy headers are critical** - Without them, app doesn't know it's behind HTTPS

## 🆘 Troubleshooting

**If still 404:**

```bash
# Check SSL cert exists
ls -la /etc/letsencrypt/live/ranksage.in/

# Check Nginx error logs
tail -50 /var/log/nginx/ranksage.in.error.log

# Test direct connection
curl http://localhost:3000/login

# Test via Nginx
curl -k https://localhost/login
```

**Common errors:**
- `SSL certificate not found` → Install SSL cert
- `Connection refused` → App not running on port 3000
- `502 Bad Gateway` → App crashed or wrong port

The fix is ensuring Nginx properly proxies HTTPS to HTTP with correct headers!

