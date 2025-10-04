# FreshCart - Start Website
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    FreshCart - Starting Website" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/4] Checking directory..." -ForegroundColor Yellow
$currentDir = Get-Location
Write-Host "Current: $currentDir" -ForegroundColor White

Write-Host ""
Write-Host "[2/4] Navigating to correct directory..." -ForegroundColor Yellow
Set-Location "D:\Route\React\freshcart\freshcart"
$newDir = Get-Location
Write-Host "New: $newDir" -ForegroundColor White

Write-Host ""
Write-Host "[3/4] Checking package.json..." -ForegroundColor Yellow
if (Test-Path "package.json") {
    Write-Host "✅ package.json found!" -ForegroundColor Green
} else {
    Write-Host "❌ package.json not found!" -ForegroundColor Red
    Write-Host "Please check the folder structure." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[4/4] Starting development server..." -ForegroundColor Yellow
Write-Host "The website will open at: http://localhost:5173" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

try {
    npm run dev
} catch {
    Write-Host "Error starting server: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
}
