# PowerShell Script to Upload Project to VPS
# Usage: .\upload-to-vps.ps1

$VPS_HOST = "root@148.135.138.15"
$VPS_PATH = "/var/www/ranksage.in"
$LOCAL_PATH = "C:\Users\Lenovo\Downloads\Saas Project"

Write-Host "=== Uploading to VPS ===" -ForegroundColor Cyan
Write-Host "Host: $VPS_HOST" -ForegroundColor Yellow
Write-Host "Path: $VPS_PATH" -ForegroundColor Yellow
Write-Host ""

# Check if local path exists
if (-not (Test-Path $LOCAL_PATH)) {
    Write-Host "Error: Local path not found: $LOCAL_PATH" -ForegroundColor Red
    exit 1
}

Write-Host "Uploading folders..." -ForegroundColor Green

# Upload folders
Write-Host "  - Uploading app folder..." -ForegroundColor Gray
scp -r "$LOCAL_PATH\app" "${VPS_HOST}:${VPS_PATH}/"

Write-Host "  - Uploading lib folder..." -ForegroundColor Gray
scp -r "$LOCAL_PATH\lib" "${VPS_HOST}:${VPS_PATH}/"

Write-Host "  - Uploading prisma folder..." -ForegroundColor Gray
scp -r "$LOCAL_PATH\prisma" "${VPS_HOST}:${VPS_PATH}/"

Write-Host "Uploading files..." -ForegroundColor Green

# Upload individual files
$files = @(
    "package.json",
    "package-lock.json",
    "next.config.js",
    "tsconfig.json",
    "server.js",
    ".htaccess",
    "ecosystem.config.js"
)

foreach ($file in $files) {
    $filePath = Join-Path $LOCAL_PATH $file
    if (Test-Path $filePath) {
        Write-Host "  - Uploading $file..." -ForegroundColor Gray
        scp $filePath "${VPS_HOST}:${VPS_PATH}/"
    } else {
        Write-Host "  - Warning: $file not found, skipping..." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "=== Upload Complete! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps on VPS:" -ForegroundColor Cyan
Write-Host "  1. ssh $VPS_HOST" -ForegroundColor Yellow
Write-Host "  2. cd $VPS_PATH" -ForegroundColor Yellow
Write-Host "  3. npm install --production" -ForegroundColor Yellow
Write-Host "  4. npx prisma generate" -ForegroundColor Yellow
Write-Host "  5. npm install  # (for dev dependencies needed for build)" -ForegroundColor Yellow
Write-Host "  6. npm run build" -ForegroundColor Yellow
Write-Host "  7. Create .env file with environment variables" -ForegroundColor Yellow
Write-Host "  8. pm2 start ecosystem.config.js" -ForegroundColor Yellow
Write-Host "  9. pm2 save" -ForegroundColor Yellow
Write-Host ""
Write-Host "See VPS_DEPLOYMENT.md for complete instructions!" -ForegroundColor Green

