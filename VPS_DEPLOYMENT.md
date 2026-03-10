# VPS Deployment Guide - ranksage.in

## 🖥️ Your VPS Details

- **Host:** `148.135.138.15`
- **User:** `root`
- **Domain Path:** `/var/www/ranksage.in/`
- **Domain:** `ranksage.in`

## 📋 Pre-Deployment Checklist

- [x] ✅ VPS access (SSH)
- [x] ✅ Domain points to VPS IP: `148.135.138.15`
- [x] ✅ Node.js installed on VPS
- [x] ✅ MySQL database accessible
- [x] ✅ Project built locally

## 🚀 Step-by-Step VPS Deployment

### Step 1: Prepare Project Locally

**On your local machine:**

```bash
# Navigate to project
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Build for production
npm run build

# Verify build succeeded
# Should see .next folder created
```

### Step 2: Create Deployment Package

**Create a deployment script or manually prepare:**

**Files to upload:**
- ✅ `/app` (entire folder)
- ✅ `/lib` (entire folder)
- ✅ `/prisma` (entire folder)
- ✅ `package.json`
- ✅ `package-lock.json`
- ✅ `next.config.js`
- ✅ `tsconfig.json`
- ✅ `server.js`
- ✅ `.htaccess` (if using Apache)
- ✅ All config files

**Files to exclude:**
- ❌ `node_modules/` (install on server)
- ❌ `.next/` (rebuild on server)
- ❌ `.env` (create on server)
- ❌ `.git/`

### Step 3: Upload Files to VPS

**Option A: Using SCP (Recommended)**

**From your local machine (PowerShell or Command Prompt):**

```powershell
# Navigate to project directory
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload entire project (excluding node_modules and .next)
# First, create a temporary folder with files to upload
# Or use rsync-like approach

# Upload specific folders
scp -r app root@148.135.138.15:/var/www/ranksage.in/
scp -r lib root@148.135.138.15:/var/www/ranksage.in/
scp -r prisma root@148.135.138.15:/var/www/ranksage.in/
scp package.json root@148.135.138.15:/var/www/ranksage.in/
scp package-lock.json root@148.135.138.15:/var/www/ranksage.in/
scp next.config.js root@148.135.138.15:/var/www/ranksage.in/
scp tsconfig.json root@148.135.138.15:/var/www/ranksage.in/
scp server.js root@148.135.138.15:/var/www/ranksage.in/
scp .htaccess root@148.135.138.15:/var/www/ranksage.in/
```

**Option B: Using Git (Recommended for updates)**

```bash
# On VPS
ssh root@148.135.138.15
cd /var/www/ranksage.in
git clone <your-repo-url> .
# Or pull if already cloned
git pull origin main
```

**Option C: Using SFTP Client (FileZilla)**

1. Connect to: `sftp://root@148.135.138.15`
2. Navigate to: `/var/www/ranksage.in/`
3. Upload files (drag and drop)

### Step 4: SSH into VPS and Setup

**Connect to VPS:**

```bash
ssh root@148.135.138.15
```

**Navigate to project directory:**

```bash
cd /var/www/ranksage.in
```

### Step 5: Install Node.js (if not installed)

**Check Node.js version:**

```bash
node --version
npm --version
```

**If not installed, install Node.js:**

```bash
# Using NodeSource (recommended)
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs

# Or using nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 20
nvm use 20
```

### Step 6: Install Dependencies

**On VPS:**

```bash
cd /var/www/ranksage.in

# Install production dependencies
npm install --production

# Generate Prisma Client
npx prisma generate

# Verify Prisma Client
ls -la node_modules/.prisma/client
```

### Step 7: Create Environment File

**Create `.env` file on VPS:**

```bash
cd /var/www/ranksage.in
nano .env
```

**Add these variables:**

```env
NODE_ENV=production
PORT=3000
DATABASE_URL=mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas
JWT_SECRET=cb43d3bf2743fe43137aac84e748e90f69b056b48d8da8cccd55ed6ca3066b7b
NEXT_PUBLIC_APP_URL=https://ranksage.in
```

**Save and exit (Ctrl+X, then Y, then Enter)**

**Generate new JWT_SECRET (if needed):**

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### Step 8: Build on Server

**Build Next.js app on VPS:**

