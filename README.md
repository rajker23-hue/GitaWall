# GitaWall Flutter source

This is a first V1 starter project, not a finished Play Store release.

## Included
- Home, Read Gita, Wallpapers and Settings tabs
- 30 reflections in English, Tamil and Hindi (JSON asset)
- Saved language preference
- Dark devotional visual theme
- HomeWidget data update integration and Android widget layout/provider
- GitHub Actions APK build workflow

## Not yet implemented
- Full Sanskrit scripture and verified verse-by-verse translations
- Your 20 Gemini wallpapers, wallpaper setting and automatic wallpaper schedule
- Daily notifications and automatic daily content rotation
- Widget pinning prompt / deep-link to a specific reflection
- Backup, subscriptions, ads or analytics

The wallpaper art on screen is a placeholder, not a generated Krishna image. Verse references and translations require editorial review before release.

## Build
The GitHub Actions workflow creates the Android platform files with Flutter, overlays the widget integration, and builds a release APK. Upload this project to a GitHub repository, open Actions, and run **Build Android APK**. Download the workflow artifact.

For local development with Flutter installed: `flutter create --platforms=android --org com.gitawall .`, then copy the files from `android_overlay/` into the generated `android/` folder, then run `flutter pub get` and `flutter run`.
