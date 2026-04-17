# 🔨 دليل بناء Standalone APK — PhytoInspect 2026
## إعداد: راقب فتحي — مفتش رئيسي للصحة النباتية

---

## ✅ المتطلبات (مرة واحدة فقط)

### 1. تثبيت Node.js
- حمّل من: https://nodejs.org (اختر LTS)
- Windows: نزّل المثبّت .msi وشغّله
- تحقق: `node --version` → يجب أن يظهر v18+

### 2. فتح Terminal / Command Prompt
- Windows: Win+R → cmd → Enter
- أو ابحث عن "PowerShell" وشغّله كمسؤول

---

## 🚀 طريقة 1: EAS Cloud Build (الأسهل — لا يحتاج Android Studio)

### الخطوات:

```bash
# الخطوة 1: ادخل لمجلد المشروع
cd PhytoInspect2026

# الخطوة 2: ثبّت المكتبات
npm install

# الخطوة 3: ثبّت EAS CLI
npm install -g eas-cli

# الخطوة 4: سجّل في expo.dev (مجاني) وادخل
eas login
# سيطلب: Email + Password (من expo.dev)

# الخطوة 5: اربط المشروع (مرة واحدة)
eas init
# اضغط Y عند السؤال

# الخطوة 6: ابنِ APK (يرفع للسحابة ويبني هناك)
eas build --platform android --profile standalone
```

### ⏱️ وقت البناء: 10-20 دقيقة

### ✅ النتيجة:
- ستظهر رسالة: **Build finished** مع رابط تنزيل
- اذهب لـ: https://expo.dev/builds لتنزيل APK
- أو انسخ رابط من Terminal مباشرة

---

## 🔧 طريقة 2: Local Build (بدون إنترنت — يحتاج Android Studio)

### المتطلبات الإضافية:
1. **Android Studio** من: https://developer.android.com/studio
2. **Java JDK 17** من: https://adoptium.net

### الخطوات:
```bash
# الخطوة 1: توليد مشروع Android الأصلي
cd PhytoInspect2026
npm install
npx expo prebuild --platform android --clean

# الخطوة 2: الدخول لمجلد Android
cd android

# Windows:
gradlew.bat assembleRelease

# macOS/Linux:
./gradlew assembleRelease

# الخطوة 3: موقع APK
# android/app/build/outputs/apk/release/app-release.apk
```

---

## 📱 تثبيت APK على الهاتف

### 1. تفعيل "المصادر غير المعروفة"
```
الإعدادات → الأمان → تثبيت تطبيقات غير معروفة
```
أو في Android الجديد:
```
الإعدادات → التطبيقات → القائمة (⋮) → وصول خاص → تثبيت تطبيقات غير معروفة
```

### 2. نقل APK للهاتف
- عبر USB: انسخ الملف للهاتف
- عبر WhatsApp: أرسل الملف لنفسك
- عبر Drive: ارفع وحمّل على الهاتف

### 3. تثبيت
- افتح الملف → اضغط تثبيت → قبول الصلاحيات

---

## 🆘 حل المشاكل الشائعة

### خطأ: "npm not found"
← Node.js غير مثبّت. حمّله من nodejs.org

### خطأ: "eas: command not found"
```bash
npm install -g eas-cli@latest
```

### خطأ: "Project not found"
```bash
eas init  # وسجّل في expo.dev مجاناً
```

### خطأ أثناء npm install
```bash
npm cache clean --force
npm install
```

### APK لا يُثبَّت
← تأكد من تفعيل "المصادر غير المعروفة" في إعدادات الهاتف

---

## 📊 مواصفات APK النهائي

| المواصفة | القيمة |
|----------|--------|
| الحجم | ~50-80 MB |
| Android الأدنى | 7.0 (API 24) |
| الصلاحيات | كاميرا، معرض الصور، موقع |
| وضع الشبكة | يعمل 100% بدون إنترنت |
| AI Vision | يحتاج إنترنت لحظياً فقط |
| التوقيع | Debug (للتوزيع الداخلي) |

---

*© 2026 راقب فتحي — مفتش رئيسي للصحة النباتية — ولاية تيسمسيلت*
