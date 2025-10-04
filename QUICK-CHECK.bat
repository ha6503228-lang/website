@echo off
title FreshCart - Quick Check
echo ========================================
echo    FreshCart - Quick Check
echo ========================================
echo.

echo [1/4] Checking current directory...
echo Current: %CD%
echo.

echo [2/4] Checking if we're in the right folder...
if exist "package.json" (
    echo ✅ package.json found - Correct folder!
) else (
    echo ❌ package.json not found - Wrong folder!
    echo Please run this from: D:\Route\React\freshcart\freshcart
    pause
    exit /b 1
)
echo.

echo [3/4] Checking if website is running...
netstat -an | findstr ":5173" >nul
if %errorlevel% equ 0 (
    echo ✅ Website is running on port 5173
    echo Opening website...
    start http://localhost:5173
) else (
    echo ❌ Website is not running
    echo Starting website...
    start RESTART-WEBSITE.bat
)
echo.

echo [4/4] Quick check complete!
echo.
echo If the website is not working:
echo 1. Run RESTART-WEBSITE.bat
echo 2. Or run SOLVE-EVERYTHING.bat
echo 3. Or run start-without-powershell.bat
echo.

pause
