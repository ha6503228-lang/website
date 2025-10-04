@echo off
title FreshCart - Fix All Issues
echo ========================================
echo    FreshCart - Fix All Issues
echo ========================================
echo.

echo [1/5] Checking current directory...
echo Current: %CD%
echo.

echo [2/5] Navigating to correct directory...
cd /d "D:\Route\React\freshcart\freshcart"
echo New directory: %CD%
echo.

echo [3/5] Checking if package.json exists...
if exist "package.json" (
    echo ✅ package.json found!
) else (
    echo ❌ package.json not found!
    echo Please check the folder structure.
    pause
    exit /b 1
)
echo.

echo [4/5] Installing dependencies...
npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)
echo.

echo [5/5] Starting development server...
echo The website will open at: http://localhost:5173
echo.
echo Press Ctrl+C to stop the server
echo.
npm run dev

pause
