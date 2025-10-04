# FreshCart - Restart Website
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    FreshCart - Restart Website" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/6] Stopping any running processes..." -ForegroundColor Yellow
try {
    Get-Process -Name "node" -ErrorAction SilentlyContinue | Stop-Process -Force
    Write-Host "✅ Stopped any running Node.js processes" -ForegroundColor Green
} catch {
    Write-Host "ℹ️ No Node.js processes running" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[2/6] Navigating to correct directory..." -ForegroundColor Yellow
Set-Location "D:\Route\React\freshcart\freshcart"
$currentDir = Get-Location
Write-Host "Current directory: $currentDir" -ForegroundColor White

Write-Host ""
Write-Host "[3/6] Checking package.json..." -ForegroundColor Yellow
if (Test-Path "package.json") {
    Write-Host "✅ package.json found!" -ForegroundColor Green
} else {
    Write-Host "❌ package.json not found!" -ForegroundColor Red
    Write-Host "Please check the folder structure." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[4/6] Installing dependencies..." -ForegroundColor Yellow
Write-Host "This may take a few minutes..." -ForegroundColor Yellow
try {
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Dependencies installed successfully!" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
} catch {
    Write-Host "Error installing dependencies: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[5/6] Dependencies ready!" -ForegroundColor Green
Write-Host ""

Write-Host "[6/6] Starting development server..." -ForegroundColor Yellow
Write-Host "The website will open at: http://localhost:5173" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

try {
    npm run dev
} catch {
    Write-Host "Error starting server: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
}
