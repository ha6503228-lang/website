# PowerShell script to fix execution policy and start the project
Write-Host "Setting PowerShell execution policy..." -ForegroundColor Green
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force

Write-Host "Installing dependencies..." -ForegroundColor Yellow
npm install

Write-Host "Starting development server..." -ForegroundColor Cyan
npm run dev

