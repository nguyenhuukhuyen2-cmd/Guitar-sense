#!/bin/bash
set -e
echo "=== GuitarSense Android Builder ==="
npm install
if [ ! -d "android" ]; then
  npx cap add android
  node scripts/patch-android.js
fi
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
echo ""
echo "XONG! File APK nam tai: android/app/build/outputs/apk/debug/app-debug.apk"
