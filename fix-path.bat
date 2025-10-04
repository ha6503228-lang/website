@echo off
echo ========================================
echo    FreshCart - Fix Path Issue
echo ========================================
echo.

echo Current directory: %CD%
echo.

echo Checking if package.json exists...
if exist "package.json" (
    echo ✅ package.json found!
    echo.
    echo Starting the project...
    npm run dev
) else (
    echo ❌ package.json not found!
    echo.
    echo Please make sure you are in the correct directory:
    echo D:\Route\React\freshcart\freshcart
    echo.
    echo Press any key to exit...
    pause > nul
)
