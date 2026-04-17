#!/bin/bash
echo ""
echo "============================================"
echo "   PhytoInspect 2026 - APK Builder"
echo "   راقب فتحي - مفتش رئيسي الصحة النباتية"
echo "============================================"
echo ""

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js غير مثبّت! حمّله من: https://nodejs.org"
    exit 1
fi
echo "✅ Node.js: $(node --version)"

# Install deps
echo ""
echo "[1/4] تثبيت المكتبات..."
npm install || { echo "❌ فشل npm install"; exit 1; }

# EAS CLI
echo ""
echo "[2/4] تثبيت EAS CLI..."
npm install -g eas-cli@latest

# Login
echo ""
echo "[3/4] تسجيل الدخول..."
eas login

# Build
echo ""
echo "[4/4] بناء APK (10-20 دقيقة)..."
eas build --platform android --profile standalone

echo ""
echo "============================================"
echo "✅ اكتمل! افتح expo.dev/builds لتنزيل APK"
echo "============================================"
