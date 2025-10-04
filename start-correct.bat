@echo off
title FreshCart - Starting from Correct Directory
echo ========================================
echo    FreshCart - Starting Project
echo ========================================
echo.

echo Navigating to correct directory...
cd /d "D:\Route\React\freshcart\freshcart"

echo Current directory: %CD%
echo.

echo Checking for package.json...
if exist "package.json" (
    echo ✅ Found package.json!
    echo.
    echo Starting development server...
    echo The website will open at: http://localhost:5173
    echo.
    npm run dev
) else (
    echo ❌ package.json not found!
    echo Please check the directory path.
    echo.
    pause
)
