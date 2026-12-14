# Bell Duel – جرس التحدي

Two-player first-press-wins buzzer. Flutter / Dart, Android, fully offline.

## Build the APK

Prerequisite: Flutter SDK + Android SDK (`flutter doctor` should be green).

```bash
chmod +x setup_and_build.sh
./setup_and_build.sh
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

The script runs `flutter create` to generate the Gradle files, then applies
`android_overrides/` (manifest with landscape lock and no INTERNET permission,
launcher icons) and builds a release APK.

## Structure

```
lib/main.dart               startup: landscape, immersive mode, wakelock
lib/bell_duel_screen.dart   state (selectedPlayer), sound, layout
lib/bell_side.dart          one contestant half (pointer-down, animations)
lib/reset_button.dart       centered circular reset button
assets/images/bell.png      bell image (used for both sides)
assets/sounds/bell.wav      bundled bell sound
android_overrides/          AndroidManifest.xml + launcher icons
```

## How first-press-wins works

`_selectedPlayer` (`null | 1 | 2`) is the only state. Each half listens to
pointer-down. The handler checks it, sets it, and only then repaints and plays
the sound, all synchronously, so simultaneous touches are processed one after
the other and only the first is accepted. Reset sets it back to `null` and
plays nothing.
