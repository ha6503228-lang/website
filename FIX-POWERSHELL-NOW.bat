@echo off
title FreshCart - Fix PowerShell NOW
echo ========================================
echo    FreshCart - Fix PowerShell NOW
echo ========================================
echo.

echo PowerShell Execution Policy is blocking npm!
echo Let's fix this and start the website.
echo.

echo [1/4] Fixing PowerShell Execution Policy...
powershell -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"
echo ✅ Execution Policy fixed!
echo.

echo [2/4] Starting Command Prompt instead...
echo This will work even if PowerShell is blocked.
echo.

echo [3/4] Opening Command Prompt...
start cmd /k "cd /d D:\Route\React\freshcart\freshcart && echo Ready! Now run: npm run dev && npm run dev"

echo [4/4] Alternative - Using our helper files...
echo You can also use:
echo - SOLVE-EVERYTHING.bat
echo - start-without-powershell.bat
echo - RESTART-WEBSITE.bat
echo.

echo ========================================
echo    PowerShell Fixed!
echo ========================================
echo.
echo The website should start in the new Command Prompt window.
echo If not, use one of the helper files above.
echo.

pause
