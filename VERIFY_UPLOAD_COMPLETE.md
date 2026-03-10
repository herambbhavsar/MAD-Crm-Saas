# Complete Upload Verification Guide

## 🔍 How to Verify Uploads

### Method 1: Run Verification Script on VPS

**SSH into VPS and run:**

```bash
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Upload the verification script first
# Or create it directly on VPS:

cat > verify-upload.sh << 'EOF'
#!/bin/bash
cd /var/www/ranksage.in
echo "=== UPLOAD VERIFICATION ==="
echo ""
echo "Folders:"
[ -d "app" ] && echo "  ✅ app/" || echo "  ❌ app/ MISSING"
[ -d "lib" ] && echo "  ✅ lib/" || echo "  ❌ lib/ MISSING"
[ -d "prisma" ] && echo "  ✅ prisma/" || echo "  ❌ prisma/ MISSING"
echo ""
echo "Files:"
[ -f "package.json" ] && echo "  ✅ package.json" || echo "  ❌ package.json MISSING"
[ -f "server.js" ] && echo "  ✅ server.js" || echo "  ❌ server.js MISSING"
[ -f "app/login/page.tsx" ] && echo "  ✅ app/login/page.tsx" || echo "  ❌ app/login/page.tsx MISSING"
[ -f "lib/session.ts" ] && echo "  ✅ lib/session.ts" || echo "  ❌ lib/session.ts MISSING"
echo ""
echo "File Counts:"
echo "  app/: $(find app -type f 2>/dev/null | wc -l) files"
echo "  lib/: $(find lib -type f 2>/dev/null | wc -l) files"
EOF

chmod +x verify-upload.sh
./verify-upload.sh
```

### Method 2: Manual Verification

**Check each item:**

```bash
cd /var/www/ranksage.in

# Check folders
ls -la | grep -E "^d.*app|^d.*lib|^d.*prisma"

# Check main files
ls -la package.json server.js next.config.js tsconfig.json ecosystem.config.js

# Check login page
ls -la app/login/page.tsx

# Check lib files
ls -la lib/*.ts

# Count files
find app -type f | wc -l
find lib -type f | wc -l
find prisma -type f | wc -l
```

### Method 3: Compare with Local

**On your local machine (PowerShell):**

```powershell
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Count files locally
Write-Host "Local File Counts:"
Write-Host "  app/: $((Get-ChildItem -Path app -Recurse -File).Count) files"
Write-Host "  lib/: $((Get-ChildItem -Path lib -Recurse -File).Count) files"
Write-Host "  prisma/: $((Get-ChildItem -Path prisma -Recurse -File).Count) files"
```

**On VPS:**

```bash
cd /var/www/ranksage.in
echo "VPS File Counts:"
echo "  app/: $(find app -type f 2>/dev/null | wc -l) files"
echo "  lib/: $(find lib -type f 2>/dev/null | wc -l) files"
echo "  prisma/: $(find prisma -type f 2>/dev/null | wc -l) files"
```

**Compare the numbers - they should match!**

## 📋 Expected File Structure

**Your VPS should have:**

```
/var/www/ranksage.in/
├── app/
│   ├── login/
│   │   └── page.tsx          ✅ CRITICAL
│   ├── admin/
│   ├── api/
│   ├── client/
│   ├── leads/
│   ├── salesperson/
│   ├── layout.tsx
│   └── page.tsx
├── lib/
│   ├── auth.ts               ✅ CRITICAL
│   ├── session.ts            ✅ CRITICAL (recently updated)
│   ├── middleware.ts
│   └── prisma.ts
├── prisma/
│   └── schema.prisma
├── package.json              ✅ CRITICAL
├── server.js                  ✅ CRITICAL
├── next.config.js
├── tsconfig.json
└── ecosystem.config.js
```

## 🔍 Quick Verification Commands

**Run these on VPS:**

```bash
cd /var/www/ranksage.in

# Quick check
echo "=== Quick Check ==="
test -d app && test -d lib && test -d prisma && test -f package.json && test -f server.js && test -f app/login/page.tsx && echo "✅ All critical files present" || echo "❌ Some files missing"

# Detailed check
echo ""
echo "=== Detailed Check ==="
ls -la app/login/page.tsx lib/session.ts package.json server.js 2>&1
```

## 🐛 Common Upload Issues

