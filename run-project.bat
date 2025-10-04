@echo off
title FreshCart - Starting Project
echo ========================================
echo    FreshCart - Starting Development
echo ========================================
echo.

echo [1/3] Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo [2/3] Dependencies installed successfully!
echo.

echo [3/3] Starting development server...
echo The website will open at: http://localhost:5173
echo.
call npm run dev

pause

