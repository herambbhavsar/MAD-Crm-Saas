# How to Upload Files Using SSH/SCP

## 🔐 Your VPS Details

- **Host:** `148.135.138.15`
- **User:** `root`
- **Path:** `/var/www/ranksage.in/`

## 📤 Method 1: Using SCP (Secure Copy) - Recommended

SCP uses SSH to securely copy files. It's built into Windows 10/11.

### Basic SCP Command Format

```powershell
scp [options] source_file user@host:destination_path
```

### Upload Single File

**From PowerShell (in project directory):**

```powershell
# Navigate to project directory
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload package.json
scp package.json root@148.135.138.15:/var/www/ranksage.in/

# Upload other files
scp server.js root@148.135.138.15:/var/www/ranksage.in/
scp next.config.js root@148.135.138.15:/var/www/ranksage.in/
scp tsconfig.json root@148.135.138.15:/var/www/ranksage.in/
scp ecosystem.config.js root@148.135.138.15:/var/www/ranksage.in/
```

### Upload Entire Folder

```powershell
# Upload app folder (recursive)
scp -r app root@148.135.138.15:/var/www/ranksage.in/

# Upload lib folder
scp -r lib root@148.135.138.15:/var/www/ranksage.in/

# Upload prisma folder
scp -r prisma root@148.135.138.15:/var/www/ranksage.in/
```

### Upload Multiple Files at Once

```powershell
# Upload all config files
scp package.json package-lock.json next.config.js tsconfig.json server.js ecosystem.config.js root@148.135.138.15:/var/www/ranksage.in/
```

## 📦 Complete Upload Sequence

**Step-by-step upload all project files:**

```powershell
# 1. Navigate to project directory
cd "C:\Users\Lenovo\Downloads\Saas Project"

# 2. Upload folders first
scp -r app root@148.135.138.15:/var/www/ranksage.in/
scp -r lib root@148.135.138.15:/var/www/ranksage.in/
scp -r prisma root@148.135.138.15:/var/www/ranksage.in/

# 3. Upload configuration files
scp package.json root@148.135.138.15:/var/www/ranksage.in/
scp package-lock.json root@148.135.138.15:/var/www/ranksage.in/
scp next.config.js root@148.135.138.15:/var/www/ranksage.in/
scp tsconfig.json root@148.135.138.15:/var/www/ranksage.in/
scp server.js root@148.135.138.15:/var/www/ranksage.in/
scp ecosystem.config.js root@148.135.138.15:/var/www/ranksage.in/
scp nginx-ranksage.conf root@148.135.138.15:/var/www/ranksage.in/

# 4. Upload .htaccess (if exists)
scp .htaccess root@148.135.138.15:/var/www/ranksage.in/
```

## 🔑 Authentication

**First time connecting:**

When you run SCP for the first time, you'll see:
```
The authenticity of host '148.135.138.15' can't be established.
Are you sure you want to continue connecting (yes/no)?
```
Type `yes` and press Enter.

**Enter password:**
You'll be prompted for the root password. Type it (it won't show on screen) and press Enter.

## 🚀 Method 2: Using SFTP (Interactive)

**Connect via SFTP:**

```powershell
sftp root@148.135.138.15
```

**Once connected, use SFTP commands:**

```bash
# Navigate to project directory on server
cd /var/www/ranksage.in

# Upload single file
put package.json

# Upload folder (from local)
put -r app

# Upload multiple files
put package.json server.js next.config.js

# Exit SFTP
exit
```

## 📋 Method 3: Using PowerShell Script

**Use the provided upload script:**

```powershell
# Run the upload script
.\upload-to-vps.ps1
```

This script automatically uploads all necessary files.

## 🔧 Method 4: Using Git (Best for Updates)

**If you have Git repository:**

```bash
# On VPS (via SSH)
ssh root@148.135.138.15
cd /var/www/ranksage.in

# Clone repository (first time)
git clone <your-repo-url> .

# Or pull updates (subsequent times)
git pull origin main
```