### Issue 1: Files Uploaded But Empty

**Check file sizes:**

```bash
# Check if files have content
wc -l app/login/page.tsx
wc -l lib/session.ts

# Should show line counts (not 0)
```

**Fix:** Re-upload the files

### Issue 2: Wrong Permissions

**Check permissions:**

```bash
ls -la app/login/page.tsx
# Should show readable (r-- or rw-)
```

**Fix:**
```bash
chmod -R 755 app lib prisma
chmod 644 package.json server.js *.tsx *.ts
```

### Issue 3: Files in Wrong Location

**Check structure:**

```bash
# Login page should be here:
ls -la app/login/page.tsx

# Not here:
ls -la login/page.tsx  # Wrong!
```

### Issue 4: Partial Upload

**Check if folders are complete:**

```bash
# Check app structure
ls -la app/
ls -la app/login/
ls -la app/api/

# Check lib structure
ls -la lib/
```

## 🔄 Re-Upload Missing Files

**If files are missing, re-upload from local:**

**From your local machine (PowerShell):**

```powershell
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload specific missing file
scp app/login/page.tsx root@148.135.138.15:/var/www/ranksage.in/app/login/

# Or upload entire folder
scp -r app root@148.135.138.15:/var/www/ranksage.in/
scp -r lib root@148.135.138.15:/var/www/ranksage.in/
```

## ✅ Complete Verification Checklist

**Run this on VPS:**

```bash
cd /var/www/ranksage.in

echo "=== COMPLETE VERIFICATION ==="
echo ""
echo "Folders:"
[ -d "app" ] && echo "✅ app/" || echo "❌ app/"
[ -d "lib" ] && echo "✅ lib/" || echo "❌ lib/"
[ -d "prisma" ] && echo "✅ prisma/" || echo "❌ prisma/"
echo ""
echo "Critical Files:"
[ -f "package.json" ] && echo "✅ package.json" || echo "❌ package.json"
[ -f "server.js" ] && echo "✅ server.js" || echo "❌ server.js"
[ -f "app/login/page.tsx" ] && echo "✅ app/login/page.tsx" || echo "❌ app/login/page.tsx"
[ -f "lib/session.ts" ] && echo "✅ lib/session.ts" || echo "❌ lib/session.ts"
[ -f "lib/auth.ts" ] && echo "✅ lib/auth.ts" || echo "❌ lib/auth.ts"
echo ""
echo "File Counts:"
echo "  app/: $(find app -type f 2>/dev/null | wc -l) files"
echo "  lib/: $(find lib -type f 2>/dev/null | wc -l) files"
echo ""
echo "Key File Sizes:"
[ -f "app/login/page.tsx" ] && echo "  login page: $(wc -l < app/login/page.tsx) lines" || echo "  login page: MISSING"
[ -f "lib/session.ts" ] && echo "  session.ts: $(wc -l < lib/session.ts) lines" || echo "  session.ts: MISSING"
```

## 🎯 What to Check

**Most important files to verify:**

1. ✅ `app/login/page.tsx` - Login page (recently updated)
2. ✅ `lib/session.ts` - Session handling (recently fixed)
3. ✅ `app/api/auth/login/route.ts` - Login API (recently fixed)
4. ✅ `package.json` - Dependencies
5. ✅ `server.js` - Custom server

**If any of these are missing or outdated, re-upload them!**

## 📤 Quick Re-Upload Script

**If files are missing, use this PowerShell script:**

```powershell
# re-upload-critical.ps1
$VPS = "root@148.135.138.15"
$PATH = "/var/www/ranksage.in"
$LOCAL = "C:\Users\Lenovo\Downloads\Saas Project"

Write-Host "Re-uploading critical files..." -ForegroundColor Yellow

# Upload critical files
scp "$LOCAL\app\login\page.tsx" "${VPS}:${PATH}/app/login/"
scp "$LOCAL\lib\session.ts" "${VPS}:${PATH}/lib/"
scp "$LOCAL\app\api\auth\login\route.ts" "${VPS}:${PATH}/app/api/auth/login/"
scp "$LOCAL\app\api\auth\register\route.ts" "${VPS}:${PATH}/app/api/auth/register/"

Write-Host "Done! Now rebuild on VPS: npm run build && pm2 restart ranksage-app" -ForegroundColor Green
```

Run the verification script on your VPS to see what's missing!

