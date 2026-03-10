# Next Steps After Files Are Uploaded

## ✅ Step 1: Verify Files Are Uploaded

**On VPS, run:**

```bash
cd /var/www/ranksage.in
ls -la
```

**You should see:**
- `app/` folder
- `lib/` folder
- `prisma/` folder
- `package.json`
- `server.js`
- `next.config.js`
- `tsconfig.json`
- `ecosystem.config.js`

## 📦 Step 2: Install Dependencies

**On VPS:**

```bash
cd /var/www/ranksage.in

# Install all dependencies (including dev dependencies for build)
npm install
```

**This will take a few minutes.** Wait for it to complete.

## 🔧 Step 3: Generate Prisma Client

```bash
# Generate Prisma Client
npx prisma generate
```

**Verify it worked:**
```bash
ls -la node_modules/.prisma/client
```

## 🔐 Step 4: Create .env File

**Create environment file:**

```bash
nano .env
```

**Add these variables (copy and paste):**

```env
NODE_ENV=production
PORT=3000
DATABASE_URL=mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas
JWT_SECRET=cb43d3bf2743fe43137aac84e748e90f69b056b48d8da8cccd55ed6ca3066b7b
NEXT_PUBLIC_APP_URL=https://ranksage.in
```

**To save in nano:**
- Press `Ctrl + X`
- Press `Y` (to confirm)
- Press `Enter`

**Verify .env was created:**
```bash
cat .env
```

## 🏗️ Step 5: Build the Application

```bash
cd /var/www/ranksage.in

# Build Next.js application
npm run build
```

**This will take 2-5 minutes.** Wait for "Compiled successfully" message.

**Verify build:**
```bash
ls -la .next
```

## 🚀 Step 6: Setup PM2 (Process Manager)

**Install PM2 globally:**

```bash
npm install -g pm2
```

**Create logs directory:**

```bash
mkdir -p /var/www/ranksage.in/logs
```

**Start application with PM2:**

```bash
cd /var/www/ranksage.in
pm2 start ecosystem.config.js
```

**Check status:**

```bash
pm2 status
```

**You should see `ranksage-app` running.**

**View logs:**

```bash
pm2 logs ranksage-app
```

**Save PM2 configuration:**

```bash
pm2 save
```

**Setup PM2 to start on boot:**

```bash
pm2 startup
```

**Follow the command it outputs** (usually something like `sudo env PATH=... pm2 startup systemd -u root --hp /root`)

## 🌐 Step 7: Setup Nginx (Reverse Proxy)

**Install Nginx:**

```bash
apt-get update
apt-get install -y nginx
```

**Create Nginx configuration:**

```bash
nano /etc/nginx/sites-available/ranksage.in
```

**Paste this configuration:**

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

    # SSL Certificate (will be set by certbot)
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

**Save:** `Ctrl + X`, then `Y`, then `Enter`

**Enable the site:**

```bash
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
```

**Test Nginx configuration:**

```bash
nginx -t
```

**If test passes, reload Nginx:**

```bash
systemctl reload nginx
```

## 🔒 Step 8: Setup SSL Certificate

**Install Certbot:**

```bash
apt-get install -y certbot python3-certbot-nginx
```

**Get SSL certificate:**

```bash
certbot --nginx -d ranksage.in -d www.ranksage.in
```

**Follow the prompts:**
- Enter your email address
- Agree to terms (type `A` for Agree)
- Choose to redirect HTTP to HTTPS (type `2` or `1`)

**Wait for certificate to be issued** (usually 1-2 minutes)

**Test SSL renewal:**

```bash
certbot renew --dry-run
```

## ✅ Step 9: Test Your Application

**1. Check PM2 is running:**

```bash
pm2 status
```

**2. Check Nginx is running:**

```bash
systemctl status nginx
```

**3. Test locally on server:**

```bash
curl http://localhost:3000
```

**Should return HTML content.**

**4. Visit in browser:**

Open: `https://ranksage.in`

**You should see your login page!**

## 🔍 Troubleshooting

### App Not Starting

```bash
# Check PM2 logs
pm2 logs ranksage-app --lines 50

# Restart app
pm2 restart ranksage-app

# Check if port 3000 is in use
netstat -tulpn | grep 3000
```

### Database Connection Error

```bash
# Test database connection
cd /var/www/ranksage.in
npx prisma db pull

# Check .env file
cat .env | grep DATABASE_URL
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
```

## 📋 Complete Checklist

- [ ] Files uploaded to `/var/www/ranksage.in/`
- [ ] Dependencies installed (`npm install`)
- [ ] Prisma Client generated (`npx prisma generate`)
- [ ] `.env` file created with correct values
- [ ] Application built (`npm run build`)
- [ ] PM2 installed and app started
- [ ] PM2 configured to start on boot
- [ ] Nginx installed and configured
- [ ] SSL certificate installed
- [ ] Domain accessible at `https://ranksage.in`
- [ ] Login page loads correctly
- [ ] Can login with test credentials

## 🎯 Quick Command Summary

```bash
# 1. Install dependencies
cd /var/www/ranksage.in && npm install

# 2. Generate Prisma
npx prisma generate

# 3. Create .env (use nano)
nano .env

# 4. Build
npm run build

# 5. Setup PM2
npm install -g pm2
mkdir -p logs
pm2 start ecosystem.config.js
pm2 save
pm2 startup

# 6. Setup Nginx
apt-get update && apt-get install -y nginx
nano /etc/nginx/sites-available/ranksage.in
# (paste config, save)
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx

# 7. Setup SSL
apt-get install -y certbot python3-certbot-nginx
certbot --nginx -d ranksage.in -d www.ranksage.in

# 8. Test
pm2 status
curl http://localhost:3000
# Visit https://ranksage.in
```

## 🎉 You're Done!

Once all steps are complete, your application will be live at `https://ranksage.in`!

