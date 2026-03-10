# Hostinger Deployment Guide

## ⚠️ Important Considerations

### Hostinger Hosting Types

**1. Shared Hosting (Most Common)**
- ❌ **NOT suitable** for Next.js
- Only supports PHP, not Node.js
- Cannot run `npm` commands
- Cannot run Node.js applications

**2. VPS Hosting**
- ✅ **Suitable** for Next.js
- Full control over server
- Can install Node.js
- Can run Node.js applications

**3. Cloud Hosting**
- ✅ **Suitable** for Next.js
- Managed Node.js support
- Easier deployment

## 📋 Pre-Deployment Checklist

### 1. Check Your Hosting Plan

**You need:**
- ✅ Node.js support (VPS or Cloud hosting)
- ✅ MySQL database (you already have this)
- ✅ SSH access (for VPS)
- ✅ Ability to set environment variables

**If you have Shared Hosting:**
- ❌ Cannot deploy Next.js directly
- ✅ Options:
  1. Upgrade to VPS/Cloud hosting
  2. Use alternative platforms (Vercel, Netlify, Railway)
  3. Use Hostinger's Node.js hosting (if available)

### 2. Prepare Your Application

✅ **Already Done:**
- Database connection configured
- Environment variables setup
- Production-ready code

### 3. Build for Production

Before deploying, test the production build locally:

```bash
# Build the application
npm run build

# Test production build locally
npm start
```

Visit `http://localhost:3000` to verify everything works.

## 🚀 Deployment Options

### Option 1: Hostinger VPS/Cloud (Recommended if you have it)

#### Step 1: Prepare Files

1. **Build the application:**
   ```bash
   npm run build
   ```

2. **Create deployment package:**
   - Upload entire project folder
   - Exclude: `node_modules`, `.next`, `.env.local`

#### Step 2: Upload to Hostinger

1. **Via FTP/SFTP:**
   - Connect to your Hostinger hosting
   - Upload project files to your domain folder (usually `public_html` or `htdocs`)

2. **Via SSH (if available):**
   ```bash
   # Clone or upload your project
   cd /path/to/your/domain
   git clone <your-repo> .  # or upload files
   ```

#### Step 3: Install Dependencies

```bash
# SSH into your server
npm install --production
```

#### Step 4: Set Environment Variables

In Hostinger control panel or via `.env` file:

```env
DATABASE_URL="mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas"
JWT_SECRET="cb43d3bf2743fe43137aac84e748e90f69b056b48d8da8cccd55ed6ca3066b7b"
NODE_ENV=production
NEXT_PUBLIC_APP_URL=https://yourdomain.com
```

#### Step 5: Generate Prisma Client

```bash
npm run db:generate
```

#### Step 6: Run the Application

**Option A: Using PM2 (Recommended for VPS)**
```bash
# Install PM2 globally
npm install -g pm2

# Start the application
pm2 start npm --name "saas-app" -- start

# Save PM2 configuration
pm2 save

# Setup PM2 to start on server reboot
pm2 startup
```

**Option B: Using Node.js directly**
```bash
npm start
```

#### Step 7: Configure Domain

1. **Point domain to your server** (if not already done)
2. **Setup reverse proxy** (if needed) using Nginx or Apache
3. **Configure SSL certificate** (HTTPS is required for secure cookies)

### Option 2: Alternative Platforms (Easier Deployment)

#### Vercel (Recommended - Free for Next.js)

1. **Sign up:** https://vercel.com
2. **Import your project** from GitHub/GitLab
3. **Set environment variables:**
   - `DATABASE_URL`
   - `JWT_SECRET`
   - `NEXT_PUBLIC_APP_URL`
4. **Deploy** - Automatic!

**Advantages:**
- ✅ Free tier available
- ✅ Automatic deployments
- ✅ Built-in SSL
- ✅ Optimized for Next.js
- ✅ Easy environment variable management

#### Railway

