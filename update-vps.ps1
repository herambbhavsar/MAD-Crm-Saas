# PowerShell Script to Update VPS
# Usage: .\update-vps.ps1

$VPS_HOST = "root@148.135.138.15"
$VPS_PATH = "/var/www/ranksage.in"
$LOCAL_PATH = "C:\Users\Lenovo\Downloads\Saas Project"

Write-Host "`n=== Updating VPS ===" -ForegroundColor Cyan
Write-Host "VPS: $VPS_HOST" -ForegroundColor Yellow
Write-Host "Path: $VPS_PATH`n" -ForegroundColor Yellow

# Check if local path exists
if (-not (Test-Path $LOCAL_PATH)) {
    Write-Host "Error: Local path not found: $LOCAL_PATH" -ForegroundColor Red
    exit 1
}

# Step 1: Upload updated login page
Write-Host "Step 1: Uploading updated login page..." -ForegroundColor Green
try {
    scp "$LOCAL_PATH\app\login\page.tsx" "${VPS_HOST}:${VPS_PATH}/app/login/"
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✅ Login page uploaded successfully!" -ForegroundColor Green
    } else {
        Write-Host "  ❌ Upload failed. Check your SSH connection." -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "  ❌ Error uploading file: $_" -ForegroundColor Red
    exit 1
}

Write-Host "`nStep 2: Rebuilding and restarting on VPS..." -ForegroundColor Green
Write-Host "  (You may be prompted for SSH password)`n" -ForegroundColor Yellow

# Step 2: SSH and rebuild
$rebuildCommand = "cd $VPS_PATH && npm run build && pm2 restart ranksage-app && echo '✅ Update complete!'"

try {
    ssh $VPS_HOST $rebuildCommand
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n✅ VPS updated successfully!" -ForegroundColor Green
    } else {
        Write-Host "`n⚠️  Rebuild command completed with warnings. Check output above." -ForegroundColor Yellow
    }
} catch {
    Write-Host "`n❌ Error connecting to VPS: $_" -ForegroundColor Red
    Write-Host "`nYou can manually SSH and run:" -ForegroundColor Yellow
    Write-Host "  ssh $VPS_HOST" -ForegroundColor Gray
    Write-Host "  cd $VPS_PATH" -ForegroundColor Gray
    Write-Host "  npm run build" -ForegroundColor Gray
    Write-Host "  pm2 restart ranksage-app" -ForegroundColor Gray
    exit 1
}

Write-Host "`n=== Update Complete ===" -ForegroundColor Cyan
Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "  1. Visit https://ranksage.in/login" -ForegroundColor Gray
Write-Host "  2. Test login with: admin@test.com / admin123" -ForegroundColor Gray
Write-Host "  3. Verify redirect to /admin/dashboard works`n" -ForegroundColor Gray

# Optional: Check PM2 status
Write-Host "Checking PM2 status..." -ForegroundColor Cyan
try {
    ssh $VPS_HOST "cd $VPS_PATH && pm2 status"
} catch {
    Write-Host "Could not check PM2 status automatically." -ForegroundColor Yellow
    Write-Host "Run manually: ssh $VPS_HOST 'cd $VPS_PATH && pm2 status'" -ForegroundColor Gray
}

Write-Host "`nDone! 🚀`n" -ForegroundColor Green

