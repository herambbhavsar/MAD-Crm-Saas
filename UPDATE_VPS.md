# How to Update Code on VPS

## 🚀 Quick Update Process

After making changes locally, follow these steps to update your VPS:

## 📤 Method 1: Upload Changed Files Only (Recommended)

### Step 1: Upload Updated Files

**From your local machine (PowerShell):**

```powershell
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload the updated login page
scp app/login/page.tsx root@148.135.138.15:/var/www/ranksage.in/app/login/

# Or upload entire app folder if multiple files changed
scp -r app root@148.135.138.15:/var/www/ranksage.in/
```

### Step 2: Rebuild on VPS

**SSH into VPS:**

```bash
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Rebuild the application
npm run build
```

### Step 3: Restart PM2

```bash
# Restart the application
pm2 restart ranksage-app

# Check status
pm2 status

# View logs to ensure no errors
pm2 logs ranksage-app --lines 50
```

## 📦 Method 2: Full Update (All Files)

### Step 1: Upload All Files

**From your local machine:**

```powershell
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload all folders
scp -r app root@148.135.138.15:/var/www/ranksage.in/
scp -r lib root@148.135.138.15:/var/www/ranksage.in/
scp -r prisma root@148.135.138.15:/var/www/ranksage.in/

# Upload config files
scp package.json root@148.135.138.15:/var/www/ranksage.in/
scp next.config.js root@148.135.138.15:/var/www/ranksage.in/
scp tsconfig.json root@148.135.138.15:/var/www/ranksage.in/
scp server.js root@148.135.138.15:/var/www/ranksage.in/
scp ecosystem.config.js root@148.135.138.15:/var/www/ranksage.in/
```

### Step 2: Update Dependencies (if package.json changed)

**On VPS:**

```bash
cd /var/www/ranksage.in

# Install new dependencies (if any)
npm install

# Generate Prisma Client (if schema changed)
npx prisma generate
```

### Step 3: Rebuild and Restart

```bash
# Rebuild
npm run build

# Restart PM2
pm2 restart ranksage-app

# Check status
pm2 status
```

## 🔄 Method 3: Using Git (Best for Regular Updates)

### Step 1: Push to Git Repository

**On your local machine:**

```bash
cd "C:\Users\Lenovo\Downloads\Saas Project"
git add .
git commit -m "Update login redirect logic"
git push origin main
```

### Step 2: Pull on VPS

**SSH into VPS:**

```bash
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Pull latest changes
git pull origin main

# Install new dependencies (if any)
npm install

# Generate Prisma (if schema changed)
npx prisma generate

# Rebuild
npm run build

# Restart
pm2 restart ranksage-app
```

## 📋 Complete Update Checklist

### For Single File Update (e.g., login page):

- [ ] Upload changed file(s) via SCP
- [ ] SSH into VPS
- [ ] Navigate to project directory
- [ ] Rebuild: `npm run build`
- [ ] Restart PM2: `pm2 restart ranksage-app`
- [ ] Check logs: `pm2 logs ranksage-app`
- [ ] Test in browser

### For Multiple Files Update:

- [ ] Upload all changed files/folders via SCP
- [ ] SSH into VPS
- [ ] Install dependencies: `npm install` (if package.json changed)
- [ ] Generate Prisma: `npx prisma generate` (if schema changed)
- [ ] Rebuild: `npm run build`
- [ ] Restart PM2: `pm2 restart ranksage-app`
- [ ] Check status: `pm2 status`
- [ ] Test in browser

## 🎯 Quick Update Script

**Create a PowerShell script for quick updates:**

