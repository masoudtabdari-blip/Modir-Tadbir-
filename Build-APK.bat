@echo off
setlocal
cd /d "%~dp0"
where gradle >nul 2>nul
if errorlevel 1 (
  echo Gradle is not on PATH. Open this folder in Android Studio and run Gradle Sync, then Build APK.
  pause
  exit /b 1
)
gradle :app:assembleDebug
if errorlevel 1 (pause & exit /b 1)
echo APK: app\build\outputs\apk\debug\app-debug.apk
pause
