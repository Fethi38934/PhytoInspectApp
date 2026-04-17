# 🌿 PhytoInspect 2026
**إعداد: راقب فتحي — مفتش رئيسي للصحة النباتية | ولاية تيسمسيلت**

---

## 📦 هيكل المشروع

```
PhytoInspect2026/
├── app/
│   ├── _layout.tsx              # Root layout + OTA Updates
│   ├── (tabs)/
│   │   ├── _layout.tsx          # Glassmorphic header + tab bar
│   │   ├── index.tsx            # 🔍 محرك البحث الفوري
│   │   ├── camera.tsx           # 📷 كاميرا + AI Vision
│   │   ├── advisor.tsx          # 🧠 المستشار الذكي FRAC
│   │   └── inspector.tsx        # 👨‍🔬 بطاقة المفتش + OTA
│   └── disease/
│       └── [id].tsx             # 📋 بطاقة المرض الكاملة
├── src/
│   ├── store/
│   │   └── useAppStore.ts       # Zustand + Search Index < 10ms
│   └── data/
│       └── diseases.json        # 52 سجل من GUIDE MASTER 2026
├── app.json                     # إعدادات Expo + APK + OTA
├── eas.json                     # EAS Build configuration
├── package.json                 # جميع المكتبات 2026
├── tailwind.config.js           # Dark theme للحقل
├── metro.config.js              # NativeWind
└── babel.config.js
```

---

## 🚀 خطوات التثبيت والتشغيل

### 1. المتطلبات
```bash
node --version  # >= 18.x
npm --version   # >= 9.x
```

### 2. تثبيت المكتبات
```bash
cd PhytoInspect2026
npm install
```

### 3. تشغيل على الهاتف (مباشر)
```bash
npx expo start

# للأندرويد عبر USB
npx expo start --android

# للـ iOS
npx expo start --ios
```

---

## 🔨 بناء ملف APK

### الخطوة 1: إنشاء حساب Expo
```bash
# سجّل في expo.dev مجاناً
npm install -g eas-cli
eas login
```

### الخطوة 2: ربط المشروع
```bash
eas init
# احفظ الـ projectId في app.json
```

### الخطوة 3: بناء APK للتوزيع المباشر
```bash
eas build --platform android --profile preview
# ← ينتج ملف .apk يمكن تثبيته مباشرة
```

### الخطوة 4: بناء AAB لـ Play Store (اختياري)
```bash
eas build --platform android --profile production
# ← ينتج .aab مُحسَّن للـ Play Store
```

---

## 🔄 نظام التحديث التلقائي (OTA)

```bash
# نشر تحديث بيانات جديد (بدون APK جديد)
eas update --auto --message "تحديث قائمة المبيدات 2026"
```

التطبيق يتحقق تلقائياً من التحديثات عند كل تشغيل.
**اسمك (راقب فتحي) لن يتغير — مضمّن في الكود مباشرة.**

---

## 🧠 تفعيل AI Vision الحقيقي (اختياري)

لتفعيل TensorFlow.js MobileNetV3 الحقيقي:

```bash
npm install @tensorflow/tfjs @tensorflow/tfjs-react-native
npm install @tensorflow-models/mobilenet expo-gl
```

ثم في `app/(tabs)/camera.tsx` — استبدل دالة `analyzeImage` بـ:

```typescript
import * as tf from '@tensorflow/tfjs';
import '@tensorflow/tfjs-react-native';
import * as mobilenet from '@tensorflow-models/mobilenet';

async function analyzeImage(imageUri: string) {
  await tf.ready();
  const model = await mobilenet.load({ version: 2, alpha: 1.0 });
  // تحميل الصورة كـ tensor
  const response = await fetch(imageUri);
  const imageData = await response.arrayBuffer();
  const imageTensor = tf.node
    ? tf.node.decodeJpeg(new Uint8Array(imageData))
    : tf.browser.fromPixels(...);
  
  const predictions = await model.classify(imageTensor);
  // مطابقة مع الصور المرجعية المخزنة محلياً
}
```

---

## 📸 إضافة الصور المرجعية الحقيقية

ضع صور الأمراض في:
```
assets/
└── references/
    ├── disease_1_1.jpg   # مرض 1، صورة 1
    ├── disease_1_2.jpg   # مرض 1، صورة 2
    ...
    └── disease_52_5.jpg  # مرض 52، صورة 5
```

ثم حدّث `src/data/diseases.json`:
```json
{
  "id": "1",
  "referenceImages": [
    "../../assets/references/disease_1_1.jpg",
    ...
  ]
}
```

---

## ⚙️ المكتبات الرئيسية المستخدمة

| المكتبة | الإصدار | الوظيفة |
|---------|---------|---------|
| Expo | ~52.0 | إطار العمل الرئيسي |
| Expo Router | ~4.0 | التنقل بين الشاشات |
| Zustand | ^5.0 | إدارة الحالة |
| NativeWind | ^4.1 | Tailwind CSS |
| FlashList | 1.7.1 | قوائم عالية الأداء |
| expo-camera | ~15.0 | كاميرا احترافية |
| TensorFlow.js | ^4.22 | الذكاء الاصطناعي |
| expo-updates | ~0.26 | OTA Updates |
| expo-blur | ~13.0 | تأثير Glassmorphism |

---

## 📊 البيانات المضمّنة

- **52 سجل** مرض وآفة من GUIDE MASTER 2026
- **15 محصول** زراعي
- **5 أنواع** (فطري، بكتيري، حشري، فيروسي، نيماتودا)
- جميع بيانات FRAC/IRAC للتناوب الذكي
- فترات DAR كاملة للسلامة

---

*© 2026 راقب فتحي — مفتش رئيسي للصحة النباتية — ولاية تيسمسيلت*
