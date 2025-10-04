# FreshCart - Fix PowerShell Issues
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    FreshCart - Fix PowerShell Issues" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/4] Fixing PowerShell Execution Policy..." -ForegroundColor Yellow
try {
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Write-Host "✅ Execution Policy fixed!" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to fix Execution Policy" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "[2/4] Navigating to correct directory..." -ForegroundColor Yellow
Set-Location "D:\Route\React\freshcart\freshcart"
$currentDir = Get-Location
Write-Host "Current directory: $currentDir" -ForegroundColor White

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
Write-Host "[4/4] Installing dependencies and starting server..." -ForegroundColor Yellow
Write-Host "The website will open at: http://localhost:5173" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

try {
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Dependencies installed successfully!" -ForegroundColor Green
        Write-Host ""
        npm run dev
    } else {
        Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    }
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
}
