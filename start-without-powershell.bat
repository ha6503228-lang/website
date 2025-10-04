@echo off
title FreshCart - Start Without PowerShell
echo ========================================
echo    FreshCart - Start Without PowerShell
echo ========================================
echo.

echo PowerShell Extension Terminal stopped!
echo No problem - we can use Command Prompt instead.
echo.

echo [1/4] Checking if we're in the correct directory...
cd /d "D:\Route\React\freshcart\freshcart"
echo Current directory: %CD%
echo.

echo [2/4] Checking if package.json exists...
if exist "package.json" (
    echo ✅ package.json found!
) else (
    echo ❌ package.json not found!
    echo Please check the directory path.
    pause
    exit /b 1
)
echo.

echo [3/4] Installing dependencies...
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

echo [4/4] Starting development server...
echo The website will open at: http://localhost:5173
echo.
echo Press Ctrl+C to stop the server
echo.
npm run dev

pause
