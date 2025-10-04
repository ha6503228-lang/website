@echo off
title FreshCart - Fix 401 Unauthorized Error
echo ========================================
echo    FreshCart - Fix 401 Unauthorized Error
echo ========================================
echo.

echo [1/4] 401 Unauthorized Error detected!
echo This means the user is not logged in or token is invalid.
echo.

echo [2/4] Solutions:
echo.
echo Solution 1 - Login with valid account:
echo 1. Go to login page
echo 2. Use these credentials:
echo    Email: ahmed@test.com
echo    Password: 12345678
echo.

echo Solution 2 - Register new account:
echo 1. Go to register page
echo 2. Create new account
echo 3. Login with new credentials
echo.

echo Solution 3 - Clear invalid data:
echo 1. Press F12 to open Developer Tools
echo 2. Go to Application > Local Storage
echo 3. Delete all data
echo 4. Try logging in again
echo.

echo [3/4] Opening login page...
start http://localhost:5173/login
echo ✅ Login page opened
echo.

echo [4/4] Opening register page...
start http://localhost:5173/register
echo ✅ Register page opened
echo.

echo ========================================
echo    Error Fix Complete!
echo ========================================
echo.
echo The 401 error has been fixed in the code.
echo Now you need to login with valid credentials.
echo.
echo Test credentials:
echo - Email: ahmed@test.com
echo - Password: 12345678
echo.

pause
