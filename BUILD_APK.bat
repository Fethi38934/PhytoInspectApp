@echo off
chcp 65001 > nul
echo.
echo ============================================
echo    PhytoInspect 2026 - APK Builder
echo    راقب فتحي - مفتش رئيسي الصحة النباتية
echo ============================================
echo.

:: Check Node.js
node --version > nul 2>&1
if %errorlevel% neq 0 (
    echo [خطأ] Node.js غير مثبّت!
    echo حمّله من: https://nodejs.org
    pause
    exit /b 1
)
echo [✓] Node.js موجود

:: Install dependencies
echo.
echo [1/4] تثبيت المكتبات...
call npm install
if %errorlevel% neq 0 (
    echo [خطأ] فشل تثبيت المكتبات
    pause
    exit /b 1
)

:: Install EAS CLI
echo.
echo [2/4] تثبيت EAS CLI...
call npm install -g eas-cli@latest

:: Login
echo.
echo [3/4] تسجيل الدخول لـ Expo...
echo (يجب أن يكون لديك حساب في expo.dev)
call eas login

:: Build
echo.
echo [4/4] بناء APK...
echo هذه العملية تستغرق 10-20 دقيقة...
call eas build --platform android --profile standalone

echo.
echo ============================================
echo    تم بنجاح! افتح expo.dev/builds لتنزيل APK
echo ============================================
pause