```bash
cd /var/www/ranksage.in

# Install ALL dependencies (including dev) for build
npm install

# Build the application
npm run build

# Verify build
ls -la .next
```

### Step 9: Setup Process Manager (PM2)

**Install PM2 globally:**

```bash
npm install -g pm2
```

**Create PM2 ecosystem file:**

```bash
cd /var/www/ranksage.in
nano ecosystem.config.js
```

**Add this content:**

```javascript
module.exports = {
  apps: [{
    name: 'ranksage-app',
    script: './server.js',
    instances: 1,
    exec_mode: 'fork',
    env: {
      NODE_ENV: 'production',
      PORT: 3000
    },
    error_file: './logs/pm2-error.log',
    out_file: './logs/pm2-out.log',
    log_date_format: 'YYYY-MM-DD HH:mm:ss Z',
    merge_logs: true,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G'
  }]
}
```

**Save and exit**

**Create logs directory:**

```bash
mkdir -p /var/www/ranksage.in/logs
```

**Start application with PM2:**

```bash
cd /var/www/ranksage.in
pm2 start ecosystem.config.js

# Save PM2 configuration
pm2 save

# Setup PM2 to start on boot
pm2 startup
# Follow the command it outputs
```

**PM2 Commands:**

```bash
# Check status
pm2 status

# View logs
pm2 logs ranksage-app

# Restart app
pm2 restart ranksage-app

# Stop app
pm2 stop ranksage-app

# Monitor
pm2 monit
```

### Step 10: Setup Nginx Reverse Proxy

**Install Nginx (if not installed):**

```bash
apt-get update
apt-get install -y nginx
```

**Create Nginx configuration:**

```bash
nano /etc/nginx/sites-available/ranksage.in
```

**Add this configuration:**

```nginx
server {
    listen 80;
    server_name ranksage.in www.ranksage.in;

    # Redirect HTTP to HTTPS
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name ranksage.in www.ranksage.in;

    # SSL Certificate (Let's Encrypt - see Step 11)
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
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;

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

    # Static files caching
    location /_next/static {
        proxy_pass http://localhost:3000;
        proxy_cache_valid 200 60m;
        add_header Cache-Control "public, immutable";
    }

    # Logging
    access_log /var/log/nginx/ranksage.in.access.log;
    error_log /var/log/nginx/ranksage.in.error.log;
}
```

**Save and exit**

**Enable site:**

```bash
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/

# Test Nginx configuration
nginx -t

# Reload Nginx
systemctl reload nginx
```

### Step 11: Setup SSL Certificate (Let's Encrypt)

**Install Certbot:**

```bash
apt-get update
apt-get install -y certbot python3-certbot-nginx
```

**Obtain SSL certificate:**

```bash
certbot --nginx -d ranksage.in -d www.ranksage.in
```

**Follow prompts:**
- Enter email address
- Agree to terms
- Choose to redirect HTTP to HTTPS

**Auto-renewal (already configured by certbot):**

```bash
# Test renewal
certbot renew --dry-run
```

### Step 12: Configure Firewall

**Allow necessary ports:**

```bash
# UFW (if using)
ufw allow 22/tcp    # SSH
ufw allow 80/tcp    # HTTP
ufw allow 443/tcp   # HTTPS
ufw enable

# Or iptables
iptables -A INPUT -p tcp --dport 22 -j ACCEPT
iptables -A INPUT -p tcp --dport 80 -j ACCEPT
iptables -A INPUT -p tcp --dport 443 -j ACCEPT
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -j DROP
```

### Step 13: Verify Database Connection

**Test database connection:**

```bash
cd /var/www/ranksage.in
npx prisma db pull
```

**If schema needs sync:**

```bash
npx prisma db push
```

### Step 14: Test Application

**Check PM2 status:**

```bash
pm2 status
pm2 logs ranksage-app --lines 50
```

**Test locally on server:**

```bash
curl http://localhost:3000
```

**Test from browser:**
- Visit: `https://ranksage.in`
- Should see login page
- SSL certificate should be valid

## 🔄 Update/Deploy New Version

**Quick update process:**

```bash
# SSH into VPS
ssh root@148.135.138.15

# Navigate to project
cd /var/www/ranksage.in

# Pull latest changes (if using Git)
git pull origin main

# Or upload new files via SCP
# Then on server:

# Install new dependencies
npm install --production

# Rebuild
npm run build

# Restart app
pm2 restart ranksage-app

# Check logs
pm2 logs ranksage-app --lines 50
```

