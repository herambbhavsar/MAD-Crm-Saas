# Hostinger Upload & Deployment Guide - Step by Step

## 📋 Pre-Upload Checklist

Before uploading, ensure you have:

- [x] ✅ `server.js` file (custom Node.js server)
- [x] ✅ `.htaccess` file (for routing)
- [x] ✅ `package.json` with correct start script
- [x] ✅ Production build tested locally
- [x] ✅ Environment variables ready
- [x] ✅ Database credentials from Hostinger

## 🚀 Step-by-Step Upload Process

### Step 1: Build Your Project Locally

**On your local machine:**

```bash
# Navigate to project directory
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Install dependencies (if not done)
npm install

# Build for production
npm run build
```

**Verify build succeeded:**
- Check for `.next` folder
- No build errors in terminal

### Step 2: Prepare Files for Upload

**Files to UPLOAD:**
- ✅ All source files (`/app`, `/lib`, `/prisma`, etc.)
- ✅ `package.json`
- ✅ `package-lock.json` (if exists)
- ✅ `next.config.js`
- ✅ `tsconfig.json`
- ✅ `server.js`
- ✅ `.htaccess`
- ✅ `vercel.json` (optional, won't hurt)
- ✅ `prisma/schema.prisma`
- ✅ All other config files

**Files to EXCLUDE (don't upload):**
- ❌ `node_modules/` (will install on server)
- ❌ `.next/` (will rebuild on server)
- ❌ `.env` (set in Hostinger panel)
- ❌ `.git/` (if not using Git deployment)
- ❌ `*.log` files

### Step 3: Connect to Hostinger via FTP

**Option A: Using FileZilla (Recommended)**

1. **Download FileZilla:** https://filezilla-project.org
2. **Get FTP credentials from Hostinger:**
   - Log in to Hostinger hPanel
   - Go to **"FTP Accounts"** or **"File Manager"**
   - Note your FTP host, username, and password

3. **Connect to FTP:**
   - **Host:** `ftp.yourdomain.com` or IP provided by Hostinger
   - **Username:** Your FTP username
   - **Password:** Your FTP password
   - **Port:** 21 (default)

4. **Navigate to upload directory:**
   - Usually: `/public_html/` or `/domains/ranksage.in/public_html/`
   - Or create subdirectory: `/public_html/app/` (if you prefer)

5. **Upload files:**
   - Drag and drop all files (except excluded ones)
   - Wait for upload to complete

**Option B: Using Hostinger File Manager**

1. **Log in to Hostinger hPanel**
2. **Go to File Manager**
3. **Navigate to:** `public_html/` or your domain folder
4. **Upload files:**
   - Click **"Upload"**
   - Select all files (except excluded ones)
   - Wait for upload

### Step 4: Connect via SSH (Required for Node.js)

**Get SSH credentials:**

1. **Log in to Hostinger hPanel**
2. **Go to:** **"SSH Access"** or **"Advanced"** → **"SSH"**
3. **Note your SSH details:**
   - Host: `ssh.hostinger.com` (or similar)
   - Port: Usually `65002` or `22`
   - Username: Your Hostinger username
   - Password: Your Hostinger password

**Connect via SSH:**

**Windows (PowerShell or Command Prompt):**
```bash
ssh your_username@ssh.hostinger.com -p 65002
```

**Or use PuTTY:**
- Download PuTTY: https://www.putty.org
- Enter host and port
- Connect and login

### Step 5: Install Dependencies on Server

**Once connected via SSH:**

```bash
# Navigate to your project directory
cd ~/domains/ranksage.in/public_html
# OR
cd ~/public_html
# (adjust path based on where you uploaded files)

# Install Node.js dependencies
npm install --production

# Generate Prisma Client
npx prisma generate

# Verify Prisma Client generated
ls -la node_modules/.prisma/client
```

### Step 6: Set Environment Variables in Hostinger

**In Hostinger hPanel:**

1. **Go to:** **"Node.js"** section
2. **Find your app** (or create new)
3. **Go to:** **"Environment Variables"** or **"Settings"**
4. **Add these variables:**

```
NODE_ENV=production
PORT=3000
DATABASE_URL=mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas
JWT_SECRET=[generate new strong secret - see below]
NEXT_PUBLIC_APP_URL=https://ranksage.in
```

**Generate JWT_SECRET (run locally):**
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```
Copy the output and use it as `JWT_SECRET` value.

### Step 7: Configure Node.js App in Hostinger

**In Hostinger hPanel → Node.js:**

1. **Create/Select Node.js App:**
   - Click **"Create Node.js App"** (if new)
   - Or select existing app

2. **Configure App Settings:**
   - **App Name:** `saas-mvp` or `ranksage-app`
   - **Node.js Version:** Select latest LTS (e.g., 18.x or 20.x)
   - **Application Root:** `/domains/ranksage.in/public_html` (or your upload path)
   - **Application Startup File:** `server.js`
   - **Application URL:** `https://ranksage.in` (or leave auto)
   - **Port:** `3000` (or port shown by Hostinger)

3. **Link Domain:**
   - In app settings, find **"Domain"** section
   - Add: `ranksage.in`
   - Save

4. **Start/Restart App:**
   - Click **"Start"** or **"Restart"**
   - Wait for app to start (30-60 seconds)

### Step 8: Verify Database Connection

**Via SSH, test database connection:**

```bash
# Navigate to project directory
cd ~/domains/ranksage.in/public_html

# Test Prisma connection
npx prisma db pull
# Should connect successfully

# If schema needs sync (optional):
npx prisma db push
# Only if you made schema changes
```

### Step 9: Enable SSL Certificate

**In Hostinger hPanel:**

1. **Go to:** **"SSL"** or **"Security"**
2. **Select domain:** `ranksage.in`
3. **Click:** **"Install SSL"** or **"Enable SSL"**
4. **Wait:** 5-15 minutes for activation
5. **Enable:** **"Force HTTPS"** or **"HTTPS Redirect"**

### Step 10: Test Your Application

1. **Visit:** `https://ranksage.in`
2. **Check:**
   - ✅ Login page loads
   - ✅ SSL certificate active (green lock)
   - ✅ Can login with test credentials
   - ✅ All features work

## 🔍 Troubleshooting

### App Not Starting

**Check logs:**
```bash
# Via SSH
cd ~/domains/ranksage.in/public_html
npm start
# Check for errors
```

**Common issues:**
- Port conflict: Change `PORT` in environment variables
- Missing dependencies: Run `npm install` again
- Prisma not generated: Run `npx prisma generate`

### Database Connection Error

**Check:**
- `DATABASE_URL` is correct in environment variables
- Password is URL-encoded (`@` → `%40`)
- Database allows external connections
- Database credentials are correct

### 404 Errors on Routes

**Check:**
- `.htaccess` is uploaded
- Node.js app is running
- Domain is linked to Node.js app
- Reverse proxy is configured (usually automatic)

### SSL Not Working

**Check:**
- SSL certificate is installed
- DNS is pointing to Hostinger
- Wait 15-30 minutes for activation
- Clear browser cache

## 📝 Quick Command Reference

**Via SSH:**

```bash
# Navigate to project
cd ~/domains/ranksage.in/public_html

# Install dependencies
npm install --production

# Generate Prisma
npx prisma generate

# Test build (optional)
npm run build

# Start app manually (for testing)
npm start

# Check Node.js version
node --version

# Check npm version
npm --version

# View app logs (if available)
pm2 logs
# OR check Hostinger Node.js logs in hPanel
```

## ✅ Post-Deployment Checklist

- [ ] App is running in Hostinger Node.js manager
- [ ] Environment variables are set correctly
- [ ] Domain `ranksage.in` is linked
- [ ] SSL certificate is active
- [ ] Can access `https://ranksage.in`
- [ ] Login page loads correctly
- [ ] Can login with test credentials
- [ ] Database connection works
- [ ] All features tested and working

## 🎯 Summary

1. **Build locally:** `npm run build`
2. **Upload files** via FTP (exclude `node_modules`, `.next`, `.env`)
3. **Connect via SSH**
4. **Install dependencies:** `npm install --production`
5. **Generate Prisma:** `npx prisma generate`
6. **Set environment variables** in Hostinger hPanel
7. **Configure Node.js app** in Hostinger
8. **Start app** in Hostinger Node.js manager
9. **Enable SSL** for domain
10. **Test** your application

## 💡 Tips

- **Keep local `.env` separate:** Never upload `.env` file
- **Test build locally first:** Ensure `npm run build` works
- **Monitor logs:** Check Hostinger Node.js logs for errors
- **Backup database:** Before making changes
- **Use Git (optional):** Can deploy via Git if preferred

Your app should now be live on `https://ranksage.in`! 🎉

