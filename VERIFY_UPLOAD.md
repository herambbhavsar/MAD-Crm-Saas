# How to Verify All Files Are Uploaded

## 🔍 Method 1: SSH and Check Files (Recommended)

**SSH into your VPS:**

```bash
ssh root@148.135.138.15
```

**Navigate to project directory:**

```bash
cd /var/www/ranksage.in
```

**List all files and folders:**

```bash
# List all items with details
ls -la

# List only folders
ls -d */

# List with tree view (if tree is installed)
tree
# Or install tree: apt-get install tree
```

**Check specific folders:**

```bash
# Check app folder
ls -la app/

# Check lib folder
ls -la lib/

# Check prisma folder
ls -la prisma/
```

**Check specific files:**

```bash
# Check if package.json exists
ls -la package.json

# Check if server.js exists
ls -la server.js

# Check if next.config.js exists
ls -la next.config.js
```

## ✅ Complete Verification Checklist

**Run these commands to verify everything:**

```bash
cd /var/www/ranksage.in

# Check main files
echo "=== Main Files ==="
ls -la package.json server.js next.config.js tsconfig.json ecosystem.config.js

# Check folders
echo "=== Folders ==="
ls -d app/ lib/ prisma/

# Check app folder structure
echo "=== App Folder ==="
ls -la app/

# Check lib folder
echo "=== Lib Folder ==="
ls -la lib/

# Check prisma folder
echo "=== Prisma Folder ==="
ls -la prisma/
```

## 📋 Expected Files and Folders

**Required Folders:**
- ✅ `app/` - Application pages and API routes
- ✅ `lib/` - Library files (auth, prisma, middleware, session)
- ✅ `prisma/` - Prisma schema and migrations

**Required Files:**
- ✅ `package.json` - Dependencies and scripts
- ✅ `package-lock.json` - Lock file (optional but recommended)
- ✅ `next.config.js` - Next.js configuration
- ✅ `tsconfig.json` - TypeScript configuration
- ✅ `server.js` - Custom Node.js server
- ✅ `ecosystem.config.js` - PM2 configuration

## 🔍 Method 2: Compare File Counts

**On your LOCAL machine (PowerShell):**

```powershell
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Count files in app folder
(Get-ChildItem -Path app -Recurse -File).Count

# Count files in lib folder
(Get-ChildItem -Path lib -Recurse -File).Count

# Count files in prisma folder
(Get-ChildItem -Path prisma -Recurse -File).Count
```

**On VPS (SSH):**

```bash
cd /var/www/ranksage.in

# Count files in app folder
find app -type f | wc -l

# Count files in lib folder
find lib -type f | wc -l

# Count files in prisma folder
find prisma -type f | wc -l
```

**Compare the numbers** - they should match!

## 🔍 Method 3: Check File Sizes

**On VPS:**

```bash
cd /var/www/ranksage.in

# Show file sizes
du -sh app/ lib/ prisma/
du -sh package.json server.js next.config.js

# Detailed size breakdown
du -h --max-depth=1
```

## 🔍 Method 4: Verify Specific Important Files

**Check critical files exist:**

```bash
cd /var/www/ranksage.in

# Check package.json
test -f package.json && echo "✅ package.json exists" || echo "❌ package.json missing"

# Check server.js
test -f server.js && echo "✅ server.js exists" || echo "❌ server.js missing"

# Check next.config.js
test -f next.config.js && echo "✅ next.config.js exists" || echo "❌ next.config.js missing"

# Check app folder
test -d app && echo "✅ app folder exists" || echo "❌ app folder missing"

# Check lib folder
test -d lib && echo "✅ lib folder exists" || echo "❌ lib folder missing"

# Check prisma folder
test -d prisma && echo "✅ prisma folder exists" || echo "❌ prisma folder missing"
```

## 🔍 Method 5: Quick Verification Script

**Create a verification script on VPS:**

