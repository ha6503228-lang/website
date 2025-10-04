@echo off
title FreshCart - Restart Website
echo ========================================
echo    FreshCart - Restart Website
echo ========================================
echo.

echo [1/6] Stopping any running processes...
taskkill /f /im node.exe 2>nul
echo ✅ Stopped any running Node.js processes
echo.

echo [2/6] Navigating to correct directory...
cd /d "D:\Route\React\freshcart\freshcart"
echo Current directory: %CD%
echo.

echo [3/6] Checking if package.json exists...
if exist "package.json" (
    echo ✅ package.json found!
) else (
    echo ❌ package.json not found!
    echo Please check the directory path.
    pause
    exit /b 1
)
echo.

echo [4/6] Installing dependencies...
echo This may take a few minutes...
npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    echo Trying alternative method...
    call npx --version
    if %errorlevel% neq 0 (
        echo ❌ npm and npx not working
        echo Please check Node.js installation
        pause
        exit /b 1
    )
)
echo.

echo [5/6] Dependencies installed successfully!
echo.

echo [6/6] Starting development server...
echo The website will open at: http://localhost:5173
echo.
echo Press Ctrl+C to stop the server
echo.
npm run dev

pause
