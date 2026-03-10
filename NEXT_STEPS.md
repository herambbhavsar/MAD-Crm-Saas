# Next Steps After Creating Directory

## 🔐 Current Step: Accept SSH Host Key

**In your terminal, you see:**
```
Are you sure you want to continue connecting (yes/no/[fingerprint])?
```

**Type:** `yes` and press Enter

**Then enter your root password** when prompted (it won't show on screen)

## ✅ After Directory is Created

Once you type `yes` and enter password, the command will:
1. Create `/var/www/ranksage.in/` directory
2. Set permissions (755)
3. List the directory (should be empty)

## 📤 Step 2: Upload Files from Your Local Machine

**Exit the SSH session:**
```bash
exit
```

**Now from your LOCAL Windows machine (PowerShell):**

```powershell
# Navigate to project directory
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload folders
scp -r app root@148.135.138.15:/var/www/ranksage.in/
scp -r lib root@148.135.138.15:/var/www/ranksage.in/
scp -r prisma root@148.135.138.15:/var/www/ranksage.in/

# Upload configuration files
scp package.json root@148.135.138.15:/var/www/ranksage.in/
scp package-lock.json root@148.135.138.15:/var/www/ranksage.in/
scp next.config.js root@148.135.138.15:/var/www/ranksage.in/
scp tsconfig.json root@148.135.138.15:/var/www/ranksage.in/
scp server.js root@148.135.138.15:/var/www/ranksage.in/
scp ecosystem.config.js root@148.135.138.15:/var/www/ranksage.in/
```

**Note:** First SCP upload will also ask for host key verification - type `yes`

## 🔧 Step 3: Setup on VPS (After Upload)

**SSH back into VPS:**
```bash
ssh root@148.135.138.15
```

**Navigate to project:**
```bash
cd /var/www/ranksage.in
```

**Install dependencies:**
```bash
# Install all dependencies (including dev for build)
npm install

# Generate Prisma Client
npx prisma generate
```

**Create .env file:**
```bash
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

**Save:** Ctrl+X, then Y, then Enter

**Build application:**
```bash
npm run build
```

**Setup PM2:**
```bash
# Install PM2 globally
npm install -g pm2

# Create logs directory
mkdir -p logs

# Start application
pm2 start ecosystem.config.js

# Save PM2 configuration
pm2 save

# Setup PM2 to start on boot
pm2 startup
# Follow the command it outputs
```

**Check status:**
```bash
pm2 status
pm2 logs ranksage-app
```

## 🌐 Step 4: Setup Nginx (Reverse Proxy)

**Install Nginx:**
```bash
apt-get update
apt-get install -y nginx
```

**Copy Nginx config:**
```bash
# Upload nginx config from local machine first, or create it manually
nano /etc/nginx/sites-available/ranksage.in
```

**Paste the Nginx configuration** (see `nginx-ranksage.conf` file)

**Enable site:**
```bash
ln -s /etc/nginx/sites-available/ranksage.in /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx
```

## 🔒 Step 5: Setup SSL Certificate

```bash
# Install Certbot
apt-get install -y certbot python3-certbot-nginx

# Get SSL certificate
certbot --nginx -d ranksage.in -d www.ranksage.in
```

## ✅ Step 6: Test Your Application

**Visit:** `https://ranksage.in`

Should see your login page!

## 📋 Quick Checklist

- [ ] Type `yes` to accept SSH host key
- [ ] Enter root password
- [ ] Directory created successfully
- [ ] Exit SSH (`exit`)
- [ ] Upload files from local machine (SCP)
- [ ] SSH back into VPS
- [ ] Install dependencies (`npm install`)
- [ ] Generate Prisma (`npx prisma generate`)
- [ ] Create `.env` file
- [ ] Build application (`npm run build`)
- [ ] Setup PM2
- [ ] Setup Nginx
- [ ] Setup SSL
- [ ] Test application

## 🎯 Right Now - What to Do

1. **In your terminal:** Type `yes` and press Enter
2. **Enter password:** When prompted
3. **Wait for directory creation:** You'll see the directory listing
4. **Type `exit`:** To leave SSH
5. **Then upload files:** Use SCP commands from your local machine

See `VPS_DEPLOYMENT.md` for complete detailed instructions!

