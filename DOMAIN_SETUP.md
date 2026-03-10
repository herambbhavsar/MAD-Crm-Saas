# Connecting Domain to Node.js App on Hostinger

## ✅ Your Domain: ranksage.in

## 🔗 How to Connect Domain in Hostinger

### Method 1: Via Hostinger Node.js App Manager (Recommended)

1. **Log in to Hostinger Control Panel**
   - Go to: https://hpanel.hostinger.com

2. **Navigate to Node.js Section**
   - Click on **"Node.js"** in the main menu
   - Or go to **"Advanced"** → **"Node.js"**

3. **Create/Configure Node.js App**
   - Click **"Create Node.js App"** (if new)
   - Or select existing app and click **"Settings"**

4. **Link Your Domain**
   - In the app settings, find **"Domain"** or **"Custom Domain"** section
   - Enter: `ranksage.in`
   - Also add: `www.ranksage.in` (optional, for www version)
   - Click **"Save"** or **"Apply"**

5. **Hostinger will automatically:**
   - Configure reverse proxy
   - Route traffic from your domain to Node.js app
   - Handle port mapping

### Method 2: Via Domain Settings

1. **Go to Domain Management**
   - Click on **"Domains"** in control panel
   - Select **"ranksage.in"**

2. **DNS Settings**
   - Ensure A record points to your Hostinger server IP
   - Or use CNAME if provided by Hostinger

3. **Link to Node.js App**
   - In domain settings, find **"Applications"** or **"Node.js"** option
   - Select your Node.js app
   - Save changes

## ⚙️ Configuration Steps

### Step 1: Update Environment Variable

In Hostinger Node.js app settings, set:
```
NEXT_PUBLIC_APP_URL=https://ranksage.in
```

### Step 2: Enable SSL Certificate

**CRITICAL:** SSL is required for secure authentication cookies.

1. **Go to SSL Section**
   - In Hostinger control panel
   - Click **"SSL"** or **"Security"**

2. **Enable SSL for ranksage.in**
   - Select your domain
   - Click **"Install SSL"** or **"Enable SSL"**
   - Hostinger usually provides free SSL (Let's Encrypt)

3. **Wait for SSL Activation**
   - Usually takes 5-15 minutes
   - You'll get a notification when ready

4. **Force HTTPS**
   - Enable **"Force HTTPS"** or **"HTTPS Redirect"**
   - This ensures all traffic uses secure connection

### Step 3: Verify Domain Connection

1. **Check App Status**
   - In Node.js section, verify app is **"Running"**
   - Check assigned port (usually shown in app details)

2. **Test Domain**
   - Visit: `https://ranksage.in`
   - Should show your login page
   - If not, wait a few minutes for DNS propagation

## 🔍 DNS Configuration (If Needed)

If domain isn't automatically linked, check DNS:

### A Record (IPv4)
```
Type: A
Name: @ (or blank)
Value: [Your Hostinger server IP]
TTL: 3600
```

### CNAME Record (for www)
```
Type: CNAME
Name: www
Value: ranksage.in
TTL: 3600
```

### Check Current DNS
Use online tools:
- https://dnschecker.org
- https://mxtoolbox.com

## 🧪 Testing Domain Connection

### Step 1: Check DNS Propagation
```bash
# In terminal or online tool
nslookup ranksage.in
# Should show Hostinger IP
```

### Step 2: Test HTTP/HTTPS
1. Visit: `http://ranksage.in`
   - Should redirect to HTTPS (if SSL enabled)
   - Or show your app

2. Visit: `https://ranksage.in`
   - Should show login page
   - SSL certificate should be valid

### Step 3: Test Application
1. Try logging in
2. Test all features
3. Check browser console for errors
4. Verify database connections work

## ⚠️ Common Issues & Solutions

### Domain Not Loading

**Issue:** Domain shows "Site not found" or error
**Solutions:**
1. Wait 24-48 hours for DNS propagation
2. Check DNS records point to Hostinger
3. Verify Node.js app is running
4. Check app logs for errors

### SSL Certificate Issues

**Issue:** "Not Secure" warning or SSL error
**Solutions:**
1. Ensure SSL is enabled in Hostinger
2. Wait for certificate activation (can take time)
3. Clear browser cache
4. Try incognito mode

### App Not Accessible via Domain

**Issue:** App works on IP/port but not domain
**Solutions:**
1. Verify domain is linked in Node.js app settings
2. Check reverse proxy configuration
3. Ensure app is running and listening on correct port
4. Check Hostinger app logs

### Mixed Content Warnings

**Issue:** Some resources load over HTTP
**Solutions:**
1. Ensure `NEXT_PUBLIC_APP_URL` uses `https://`
2. Enable "Force HTTPS" in Hostinger
3. Update all internal links to use HTTPS

## 📝 Domain Setup Checklist

- [ ] Domain DNS points to Hostinger
- [ ] Node.js app created in Hostinger
- [ ] Domain linked to Node.js app
- [ ] SSL certificate enabled
- [ ] HTTPS redirect enabled
- [ ] `NEXT_PUBLIC_APP_URL` set to `https://ranksage.in`
- [ ] App is running and accessible
- [ ] Test login functionality
- [ ] Test all features work
- [ ] Verify database connections

## 🎯 Quick Setup Summary

1. **In Hostinger Control Panel:**
   - Go to Node.js section
   - Create/configure your app
   - Link domain: `ranksage.in`

2. **Set Environment Variables:**
   - `NEXT_PUBLIC_APP_URL=https://ranksage.in`

3. **Enable SSL:**
   - Go to SSL section
   - Enable for ranksage.in
   - Enable HTTPS redirect

4. **Test:**
   - Visit `https://ranksage.in`
   - Should see login page

## 💡 Tips

- **DNS Propagation:** Can take 24-48 hours globally
- **SSL Activation:** Usually 5-15 minutes
- **Test Locally First:** Always test production build before deploying
- **Monitor Logs:** Check Hostinger app logs for any errors
- **Keep Database:** Your MySQL database stays on Hostinger (no changes needed)

Your domain `ranksage.in` can definitely be connected! Follow the steps above in Hostinger's Node.js section.

