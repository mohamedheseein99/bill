#!/usr/bin/env bash
# Generates the Gradle/Android scaffolding for this project, applies the
# custom Android config (manifest + launcher icons) and builds the APK.
# Requires: Flutter SDK (3.22+) and Android SDK installed (`flutter doctor`).
set -euo pipefail
cd "$(dirname "$0")"

# `flutter create` must not clobber our sources.
mkdir -p .keep && cp -r lib pubspec.yaml .keep/
flutter create --platforms=android --org com.belduel --project-name bell_duel .
rm -rf lib && cp -r .keep/lib . && cp .keep/pubspec.yaml . && rm -rf .keep
rm -rf test   # default widget test targets the template app

# Apply custom Android config.
cp android_overrides/AndroidManifest.xml android/app/src/main/AndroidManifest.xml
cp -r android_overrides/res/. android/app/src/main/res/

flutter pub get
flutter build apk --release
echo
echo "APK: build/app/outputs/flutter-apk/app-release.apk"
