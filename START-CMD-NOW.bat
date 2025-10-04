@echo off
title FreshCart - Start with CMD
echo ========================================
echo    FreshCart - Start with CMD
echo ========================================
echo.

echo PowerShell is blocked, but Command Prompt works!
echo Starting the website with Command Prompt...
echo.

echo [1/3] Navigating to project directory...
cd /d "D:\Route\React\freshcart\freshcart"
echo Current directory: %CD%
echo.

echo [2/3] Checking if package.json exists...
if exist "package.json" (
    echo ✅ package.json found!
) else (
    echo ❌ package.json not found!
    echo Please check the directory path.
    pause
    exit /b 1
)
echo.

echo [3/3] Starting development server...
echo The website will open at: http://localhost:5173
echo.
echo Press Ctrl+C to stop the server
echo.
npm run dev

pause
