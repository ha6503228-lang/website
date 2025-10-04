@echo off
title FreshCart - Save Project
echo ========================================
echo    FreshCart - Save Project
echo ========================================
echo.

echo [1/4] Creating backup directory...
if not exist "D:\FreshCart-Backup" mkdir "D:\FreshCart-Backup"
echo ✅ Backup directory created
echo.

echo [2/4] Copying project files...
xcopy "D:\Route\React\freshcart\freshcart\*" "D:\FreshCart-Backup\" /E /I /H /Y
if %errorlevel% neq 0 (
    echo ❌ Failed to copy files
    pause
    exit /b 1
)
echo ✅ Project files copied successfully
echo.

echo [3/4] Creating ZIP archive...
powershell -Command "Compress-Archive -Path 'D:\FreshCart-Backup\*' -DestinationPath 'D:\FreshCart-Project.zip' -Force"
if %errorlevel% neq 0 (
    echo ❌ Failed to create ZIP file
    echo But files are saved in: D:\FreshCart-Backup
) else (
    echo ✅ ZIP file created: D:\FreshCart-Project.zip
)
echo.

echo [4/4] Creating README file...
echo FreshCart Project Backup > "D:\FreshCart-Backup\README.txt"
echo Created on: %date% %time% >> "D:\FreshCart-Backup\README.txt"
echo. >> "D:\FreshCart-Backup\README.txt"
echo To run this project: >> "D:\FreshCart-Backup\README.txt"
echo 1. Open Command Prompt >> "D:\FreshCart-Backup\README.txt"
echo 2. Navigate to this folder >> "D:\FreshCart-Backup\README.txt"
echo 3. Run: npm install >> "D:\FreshCart-Backup\README.txt"
echo 4. Run: npm run dev >> "D:\FreshCart-Backup\README.txt"
echo. >> "D:\FreshCart-Backup\README.txt"
echo Website will open at: http://localhost:5173 >> "D:\FreshCart-Backup\README.txt"
echo ✅ README file created
echo.

echo ========================================
echo    Project Saved Successfully!
echo ========================================
echo.
echo Project location: D:\FreshCart-Backup
echo ZIP file: D:\FreshCart-Project.zip
echo.
echo To restore: Extract ZIP file or copy from backup folder
echo.

pause
