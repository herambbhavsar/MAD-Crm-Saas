# Server Troubleshooting Guide

## ✅ Server Status: RUNNING

The server is confirmed running on port 3000.

## 🔍 Troubleshooting Steps

### 1. Check the Correct URL
Make sure you're accessing:
```
http://localhost:3000
```
NOT:
- `https://localhost:3000` (no https)
- `localhost:3000` (missing http://)
- `127.0.0.1:3000` (should work but try localhost first)

### 2. Clear Browser Cache
- Press `Ctrl + Shift + Delete`
- Clear cached images and files
- Or try Incognito/Private mode

### 3. Try Different Browser
- Chrome
- Firefox
- Edge
- Or try a different browser

### 4. Check Browser Console
1. Open browser (F12 or Right-click → Inspect)
2. Go to Console tab
3. Look for errors (red messages)
4. Go to Network tab
5. Refresh page
6. Check if requests to `localhost:3000` are failing

### 5. Check Firewall/Antivirus
- Windows Firewall might be blocking
- Antivirus might be blocking localhost
- Try temporarily disabling to test

### 6. Verify Server is Actually Running
Open PowerShell and run:
```powershell
Test-NetConnection -ComputerName localhost -Port 3000
```

Should show: `TcpTestSucceeded : True`

### 7. Check Terminal Output
Look at the terminal where you ran `npm run dev`:
- Should see: "Ready in X seconds"
- Should see: "Local: http://localhost:3000"
- If you see errors, share them

### 8. Try Alternative Port
If port 3000 is blocked, try:
```bash
# Stop current server (Ctrl+C)
# Then run:
PORT=3001 npm run dev
# Then access: http://localhost:3001
```

### 9. Check for Port Conflicts
```powershell
netstat -ano | findstr :3000
```
Should show LISTENING status

### 10. Restart Server
1. Stop server: Press `Ctrl+C` in terminal
2. Wait 5 seconds
3. Start again: `npm run dev`
4. Wait for "Ready" message
5. Try browser again

## 🐛 Common Issues

### "This site can't be reached"
- Server not running → Check terminal
- Wrong URL → Use `http://localhost:3000`
- Port blocked → Check firewall

### "Connection refused"
- Server crashed → Check terminal for errors
- Port in use → Try different port

### Blank page / No content
- Check browser console for JavaScript errors
- Check Network tab for failed requests
- Try hard refresh: `Ctrl + F5`

### "ERR_CONNECTION_REFUSED"
- Server not running
- Wrong port
- Firewall blocking

## ✅ Quick Test

Run this in PowerShell to test server:
```powershell
Invoke-WebRequest -Uri http://localhost:3000 -UseBasicParsing
```

If this works, server is fine - issue is with browser.

## 📞 Still Not Working?

Share:
1. What error message you see in browser
2. What you see in browser console (F12)
3. What you see in terminal where server is running
4. Which browser you're using

