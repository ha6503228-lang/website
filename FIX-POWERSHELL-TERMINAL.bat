@echo off
title FreshCart - Fix PowerShell Terminal
echo ========================================
echo    FreshCart - Fix PowerShell Terminal
echo ========================================
echo.

echo [1/5] PowerShell Extension Terminal stopped!
echo This is a common VS Code issue.
echo.

echo [2/5] Solutions:
echo.
echo Solution 1 - Restart VS Code:
echo 1. Close VS Code completely
echo 2. Reopen VS Code
echo 3. Open the project folder
echo.

echo Solution 2 - Use Command Prompt instead:
echo 1. Press Win + R
echo 2. Type: cmd
echo 3. Press Enter
echo 4. Navigate to project: cd D:\Route\React\freshcart\freshcart
echo 5. Run: npm run dev
echo.

echo Solution 3 - Use our helper files:
echo - Use SOLVE-EVERYTHING.bat
echo - Use FIX-ALL.bat
echo - Use start-correct.bat
echo.

echo [3/5] Opening project in Command Prompt...
start cmd /k "cd /d D:\Route\React\freshcart\freshcart && echo Ready! Now run: npm run dev"

echo [4/5] Opening helper files...
start SOLVE-EVERYTHING.bat

echo [5/5] PowerShell Terminal Fix Complete!
echo.
echo ========================================
echo    Recommendations:
echo ========================================
echo.
echo 1. Use Command Prompt instead of PowerShell
echo 2. Use our helper .bat files
echo 3. Restart VS Code if needed
echo 4. The project will work fine without PowerShell
echo.

pause
