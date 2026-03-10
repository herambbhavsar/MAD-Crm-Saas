# Simple PowerShell Script to Update VPS
# This script uploads files and provides commands to run on VPS

$VPS_HOST = "root@148.135.138.15"
$VPS_PATH = "/var/www/ranksage.in"
$LOCAL_PATH = "C:\Users\Lenovo\Downloads\Saas Project"

Write-Host "`n=== VPS Update Script ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: Upload login page
Write-Host "Step 1: Uploading login page..." -ForegroundColor Yellow
Write-Host "  File: app\login\page.tsx" -ForegroundColor Gray
Write-Host "  Destination: $VPS_HOST`:$VPS_PATH/app/login/`n" -ForegroundColor Gray

$uploadCommand = "scp `"$LOCAL_PATH\app\login\page.tsx`" `${VPS_HOST}:${VPS_PATH}/app/login/"

Write-Host "Running: $uploadCommand`n" -ForegroundColor Cyan
Write-Host "You will be prompted for SSH password..." -ForegroundColor Yellow
Write-Host ""

# Execute upload
Invoke-Expression $uploadCommand

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ File uploaded successfully!`n" -ForegroundColor Green
} else {
    Write-Host "`n❌ Upload failed. Please check:" -ForegroundColor Red
    Write-Host "  - SSH connection" -ForegroundColor Gray
    Write-Host "  - Password" -ForegroundColor Gray
    Write-Host "  - File path`n" -ForegroundColor Gray
    exit 1
}

# Step 2: Provide SSH commands
Write-Host "Step 2: Rebuild and restart on VPS" -ForegroundColor Yellow
Write-Host "`nNow run these commands on your VPS:" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "ssh $VPS_HOST" -ForegroundColor White
Write-Host "cd $VPS_PATH" -ForegroundColor White
Write-Host "npm run build" -ForegroundColor White
Write-Host "pm2 restart ranksage-app" -ForegroundColor White
Write-Host "pm2 logs ranksage-app --lines 20" -ForegroundColor White
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

# Optional: Try to run SSH command automatically
Write-Host "Attempting to rebuild automatically..." -ForegroundColor Yellow
Write-Host "(You may be prompted for SSH password again)`n" -ForegroundColor Gray

$rebuildCommands = @(
    "cd $VPS_PATH",
    "npm run build",
    "pm2 restart ranksage-app",
    "echo '✅ Update complete!'"
)

$fullCommand = $rebuildCommands -join " && "
$sshCommand = "ssh $VPS_HOST `"$fullCommand`""

Write-Host "Running: $sshCommand`n" -ForegroundColor Cyan

try {
    Invoke-Expression $sshCommand
    Write-Host "`n✅ VPS updated successfully!`n" -ForegroundColor Green
} catch {
    Write-Host "`n⚠️  Could not run rebuild automatically." -ForegroundColor Yellow
    Write-Host "Please run the commands manually (shown above).`n" -ForegroundColor Gray
}

Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host "1. Visit: https://ranksage.in/login" -ForegroundColor White
Write-Host "2. Login with: admin@test.com / admin123" -ForegroundColor White
Write-Host "3. Verify redirect to /admin/dashboard works`n" -ForegroundColor White

Write-Host "Done! 🚀`n" -ForegroundColor Green

