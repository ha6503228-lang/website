@echo off
title FreshCart - Copy All Files
echo ========================================
echo    FreshCart - Copy All Files
echo ========================================
echo.

echo [1/4] Creating backup directory...
if not exist "D:\FreshCart-Updated" mkdir "D:\FreshCart-Updated"
echo ✅ Backup directory created
echo.

echo [2/4] Copying updated Navbar.jsx...
copy "src\Components\Navbar\Navbar.jsx" "D:\FreshCart-Updated\Navbar-FIXED.jsx"
if %errorlevel% neq 0 (
    echo ❌ Failed to copy Navbar.jsx
) else (
    echo ✅ Navbar.jsx copied
)
echo.

echo [3/4] Copying all helper files...
copy "SOLVE-EVERYTHING.bat" "D:\FreshCart-Updated\"
copy "SAVE-PROJECT.bat" "D:\FreshCart-Updated\"
copy "fix-powershell.ps1" "D:\FreshCart-Updated\"
copy "test-website.html" "D:\FreshCart-Updated\"
copy "start-correct.bat" "D:\FreshCart-Updated\"
copy "go-to-correct-folder.bat" "D:\FreshCart-Updated\"
copy "USE-CMD.bat" "D:\FreshCart-Updated\"
copy "website.html" "D:\FreshCart-Updated\"
copy "CHANGES-MADE.txt" "D:\FreshCart-Updated\"
copy "Navbar-FIXED.jsx" "D:\FreshCart-Updated\"
echo ✅ Helper files copied
echo.

echo [4/4] Creating instructions file...
echo FreshCart - Updated Files > "D:\FreshCart-Updated\README.txt"
echo. >> "D:\FreshCart-Updated\README.txt"
echo Updated files: >> "D:\FreshCart-Updated\README.txt"
echo - Navbar-FIXED.jsx (Fixed JWT token issues) >> "D:\FreshCart-Updated\README.txt"
echo. >> "D:\FreshCart-Updated\README.txt"
echo Helper files: >> "D:\FreshCart-Updated\README.txt"
echo - SOLVE-EVERYTHING.bat (Fix all issues) >> "D:\FreshCart-Updated\README.txt"
echo - SAVE-PROJECT.bat (Save project) >> "D:\FreshCart-Updated\README.txt"
echo - fix-powershell.ps1 (Fix PowerShell) >> "D:\FreshCart-Updated\README.txt"
echo - test-website.html (Test website) >> "D:\FreshCart-Updated\README.txt"
echo. >> "D:\FreshCart-Updated\README.txt"
echo To apply changes: >> "D:\FreshCart-Updated\README.txt"
echo 1. Replace your Navbar.jsx with Navbar-FIXED.jsx >> "D:\FreshCart-Updated\README.txt"
echo 2. Use helper files to fix any issues >> "D:\FreshCart-Updated\README.txt"
echo 3. Run: npm install >> "D:\FreshCart-Updated\README.txt"
echo 4. Run: npm run dev >> "D:\FreshCart-Updated\README.txt"
echo ✅ Instructions created
echo.

echo ========================================
echo    All Files Copied Successfully!
echo ========================================
echo.
echo Location: D:\FreshCart-Updated
echo.
echo Files included:
echo - Navbar-FIXED.jsx (Updated component)
echo - All helper files
echo - Instructions and documentation
echo.

pause
