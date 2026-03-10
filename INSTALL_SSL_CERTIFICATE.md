# How to Install SSL Certificate for ranksage.in

## 🔒 Step-by-Step SSL Certificate Installation

### Step 1: Install Certbot

**SSH into your VPS:**

```bash
ssh root@148.135.138.15
```

**Install Certbot and Nginx plugin:**

```bash
# Update package list
apt-get update

# Install Certbot and Nginx plugin
apt-get install -y certbot python3-certbot-nginx
```

**Wait for installation to complete.**

### Step 2: Ensure Nginx is Running

**Check Nginx status:**

```bash
systemctl status nginx
```

**If not running, start it:**

```bash
systemctl start nginx
systemctl enable nginx
```

### Step 3: Ensure Basic Nginx Config Exists

**Check if config exists:**

```bash
ls -la /etc/nginx/sites-available/ranksage.in
```

**If it doesn't exist, create a basic HTTP config first:**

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
}
EOF

# Enable site
ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test and reload
nginx -t && systemctl reload nginx
```

### Step 4: Get SSL Certificate

**Run Certbot to get SSL certificate:**

```bash
certbot --nginx -d ranksage.in -d www.ranksage.in
```

**You'll be prompted for:**

1. **Email address:**
   - Enter your email (for renewal notifications)
   - Press Enter

2. **Terms of Service:**
   - Type `A` and press Enter (to Agree)

3. **Share email with EFF:**
   - Type `Y` or `N` (your choice)
   - Press Enter

4. **Redirect HTTP to HTTPS:**
   - Type `2` and press Enter (to redirect HTTP to HTTPS)
   - This is recommended for security

**Certbot will:**
- Verify domain ownership
- Get SSL certificate from Let's Encrypt
- Automatically update Nginx configuration
- Enable HTTPS

**Wait for completion** (usually 1-2 minutes).

### Step 5: Verify SSL Certificate

**Check certificate was installed:**

```bash
# Check certificate files
ls -la /etc/letsencrypt/live/ranksage.in/

# Should see:
# - fullchain.pem
# - privkey.pem
# - cert.pem
# - chain.pem
```

**Test HTTPS:**

```bash
# Test HTTPS connection
curl -I https://ranksage.in/login

# Should return HTTP 200 or 301 (not 404)
```

**Check Nginx config was updated:**

```bash
cat /etc/nginx/sites-available/ranksage.in
```

**Should now include SSL configuration.**

### Step 6: Test in Browser

**Visit:** `https://ranksage.in/login`

**You should see:**
- ✅ Green lock icon (secure connection)
- ✅ Login page (not 404)
- ✅ URL shows `https://` (not `http://`)

## 🔄 Auto-Renewal Setup

**Certbot automatically sets up renewal, but verify:**

```bash
# Test renewal (dry run)
certbot renew --dry-run

# Check renewal timer
systemctl status certbot.timer
```

**Certificates auto-renew every 90 days.**

## 🎯 Complete Installation Script

**Run this complete script:**

```bash
# 1. Install Certbot
apt-get update
apt-get install -y certbot python3-certbot-nginx

# 2. Ensure Nginx is running
systemctl start nginx
systemctl enable nginx

# 3. Create basic HTTP config (if doesn't exist)
if [ ! -f /etc/nginx/sites-available/ranksage.in ]; then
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
    }
}
EOF
    ln -sf /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
    nginx -t && systemctl reload nginx
fi

# 4. Get SSL certificate
certbot --nginx -d ranksage.in -d www.ranksage.in

# 5. Verify
echo "=== SSL Certificate Installed ==="
ls -la /etc/letsencrypt/live/ranksage.in/
echo ""
echo "=== Test HTTPS ==="
curl -I https://ranksage.in/login 2>&1 | head -5
```

## 🐛 Troubleshooting

### Issue 1: Domain Not Resolving

**Error:** `Failed to obtain certificate`

**Fix:**
- Ensure DNS points to your VPS IP: `148.135.138.15`
- Check: `nslookup ranksage.in`
- Wait for DNS propagation (can take up to 48 hours)

### Issue 2: Port 80 Blocked

**Error:** `Connection refused` or `Timeout`

**Fix:**
```bash
# Check firewall
ufw status

# Allow HTTP and HTTPS
ufw allow 80/tcp
ufw allow 443/tcp

# Check if port 80 is listening
netstat -tulpn | grep :80
```

### Issue 3: Nginx Not Running

**Error:** `nginx is not running`

**Fix:**
```bash
systemctl start nginx
systemctl enable nginx
systemctl status nginx
```

### Issue 4: Certificate Already Exists

**If certificate already exists but not working:**

```bash
# Check existing certificates
certbot certificates

# Revoke and reissue (if needed)
certbot revoke --cert-path /etc/letsencrypt/live/ranksage.in/cert.pem
certbot --nginx -d ranksage.in -d www.ranksage.in
```

## ✅ Verification Checklist

After installation:

- [ ] Certbot installed successfully
- [ ] Certificate files exist in `/etc/letsencrypt/live/ranksage.in/`
- [ ] Nginx config updated with SSL
- [ ] Nginx reloaded successfully
- [ ] `curl https://ranksage.in/login` works
- [ ] Browser shows green lock icon
- [ ] Auto-renewal configured

## 🎉 Success!

**Once SSL is installed:**

1. Visit: `https://ranksage.in/login`
2. Should see login page with secure connection
3. No more 404 errors!

**Your site is now secure with HTTPS! 🔒**