1. **Sign up:** https://railway.app
2. **Connect GitHub repository**
3. **Add MySQL database** (or use external)
4. **Set environment variables**
5. **Deploy**

#### Render

1. **Sign up:** https://render.com
2. **Create Web Service**
3. **Connect repository**
4. **Set environment variables**
5. **Deploy**

### Option 3: Hybrid Approach

- **Frontend/API:** Deploy on Vercel/Railway
- **Database:** Keep on Hostinger MySQL
- **Domain:** Point to Vercel/Railway

## 🔧 Hostinger-Specific Configuration

### If Using Hostinger VPS

1. **Install Node.js:**
   ```bash
   # Check Node.js version
   node -v
   
   # If not installed, install via Hostinger control panel or:
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt-get install -y nodejs
   ```

2. **Install PM2:**
   ```bash
   npm install -g pm2
   ```

3. **Create startup script:**
   ```bash
   # Create /etc/systemd/system/nextjs-app.service
   [Unit]
   Description=Next.js App
   After=network.target

   [Service]
   Type=simple
   User=your-user
   WorkingDirectory=/path/to/your/app
   ExecStart=/usr/bin/npm start
   Restart=on-failure

   [Install]
   WantedBy=multi-user.target
   ```

4. **Setup Nginx reverse proxy** (if needed):
   ```nginx
   server {
       listen 80;
       server_name yourdomain.com;

       location / {
           proxy_pass http://localhost:3000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection 'upgrade';
           proxy_set_header Host $host;
           proxy_cache_bypass $http_upgrade;
       }
   }
   ```

## 🔐 Security Checklist for Production

- [ ] Change `JWT_SECRET` to a strong random value
- [ ] Use HTTPS (SSL certificate)
- [ ] Set `NODE_ENV=production`
- [ ] Remove or secure admin registration endpoint
- [ ] Enable rate limiting (consider adding)
- [ ] Review and secure API endpoints
- [ ] Backup database regularly
- [ ] Monitor application logs
- [ ] Set up error tracking (optional)

## 📝 Environment Variables for Production

Create `.env.production` or set in hosting panel:

```env
# Database (your existing Hostinger MySQL)
DATABASE_URL="mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas"

# JWT Secret (generate new strong secret)
JWT_SECRET="your-very-strong-random-secret-min-32-characters-long"

# App URL
NEXT_PUBLIC_APP_URL=https://yourdomain.com

# Node Environment
NODE_ENV=production
```

## 🚨 Important Notes

1. **Shared Hosting Limitation:**
   - Hostinger shared hosting does NOT support Node.js
   - You MUST have VPS or Cloud hosting

2. **Database Connection:**
   - Your MySQL database is already on Hostinger
   - Keep using the same connection string
   - Ensure database allows external connections (if deploying elsewhere)

3. **Build Process:**
   - Always run `npm run build` before deployment
   - Test production build locally first
   - Upload `.next` folder (built files)

4. **Performance:**
   - Next.js is server-side rendered
   - Requires Node.js server running
   - Consider using a process manager (PM2)

## 🎯 Recommended Approach

**For easiest deployment:**
1. ✅ Use **Vercel** (free, optimized for Next.js)
2. ✅ Keep database on Hostinger MySQL
3. ✅ Point your domain to Vercel
4. ✅ Set environment variables in Vercel dashboard

**If you want to use Hostinger:**
1. ✅ Upgrade to VPS hosting
2. ✅ Follow VPS deployment steps above
3. ✅ Use PM2 for process management
4. ✅ Setup Nginx for reverse proxy

## 📞 Next Steps

1. **Check your Hostinger plan type**
2. **Decide on deployment platform**
3. **Test production build locally**
4. **Prepare environment variables**
5. **Deploy and test**

Would you like me to:
- Create a production build script?
- Help set up Vercel deployment?
- Create PM2 configuration?
- Generate a new JWT_SECRET for production?

