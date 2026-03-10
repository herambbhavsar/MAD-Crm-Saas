# VPS Setup - Create Directory First

## 📁 Step 1: Create Directory on VPS

**SSH into your VPS first:**

```bash
ssh root@148.135.138.15
```

**Once connected, create the directory:**

```bash
# Create the directory
mkdir -p /var/www/ranksage.in

# Set proper permissions
chmod 755 /var/www/ranksage.in

# Verify it was created
ls -la /var/www/
```

**You should see `ranksage.in` in the list.**

## 🔐 Alternative: Create Directory via SCP

If you prefer, you can create it during first upload, but it's better to create it first.

## ✅ Complete First-Time Setup

**1. SSH into VPS:**
```bash
ssh root@148.135.138.15
```

**2. Create directory:**
```bash
mkdir -p /var/www/ranksage.in
chmod 755 /var/www/ranksage.in
```

**3. Verify:**
```bash
ls -la /var/www/ranksage.in
# Should show empty directory
```

**4. Exit SSH:**
```bash
exit
```

**5. Now upload files from your local machine:**
```powershell
# From PowerShell on your local machine
cd "C:\Users\Lenovo\Downloads\Saas Project"
scp -r app root@148.135.138.15:/var/www/ranksage.in/
```

## 🎯 Quick Setup Script

**Run this on VPS (via SSH):**

```bash
# Create directory
mkdir -p /var/www/ranksage.in

# Set ownership (if needed)
chown -R root:root /var/www/ranksage.in

# Set permissions
chmod 755 /var/www/ranksage.in

# Verify
ls -la /var/www/ | grep ranksage
```

## 📝 Checklist

Before uploading files:

- [ ] SSH access working (`ssh root@148.135.138.15`)
- [ ] Directory created (`/var/www/ranksage.in`)
- [ ] Permissions set (755)
- [ ] Verified directory exists

Now you're ready to upload files! 🚀

