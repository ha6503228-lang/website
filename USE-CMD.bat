@echo off
title FreshCart - Use Command Prompt
echo ========================================
echo    FreshCart - Use Command Prompt
echo ========================================
echo.

echo [1/4] Opening Command Prompt in correct directory...
echo.

echo Please run these commands in the new Command Prompt window:
echo.
echo 1. cd D:\Route\React\freshcart\freshcart
echo 2. npm install
echo 3. npm run dev
echo.

echo Opening Command Prompt...
start cmd /k "cd /d D:\Route\React\freshcart\freshcart && echo Ready! Now run: npm install && npm run dev"

pause
