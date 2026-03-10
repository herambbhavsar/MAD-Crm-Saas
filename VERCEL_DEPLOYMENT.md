# Vercel Deployment Guide - Free Tier with Custom Domain

## ✅ Yes! Vercel Free Tier Supports Custom Domains

**Vercel Hobby (Free) Plan Includes:**
- ✅ Custom domain support (your domain: ranksage.in)
- ✅ Free SSL certificate (automatic)
- ✅ Unlimited deployments
- ✅ Optimized for Next.js
- ✅ Global CDN
- ✅ Automatic HTTPS

## 🚀 Quick Deployment Steps

### Step 1: Prepare Your Code

1. **Test production build locally:**
   ```bash
   npm run build
   ```

2. **Commit to Git** (if not already):
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

3. **Push to GitHub:**
   - Create repository on GitHub
   - Push your code:
   ```bash
   git remote add origin <your-github-repo-url>
   git push -u origin main
   ```

### Step 2: Deploy to Vercel

1. **Sign up for Vercel:**
   - Go to: https://vercel.com
   - Sign up with GitHub (recommended) or email

2. **Import Project:**
   - Click **"Add New Project"**
   - Import from GitHub
   - Select your repository
   - Click **"Import"**

3. **Configure Project:**
   - **Framework Preset:** Next.js (auto-detected)
   - **Root Directory:** `./` (default)
   - **Build Command:** `npm run build` (default)
   - **Output Directory:** `.next` (default)
   - **Install Command:** `npm install` (default)

4. **Set Environment Variables:**
   Click **"Environment Variables"** and add:
   ```
   DATABASE_URL = mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas
   JWT_SECRET = [generate new strong secret for production]
   NODE_ENV = production
   NEXT_PUBLIC_APP_URL = https://ranksage.in
   ```

5. **Deploy:**
   - Click **"Deploy"**
   - Wait for build to complete (2-5 minutes)
   - You'll get a Vercel URL like: `your-app.vercel.app`

### Step 3: Connect Your Custom Domain

1. **Go to Project Settings:**
   - In your Vercel project dashboard
   - Click **"Settings"** → **"Domains"**

2. **Add Custom Domain:**
   - Enter: `ranksage.in`
   - Click **"Add"**
   - Also add: `www.ranksage.in` (optional)

3. **Configure DNS:**
   Vercel will show you DNS records to add:

   **Option A: Using A Record (Recommended)**
   ```
   Type: A
   Name: @
   Value: 76.76.21.21 (Vercel's IP - check Vercel dashboard for current IP)
   TTL: Auto
   ```

   **Option B: Using CNAME (Easier)**
   ```
   Type: CNAME
   Name: @
   Value: cname.vercel-dns.com (check Vercel for exact value)
   TTL: Auto
   ```

   **For www subdomain:**
   ```
   Type: CNAME
   Name: www
   Value: cname.vercel-dns.com
   TTL: Auto
   ```

4. **Add DNS Records in Hostinger:**
   - Go to Hostinger control panel
   - Navigate to **"Domains"** → **"DNS Zone Editor"**
   - Add the DNS records shown by Vercel
   - Save changes

5. **Wait for DNS Propagation:**
   - Usually takes 5-30 minutes
   - Can take up to 24-48 hours globally
   - Vercel will show status: "Valid Configuration" when ready

6. **SSL Certificate:**
   - Vercel automatically provisions SSL
   - Usually ready within minutes after DNS is configured
   - Free Let's Encrypt certificate

### Step 4: Verify Domain Connection

1. **Check Vercel Dashboard:**
   - Go to **"Domains"** in project settings
   - Status should show: ✅ **"Valid Configuration"**

2. **Test Your Domain:**
   - Visit: `https://ranksage.in`
   - Should show your login page
   - SSL should be active (green lock icon)

## 🔧 Vercel Configuration

### Environment Variables Setup

In Vercel Dashboard → Project Settings → Environment Variables:

| Variable | Value | Environment |
|----------|-------|-------------|
| `DATABASE_URL` | `mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas` | Production, Preview, Development |
| `JWT_SECRET` | `[generate new strong secret]` | Production, Preview, Development |
| `NODE_ENV` | `production` | Production only |
| `NEXT_PUBLIC_APP_URL` | `https://ranksage.in` | Production, Preview, Development |

### Build Settings

Vercel auto-detects Next.js, but verify:
- **Framework:** Next.js
- **Build Command:** `npm run build`
- **Output Directory:** `.next`
- **Install Command:** `npm install`

## 📋 Pre-Deployment Checklist

- [ ] Code pushed to GitHub
- [ ] Production build tested locally (`npm run build`)
- [ ] Environment variables prepared
- [ ] Vercel account created
- [ ] Project imported from GitHub
- [ ] Environment variables set in Vercel
- [ ] Domain added in Vercel
- [ ] DNS records added in Hostinger
- [ ] SSL certificate active
- [ ] Test domain access

## 🎯 Advantages of Vercel Free Tier

✅ **Free Custom Domain** - Connect ranksage.in  
✅ **Free SSL** - Automatic HTTPS  
✅ **Global CDN** - Fast worldwide  
✅ **Automatic Deployments** - On every git push  
✅ **Preview Deployments** - Test before production  
✅ **Optimized for Next.js** - Best performance  
✅ **No Server Management** - Fully managed  

## 🔐 Security Notes

1. **Generate New JWT_SECRET:**
   ```bash
   node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
   ```
   Use this in Vercel environment variables (NOT the dev one)

2. **Database Connection:**
   - Your Hostinger MySQL database will work
   - Ensure database allows external connections
   - Connection string stays the same

3. **HTTPS Required:**
   - Vercel provides free SSL automatically
   - All traffic is HTTPS by default

## 🧪 Testing After Deployment

1. **Visit:** `https://ranksage.in`
2. **Test Login:** Use your test credentials
3. **Test All Features:**
   - Admin dashboard
   - Lead creation
   - Order management
   - AMC management
   - Reports

## 🔄 Continuous Deployment

After initial setup:
- **Push to GitHub** → Automatic deployment
- **Preview URLs** for pull requests
- **Production** updates automatically

## 💡 Tips

- **DNS Propagation:** Can take time, be patient
- **Test on Vercel URL First:** `your-app.vercel.app` works immediately
- **Keep Database on Hostinger:** No need to move it
- **Monitor Deployments:** Check Vercel dashboard for build logs
- **Environment Variables:** Set for all environments (Production, Preview, Development)

## 🆚 Vercel vs Hostinger Direct Deployment

| Feature | Vercel Free | Hostinger Cloud |
|---------|-------------|-----------------|
| Custom Domain | ✅ Free | ✅ Included |
| SSL Certificate | ✅ Free Auto | ✅ Free |
| Server Management | ✅ Fully Managed | ⚠️ You Manage |
| Deployments | ✅ Automatic | ⚠️ Manual |
| Ease of Setup | ✅ Very Easy | ⚠️ More Complex |
| Database | ⚠️ External (Hostinger) | ✅ Same Platform |
| Cost | ✅ Free | 💰 Paid Plan |

## 🎯 Recommendation

**For easiest deployment:** Use Vercel
- ✅ Free tier includes custom domain
- ✅ Automatic SSL
- ✅ Zero server management
- ✅ Keep database on Hostinger (works perfectly)

**Steps:**
1. Push code to GitHub
2. Import to Vercel
3. Set environment variables
4. Add domain in Vercel
5. Update DNS in Hostinger
6. Done! 🎉

Your domain `ranksage.in` can definitely be connected on Vercel's free tier!

