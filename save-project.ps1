# FreshCart - Save Project
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    FreshCart - Save Project" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/4] Creating backup directory..." -ForegroundColor Yellow
$backupDir = "D:\FreshCart-Backup"
if (!(Test-Path $backupDir)) {
    New-Item -ItemType Directory -Path $backupDir -Force
    Write-Host "✅ Backup directory created" -ForegroundColor Green
} else {
    Write-Host "✅ Backup directory already exists" -ForegroundColor Green
}

Write-Host ""
Write-Host "[2/4] Copying project files..." -ForegroundColor Yellow
$sourceDir = "D:\Route\React\freshcart\freshcart"
try {
    Copy-Item -Path "$sourceDir\*" -Destination $backupDir -Recurse -Force
    Write-Host "✅ Project files copied successfully" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to copy files: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[3/4] Creating ZIP archive..." -ForegroundColor Yellow
$zipFile = "D:\FreshCart-Project.zip"
try {
    Compress-Archive -Path "$backupDir\*" -DestinationPath $zipFile -Force
    Write-Host "✅ ZIP file created: $zipFile" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to create ZIP file: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "But files are saved in: $backupDir" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[4/4] Creating README file..." -ForegroundColor Yellow
$readmeContent = @"
FreshCart Project Backup
Created on: $(Get-Date)

To run this project:
1. Open Command Prompt
2. Navigate to this folder
3. Run: npm install
4. Run: npm run dev

Website will open at: http://localhost:5173

Files included:
- All source code
- Dependencies (package.json)
- Assets and images
- Configuration files

Note: You may need to run 'npm install' after extracting
"@

$readmeContent | Out-File -FilePath "$backupDir\README.txt" -Encoding UTF8
Write-Host "✅ README file created" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    Project Saved Successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Project location: $backupDir" -ForegroundColor White
Write-Host "ZIP file: $zipFile" -ForegroundColor White
Write-Host ""
Write-Host "To restore: Extract ZIP file or copy from backup folder" -ForegroundColor Yellow
Write-Host ""

Read-Host "Press Enter to continue"
