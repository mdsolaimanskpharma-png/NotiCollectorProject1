#!/usr/bin/env bash
set -e
./gradlew assembleDebug
APK=app/build/outputs/apk/debug/app-debug.apk
if [ -z "$ADB_DEVICE_ARG" ]; then
  echo "Installing $APK on connected device (requires adb)..."
  adb install -r "$APK"
else
  adb -s "$ADB_DEVICE_ARG" install -r "$APK"
fi
