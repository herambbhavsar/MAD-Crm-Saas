# Hostinger Cloud Startup - Deployment Guide

## ✅ Your Setup

- **Hosting:** Hostinger Cloud Startup (Node.js supported)
- **Domain:** ranksage.in
- **Database:** MySQL on Hostinger (already configured)

## 📋 Pre-Deployment Steps

### Step 1: Test Production Build Locally

```bash
# Build the application
npm run build

# Test production build
npm start
```

Visit `http://localhost:3000` and verify everything works.

### Step 2: Prepare Environment Variables

You'll need to set these in Hostinger control panel:

```env
DATABASE_URL="mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas"
JWT_SECRET="cb43d3bf2743fe43137aac84e748e90f69b056b48d8da8cccd55ed6ca3066b7b"
NODE_ENV=production
NEXT_PUBLIC_APP_URL=https://ranksage.in
```

**Important:** Generate a NEW JWT_SECRET for production (don't use the development one).

## 🚀 Deployment Steps

### Step 1: Upload Your Project

**Option A: Via File Manager (Hostinger Control Panel)**
1. Log in to Hostinger control panel
2. Go to File Manager
3. Navigate to your domain folder (usually `public_html` or `domains/ranksage.in/public_html`)
4. Upload all project files EXCEPT:
   - `node_modules/` (don't upload)
   - `.next/` (will be generated)
   - `.env` (set in control panel instead)
   - `.git/` (optional)

**Option B: Via FTP/SFTP**
1. Use FTP client (FileZilla, WinSCP, etc.)
2. Connect to your Hostinger FTP
3. Upload project files to domain folder

**Option C: Via Git (if available)**
```bash
# SSH into your server
cd /path/to/your/domain
git clone <your-repo-url> .
```

### Step 2: Set Environment Variables in Hostinger

1. Log in to Hostinger control panel
2. Go to **Node.js** section (or **Advanced** → **Environment Variables**)
3. Add these variables:
   - `DATABASE_URL` = `mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas`
   - `JWT_SECRET` = `[generate new strong secret]`
   - `NODE_ENV` = `production`
   - `NEXT_PUBLIC_APP_URL` = `https://ranksage.in`

### Step 3: Install Dependencies

**Via Hostinger Control Panel (Node.js section):**
1. Go to Node.js section
2. Select your project directory
3. Run: `npm install --production`

**Or via SSH:**
```bash
cd /path/to/your/project
npm install --production
```

### Step 4: Generate Prisma Client

**Via Hostinger Control Panel:**
1. In Node.js section, run: `npm run db:generate`

**Or via SSH:**
```bash
npm run db:generate
```

### Step 5: Build the Application

**Via Hostinger Control Panel:**
1. Run: `npm run build`

**Or via SSH:**
```bash
npm run build
```

This creates the `.next` folder with production files.

### Step 6: Configure Node.js App in Hostinger

1. Go to **Node.js** section in Hostinger control panel
2. **Create Node.js App:**
   - **App Name:** `saas-mvp` (or your choice)
   - **Node.js Version:** Select latest LTS (18.x or 20.x)
   - **App Root:** `/domains/ranksage.in/public_html` (or your project path)
   - **App Startup File:** `server.js` or configure to use `npm start`
   - **Port:** Usually auto-assigned (note this port)

3. **Set Start Command:**
   - Command: `npm start`
   - Or: `node server.js` (if you create a custom server)

### Step 7: Create Custom Server (Optional but Recommended)

Create `server.js` in your project root:

```javascript
const { createServer } = require('http')
const { parse } = require('url')
const next = require('next')

const dev = process.env.NODE_ENV !== 'production'
const hostname = 'localhost'
const port = process.env.PORT || 3000

const app = next({ dev, hostname, port })
const handle = app.getRequestHandler()

app.prepare().then(() => {
  createServer(async (req, res) => {
    try {
      const parsedUrl = parse(req.url, true)
      await handle(req, res, parsedUrl)
    } catch (err) {
      console.error('Error occurred handling', req.url, err)
      res.statusCode = 500
      res.end('internal server error')
    }
  }).listen(port, (err) => {
    if (err) throw err
    console.log(`> Ready on http://${hostname}:${port}`)
  })
})
```

Then update `package.json`:
```json
"scripts": {
  "start": "node server.js"
}
```

### Step 8: Configure Domain

1. **Point Domain to Node.js App:**
   - In Hostinger Node.js section
   - Link your domain `ranksage.in` to the Node.js app
   - Or configure reverse proxy if needed

2. **Setup SSL Certificate:**
   - Go to **SSL** section in Hostinger
   - Enable SSL for `ranksage.in`
   - This is REQUIRED for secure cookies to work

### Step 9: Start the Application

**Via Hostinger Control Panel:**
1. Go to Node.js section
2. Click **Start** on your app
3. Check logs for any errors

**Or via SSH:**
```bash
npm start
# Or use PM2 for process management
npm install -g pm2
pm2 start npm --name "saas-app" -- start
pm2 save
```

## 🔧 Hostinger-Specific Configuration

### File Structure on Hostinger

```
/domains/ranksage.in/public_html/
├── app/
├── lib/
├── prisma/
├── public/
├── node_modules/
├── .next/
├── package.json
├── next.config.js
├── server.js (if using custom server)
└── .env (or set in control panel)
```

### Environment Variables Setup

**In Hostinger Control Panel:**
1. Go to **Node.js** → **Environment Variables**
2. Add each variable:
   - Key: `DATABASE_URL`
   - Value: `mysql://u794108933_Padmesh:ILoveGurudev%401356@srv1765.hstgr.io:3306/u794108933_water_saas`
   - (Repeat for all variables)