## ⚡ Quick Upload Commands

### Upload Everything at Once

```powershell
cd "C:\Users\Lenovo\Downloads\Saas Project"

# Upload all folders
scp -r app lib prisma root@148.135.138.15:/var/www/ranksage.in/

# Upload all config files
scp package.json package-lock.json next.config.js tsconfig.json server.js ecosystem.config.js root@148.135.138.15:/var/www/ranksage.in/
```

### Upload with Progress Bar

```powershell
# Show progress during upload
scp -v package.json root@148.135.138.15:/var/www/ranksage.in/
```

## 🔍 Verify Upload

**After uploading, SSH into VPS and verify:**

```bash
# SSH into VPS
ssh root@148.135.138.15

# Navigate to project
cd /var/www/ranksage.in

# List files
ls -la

# Check specific file
cat package.json

# Check folder structure
ls -la app/
```

## 🛠️ Troubleshooting

### "Permission Denied" Error

**Check permissions on VPS:**

```bash
# SSH into VPS
ssh root@148.135.138.15

# Check directory permissions
ls -la /var/www/ranksage.in

# Fix permissions if needed
chmod 755 /var/www/ranksage.in
chown -R root:root /var/www/ranksage.in
```

### "Connection Refused" Error

**Check if SSH is enabled:**

```bash
# Test SSH connection
ssh root@148.135.138.15

# If connection fails, check:
# - Firewall settings
# - SSH service is running
# - Correct IP address
```

### "No Such File or Directory" Error

**Create directory first:**

```bash
# SSH into VPS
ssh root@148.135.138.15

# Create directory if it doesn't exist
mkdir -p /var/www/ranksage.in

# Set permissions
chmod 755 /var/www/ranksage.in
```

### Slow Upload Speed

**Use compression:**

```powershell
# Upload with compression (faster for large files)
scp -C -r app root@148.135.138.15:/var/www/ranksage.in/
```

## 📝 Complete Upload Checklist

**Before uploading:**

- [ ] Project built locally (`npm run build`)
- [ ] All files ready
- [ ] VPS directory exists (`/var/www/ranksage.in/`)
- [ ] SSH access working
- [ ] Know root password

**Files to upload:**

- [ ] `/app` folder
- [ ] `/lib` folder
- [ ] `/prisma` folder
- [ ] `package.json`
- [ ] `package-lock.json`
- [ ] `next.config.js`
- [ ] `tsconfig.json`
- [ ] `server.js`
- [ ] `ecosystem.config.js`
- [ ] `.htaccess` (if using Apache)

**After uploading:**

- [ ] SSH into VPS
- [ ] Verify files uploaded
- [ ] Install dependencies (`npm install`)
- [ ] Generate Prisma (`npx prisma generate`)
- [ ] Create `.env` file
- [ ] Build application (`npm run build`)

## 🎯 Quick Reference

**Upload single file:**
```powershell
scp filename root@148.135.138.15:/var/www/ranksage.in/
```

**Upload folder:**
```powershell
scp -r foldername root@148.135.138.15:/var/www/ranksage.in/
```

**Upload with verbose output:**
```powershell
scp -v filename root@148.135.138.15:/var/www/ranksage.in/
```

**Upload with compression:**
```powershell
scp -C filename root@148.135.138.15:/var/www/ranksage.in/
```

## 💡 Tips

1. **Use Git for updates:** Once initial upload is done, use Git for future updates
2. **Upload in order:** Folders first, then individual files
3. **Verify after upload:** Always check files on server after uploading
4. **Use scripts:** Create PowerShell scripts for repeated uploads
5. **Exclude node_modules:** Never upload `node_modules` - install on server

## 🔐 Security Note

- Never upload `.env` file - create it directly on server
- Use strong passwords for SSH
- Consider using SSH keys instead of passwords (more secure)

Your files will be securely uploaded to your VPS! 🚀

