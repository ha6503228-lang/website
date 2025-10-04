@echo off
title FreshCart - Fix Login Issues
echo ========================================
echo    FreshCart - Fix Login Issues
echo ========================================
echo.

echo [1/4] Opening test page...
start test-login.html
echo ✅ Test page opened
echo.

echo [2/4] Opening login page...
start http://localhost:5173/login
echo ✅ Login page opened
echo.

echo [3/4] Opening register page...
start http://localhost:5173/register
echo ✅ Register page opened
echo.

echo [4/4] Instructions:
echo.
echo ========================================
echo    حل مشكلة تسجيل الدخول
echo ========================================
echo.
echo المشكلة: "Incorrect email or password"
echo.
echo الحلول:
echo 1. سجل حساب جديد في صفحة التسجيل
echo 2. استخدم البيانات التالية:
echo    - الاسم: Ahmed Ali
echo    - البريد الإلكتروني: ahmed@test.com
echo    - كلمة المرور: 12345678
echo    - تأكيد كلمة المرور: 12345678
echo    - رقم الهاتف: 01012345678
echo.
echo 3. بعد التسجيل، استخدم نفس البيانات لتسجيل الدخول
echo.
echo 4. إذا استمرت المشكلة، جرب مسح البيانات المحفوظة:
echo    - اضغط F12
echo    - اذهب إلى Application > Local Storage
echo    - احذف جميع البيانات
echo.
echo ========================================
echo.

pause