### Database Connection

✅ Your MySQL database is already on Hostinger
✅ Use the same connection string
✅ Ensure database allows connections from your Node.js app

## 🔐 Security Checklist

- [ ] Generate NEW `JWT_SECRET` for production (don't use dev secret)
- [ ] Enable SSL/HTTPS (required for secure cookies)
- [ ] Set `NODE_ENV=production`
- [ ] Update `NEXT_PUBLIC_APP_URL` to `https://ranksage.in`
- [ ] Review API endpoints for security
- [ ] Remove debug logs in production

## 🧪 Post-Deployment Testing

1. **Test Homepage:**
   - Visit: `https://ranksage.in`
   - Should redirect to login page

2. **Test Login:**
   - Try logging in with test credentials
   - Should redirect to appropriate dashboard

3. **Test Database:**
   - Create a test lead
   - Verify it saves to database

4. **Test All Features:**
   - Admin dashboard
   - Lead creation
   - Order creation
   - AMC management
   - Reports

## 🐛 Troubleshooting

### App Not Starting

1. **Check Node.js Version:**
   - Ensure Node.js 18+ is selected
   - Check: `node -v` in Hostinger terminal

2. **Check Logs:**
   - View logs in Hostinger Node.js section
   - Look for error messages

3. **Check Environment Variables:**
   - Verify all variables are set correctly
   - Check for typos

4. **Check Database Connection:**
   - Verify `DATABASE_URL` is correct
   - Test connection from Hostinger terminal

### Build Errors

1. **Run build locally first:**
   ```bash
   npm run build
   ```
   Fix any errors before deploying

2. **Check Prisma:**
   ```bash
   npm run db:generate
   ```

### Port Issues

- Hostinger usually assigns a port automatically
- Check Node.js app settings for assigned port
- May need to configure reverse proxy

## 📝 Quick Deployment Checklist

- [ ] Test production build locally (`npm run build`)
- [ ] Upload project files to Hostinger
- [ ] Set environment variables in Hostinger control panel
- [ ] Install dependencies (`npm install --production`)
- [ ] Generate Prisma client (`npm run db:generate`)
- [ ] Build application (`npm run build`)
- [ ] Configure Node.js app in Hostinger
- [ ] Start the application
- [ ] Enable SSL certificate
- [ ] Test all features
- [ ] Monitor logs for errors

## 🎯 Next Steps

1. **Test build locally first:**
   ```bash
   npm run build
   npm start
   ```

2. **Prepare files for upload:**
   - Remove `node_modules` (will install on server)
   - Remove `.next` (will build on server)
   - Keep all source files

3. **Upload to Hostinger:**
   - Use File Manager or FTP
   - Upload to your domain folder

4. **Follow steps above** to complete deployment

## 💡 Tips

- **Keep database on Hostinger** - it's already set up
- **Use Hostinger's Node.js section** for easy management
- **Enable SSL** - required for production
- **Monitor logs** regularly for issues
- **Test thoroughly** before going live

Good luck with your deployment! 🚀