```powershell
# update-vps.ps1
$VPS_HOST = "root@148.135.138.15"
$VPS_PATH = "/var/www/ranksage.in"
$LOCAL_PATH = "C:\Users\Lenovo\Downloads\Saas Project"

Write-Host "=== Updating VPS ===" -ForegroundColor Cyan

# Upload app folder
Write-Host "Uploading app folder..." -ForegroundColor Yellow
scp -r "$LOCAL_PATH\app" "${VPS_HOST}:${VPS_PATH}/"

# Upload lib folder
Write-Host "Uploading lib folder..." -ForegroundColor Yellow
scp -r "$LOCAL_PATH\lib" "${VPS_HOST}:${VPS_PATH}/"

# Upload config files
Write-Host "Uploading config files..." -ForegroundColor Yellow
scp "$LOCAL_PATH\package.json" "${VPS_HOST}:${VPS_PATH}/"
scp "$LOCAL_PATH\next.config.js" "${VPS_HOST}:${VPS_PATH}/"
scp "$LOCAL_PATH\tsconfig.json" "${VPS_HOST}:${VPS_PATH}/"
scp "$LOCAL_PATH\server.js" "${VPS_HOST}:${VPS_PATH}/"

Write-Host "`n=== Upload Complete! ===" -ForegroundColor Green
Write-Host "`nNow SSH into VPS and run:" -ForegroundColor Yellow
Write-Host "  cd $VPS_PATH" -ForegroundColor Gray
Write-Host "  npm run build" -ForegroundColor Gray
Write-Host "  pm2 restart ranksage-app" -ForegroundColor Gray
```

## ⚡ One-Liner Update (Single File)

**For quick single file updates:**

```powershell
# Upload and rebuild in one go
scp app/login/page.tsx root@148.135.138.15:/var/www/ranksage.in/app/login/ && ssh root@148.135.138.15 "cd /var/www/ranksage.in && npm run build && pm2 restart ranksage-app"
```

## 🔍 Verify Update

**After updating, verify:**

1. **Check PM2 status:**
   ```bash
   pm2 status
   ```

2. **Check logs:**
   ```bash
   pm2 logs ranksage-app --lines 50
   ```

3. **Test in browser:**
   - Visit: `https://ranksage.in`
   - Test the updated feature
   - Check browser console for errors

## 🐛 Troubleshooting

### Build Fails

```bash
# Check for errors
npm run build

# If Prisma errors:
npx prisma generate

# If dependency errors:
rm -rf node_modules package-lock.json
npm install
npm run build
```

### PM2 Won't Restart

```bash
# Stop and start
pm2 stop ranksage-app
pm2 start ecosystem.config.js

# Or delete and recreate
pm2 delete ranksage-app
pm2 start ecosystem.config.js
pm2 save
```

### Changes Not Reflecting

```bash
# Clear Next.js cache
rm -rf .next

# Rebuild
npm run build

# Restart
pm2 restart ranksage-app

# Check if port is correct
netstat -tulpn | grep 3000
```

## 📝 Update Workflow Summary

**For your current login page update:**

```powershell
# 1. Upload file
scp app/login/page.tsx root@148.135.138.15:/var/www/ranksage.in/app/login/

# 2. SSH and rebuild
ssh root@148.135.138.15
cd /var/www/ranksage.in
npm run build
pm2 restart ranksage-app
pm2 logs ranksage-app --lines 20
```

**Then test:** Visit `https://ranksage.in/login` and login to verify redirect works!

## 💡 Tips

1. **Always rebuild** after uploading code changes
2. **Check PM2 logs** after restart to catch errors early
3. **Test immediately** after update
4. **Keep backups** of working versions
5. **Use Git** for version control and easier updates

## 🎯 Quick Reference

**Single file update:**
```bash
scp file.js root@148.135.138.15:/var/www/ranksage.in/path/
ssh root@148.135.138.15 "cd /var/www/ranksage.in && npm run build && pm2 restart ranksage-app"
```

**Full update:**
```bash
scp -r app lib root@148.135.138.15:/var/www/ranksage.in/
ssh root@148.135.138.15 "cd /var/www/ranksage.in && npm install && npm run build && pm2 restart ranksage-app"
```

Your VPS will be updated! 🚀

