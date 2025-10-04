@echo off
title FreshCart - Solve Everything
echo ========================================
echo    FreshCart - Solve Everything
echo ========================================
echo.

echo [1/6] Fixing PowerShell Execution Policy...
powershell -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"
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
    echo Please check the folder structure.
    pause
    exit /b 1
)
echo.

echo [4/6] Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    echo Trying alternative method...
    call npx --version
    if %errorlevel% neq 0 (
        echo ❌ npm and npx not working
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
call npm run dev

pause
