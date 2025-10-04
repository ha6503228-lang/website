# 🛒 FreshCart - كيفية تشغيل المشروع

## المشكلة الحالية
المشروع لا يعمل بسبب مشكلة في PowerShell Execution Policy في Windows.

## الحلول المقترحة

### الحل الأول: استخدام Command Prompt (الأسهل)
1. اضغط `Win + R` واكتب `cmd`
2. اضغط `Ctrl + Shift + Enter` لفتح Command Prompt كـ Administrator
3. اذهب إلى مجلد المشروع:
   ```
   cd "D:\Route\React\freshcart\freshcart"
   ```
4. شغل الأوامر التالية:
   ```
   npm install
   npm run dev
   ```

### الحل الثاني: تغيير PowerShell Execution Policy
1. اضغط `Win + X` واختر "Windows PowerShell (Admin)"
2. شغل الأمر التالي:
   ```
   Set-ExecutionPolicy RemoteSigned
   ```
3. اكتب `Y` واضغط Enter
4. اذهب إلى مجلد المشروع وشغل:
   ```
   npm install
   npm run dev
   ```

### الحل الثالث: استخدام VS Code
1. افتح المشروع في VS Code
2. اضغط `Ctrl + `` (backtick) لفتح Terminal
3. شغل:
   ```
   npm install
   npm run dev
   ```

### الحل الرابع: استخدام الملفات الجاهزة
1. اضغط مرتين على `run-project.bat`
2. أو اضغط كليك يمين على `start-project.ps1` واختر "Run with PowerShell"

## بعد حل المشكلة
- سيفتح الموقع على: `http://localhost:5173`
- إذا لم يفتح تلقائياً، افتح المتصفح واذهب إلى الرابط أعلاه

## ملاحظات مهمة
- تأكد من أن Node.js مثبت على جهازك
- تأكد من أن npm يعمل بشكل صحيح
- إذا استمرت المشكلة، جرب إعادة تشغيل الكمبيوتر

## الملفات المساعدة
- `test.html` - صفحة اختبار مع التعليمات
- `run-project.bat` - ملف batch لتشغيل المشروع
- `start-project.ps1` - ملف PowerShell لتشغيل المشروع