```bash
cd /var/www/ranksage.in

# Create verification script
cat > verify-upload.sh << 'EOF'
#!/bin/bash
echo "=== Verifying Upload ==="
echo ""

# Check folders
echo "Checking folders..."
[ -d "app" ] && echo "✅ app/" || echo "❌ app/ MISSING"
[ -d "lib" ] && echo "✅ lib/" || echo "❌ lib/ MISSING"
[ -d "prisma" ] && echo "✅ prisma/" || echo "❌ prisma/ MISSING"
echo ""

# Check files
echo "Checking files..."
[ -f "package.json" ] && echo "✅ package.json" || echo "❌ package.json MISSING"
[ -f "server.js" ] && echo "✅ server.js" || echo "❌ server.js MISSING"
[ -f "next.config.js" ] && echo "✅ next.config.js" || echo "❌ next.config.js MISSING"
[ -f "tsconfig.json" ] && echo "✅ tsconfig.json" || echo "❌ tsconfig.json MISSING"
[ -f "ecosystem.config.js" ] && echo "✅ ecosystem.config.js" || echo "❌ ecosystem.config.js MISSING"
echo ""

# Count files
echo "File counts:"
echo "  app/: $(find app -type f 2>/dev/null | wc -l) files"
echo "  lib/: $(find lib -type f 2>/dev/null | wc -l) files"
echo "  prisma/: $(find prisma -type f 2>/dev/null | wc -l) files"
echo ""

echo "=== Verification Complete ==="
EOF

# Make it executable
chmod +x verify-upload.sh

# Run it
./verify-upload.sh
```

## 📊 Expected Structure

**Your VPS should have this structure:**

```
/var/www/ranksage.in/
├── app/
│   ├── admin/
│   ├── api/
│   ├── client/
│   ├── leads/
│   ├── login/
│   ├── salesperson/
│   ├── layout.tsx
│   └── page.tsx
├── lib/
│   ├── auth.ts
│   ├── middleware.ts
│   ├── prisma.ts
│   └── session.ts
├── prisma/
│   ├── migrations/
│   └── schema.prisma
├── package.json
├── package-lock.json
├── next.config.js
├── tsconfig.json
├── server.js
└── ecosystem.config.js
```

## 🚨 Common Issues

### Missing Files

**If files are missing:**

```bash
# Check what's actually there
cd /var/www/ranksage.in
ls -la

# Re-upload missing files from local machine
# Use SCP commands again
```

### Wrong Permissions

**If files exist but have wrong permissions:**

```bash
cd /var/www/ranksage.in
chmod -R 755 app lib prisma
chmod 644 package.json server.js next.config.js
```

### Empty Folders

**If folders exist but are empty:**

```bash
# Check if folders are empty
ls -la app/
ls -la lib/
ls -la prisma/

# If empty, re-upload using SCP with -r flag
```

## ✅ Quick Verification Command

**One-liner to check everything:**

```bash
cd /var/www/ranksage.in && echo "=== Files ===" && ls -1 package.json server.js next.config.js tsconfig.json ecosystem.config.js 2>/dev/null | wc -l && echo "=== Folders ===" && ls -d app/ lib/ prisma/ 2>/dev/null | wc -l && echo "=== App Files ===" && find app -type f 2>/dev/null | wc -l && echo "=== Lib Files ===" && find lib -type f 2>/dev/null | wc -l && echo "=== Prisma Files ===" && find prisma -type f 2>/dev/null | wc -l
```

## 📝 Verification Checklist

- [ ] SSH into VPS
- [ ] Navigate to `/var/www/ranksage.in`
- [ ] Check `app/` folder exists and has files
- [ ] Check `lib/` folder exists and has files
- [ ] Check `prisma/` folder exists and has files
- [ ] Check `package.json` exists
- [ ] Check `server.js` exists
- [ ] Check `next.config.js` exists
- [ ] Check `tsconfig.json` exists
- [ ] Check `ecosystem.config.js` exists
- [ ] Compare file counts with local machine
- [ ] Verify file sizes are reasonable

## 🎯 Quick Test

**Run this on VPS:**

```bash
cd /var/www/ranksage.in
ls -la
```

**You should see:**
- `app/` (directory)
- `lib/` (directory)
- `prisma/` (directory)
- `package.json` (file)
- `server.js` (file)
- `next.config.js` (file)
- `tsconfig.json` (file)
- `ecosystem.config.js` (file)

If all these are present, your upload is complete! ✅

