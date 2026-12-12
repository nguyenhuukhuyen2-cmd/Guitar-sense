@echo off
echo === GuitarSense Android Builder ===
call npm install
if not exist android (
    call npx cap add android
    node scripts/patch-android.js
)
call npx cap sync android
cd android
call gradlew.bat assembleDebug
echo.
echo XONG! File APK nam tai: android\app\build\outputs\apk\debug\app-debug.apk
pause
