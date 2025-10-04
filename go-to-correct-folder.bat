@echo off
echo ========================================
echo    FreshCart - Navigate to Correct Folder
echo ========================================
echo.

echo Current directory: %CD%
echo.

echo Navigating to the correct folder...
cd /d "D:\Route\React\freshcart\freshcart"

echo New directory: %CD%
echo.

echo Checking if package.json exists...
if exist "package.json" (
    echo ✅ package.json found!
    echo.
    echo Starting the project...
    npm run dev
) else (
    echo ❌ package.json still not found!
    echo.
    echo Please check the folder structure.
    echo Expected: D:\Route\React\freshcart\freshcart\package.json
    echo.
    pause
)