## 🛠️ Useful Commands

**PM2 Management:**

```bash
pm2 status                    # Check app status
pm2 logs ranksage-app         # View logs
pm2 restart ranksage-app      # Restart app
pm2 stop ranksage-app         # Stop app
pm2 start ranksage-app        # Start app
pm2 monit                     # Monitor resources
pm2 save                      # Save current process list
```

**Nginx Management:**

```bash
nginx -t                      # Test configuration
systemctl reload nginx        # Reload Nginx
systemctl restart nginx       # Restart Nginx
systemctl status nginx        # Check Nginx status
```

**View Logs:**

```bash
# PM2 logs
pm2 logs ranksage-app

# Nginx logs
tail -f /var/log/nginx/ranksage.in.access.log
tail -f /var/log/nginx/ranksage.in.error.log

# Application logs
tail -f /var/www/ranksage.in/logs/pm2-out.log
tail -f /var/www/ranksage.in/logs/pm2-error.log
```

## 🔍 Troubleshooting

### App Not Starting

```bash
# Check PM2 status
pm2 status

# Check logs
pm2 logs ranksage-app --lines 100

# Check if port is in use
netstat -tulpn | grep 3000

# Test manually
cd /var/www/ranksage.in
node server.js
```

### Database Connection Issues

```bash
# Test database connection
cd /var/www/ranksage.in
npx prisma db pull

# Check .env file
cat .env | grep DATABASE_URL

# Verify database credentials
```

### Nginx 502 Bad Gateway

```bash
# Check if app is running
pm2 status

# Check app logs
pm2 logs ranksage-app

# Test app directly
curl http://localhost:3000

# Check Nginx error log
tail -f /var/log/nginx/ranksage.in.error.log
```

### SSL Certificate Issues

```bash
# Check certificate
certbot certificates

# Renew certificate
certbot renew

# Test renewal
certbot renew --dry-run
```

## 📝 Quick SCP Upload Script

**Create a PowerShell script for easy uploads:**

```powershell
# upload.ps1
$VPS_HOST = "root@148.135.138.15"
$VPS_PATH = "/var/www/ranksage.in"
$LOCAL_PATH = "C:\Users\Lenovo\Downloads\Saas Project"

# Upload folders
scp -r "$LOCAL_PATH\app" "$VPS_HOST`:$VPS_PATH/"
scp -r "$LOCAL_PATH\lib" "$VPS_HOST`:$VPS_PATH/"
scp -r "$LOCAL_PATH\prisma" "$VPS_HOST`:$VPS_PATH/"

# Upload files
scp "$LOCAL_PATH\package.json" "$VPS_HOST`:$VPS_PATH/"
scp "$LOCAL_PATH\package-lock.json" "$VPS_HOST`:$VPS_PATH/"
scp "$LOCAL_PATH\next.config.js" "$VPS_HOST`:$VPS_PATH/"
scp "$LOCAL_PATH\tsconfig.json" "$VPS_HOST`:$VPS_PATH/"
scp "$LOCAL_PATH\server.js" "$VPS_HOST`:$VPS_PATH/"

Write-Host "Upload complete! Now SSH and run: npm install && npm run build && pm2 restart ranksage-app"
```

## ✅ Post-Deployment Checklist

- [ ] Files uploaded to `/var/www/ranksage.in/`
- [ ] Dependencies installed (`npm install`)
- [ ] Prisma Client generated
- [ ] `.env` file created with correct values
- [ ] Application built (`npm run build`)
- [ ] PM2 process running
- [ ] Nginx configured and running
- [ ] SSL certificate installed
- [ ] Firewall configured
- [ ] Domain accessible at `https://ranksage.in`
- [ ] Login page loads correctly
- [ ] Database connection works
- [ ] All features tested

## 🎯 Summary

1. **Upload files** via SCP to `/var/www/ranksage.in/`
2. **SSH into VPS** and install dependencies
3. **Create `.env`** file with environment variables
4. **Build application** (`npm run build`)
5. **Setup PM2** to keep app running
6. **Configure Nginx** as reverse proxy
7. **Install SSL** certificate (Let's Encrypt)
8. **Test** your application

Your app should now be live on `https://ranksage.in`! 🚀

