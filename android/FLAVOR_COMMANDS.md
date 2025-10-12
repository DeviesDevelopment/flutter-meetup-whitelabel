# Quick Reference: Flavor Commands

## 🚀 Run Commands

### Development (Debug)
```bash
# Willys
flutter run --flavor willys --dart-define=FLAVOR=willys

# Coop
flutter run --flavor coop --dart-define=FLAVOR=coop
```

### Release Mode
```bash
# Willys
flutter run --flavor willys --dart-define=FLAVOR=willys --release

# Coop
flutter run --flavor coop --dart-define=FLAVOR=coop --release
```

## 📦 Build Commands

### APK (Android)

**Debug:**
```bash
flutter build apk --flavor willys --debug
flutter build apk --flavor coop --debug
```

**Release:**
```bash
flutter build apk --flavor willys --release
flutter build apk --flavor coop --release
```

**Output location:**
- `build/app/outputs/flutter-apk/app-willys-debug.apk`
- `build/app/outputs/flutter-apk/app-coop-debug.apk`
- `build/app/outputs/flutter-apk/app-willys-release.apk`
- `build/app/outputs/flutter-apk/app-coop-release.apk`

### App Bundle (for Play Store)

```bash
flutter build appbundle --flavor willys --release
flutter build appbundle --flavor coop --release
```

**Output location:**
- `build/app/outputs/bundle/willysRelease/app-willys-release.aab`
- `build/app/outputs/bundle/coopRelease/app-coop-release.aab`

## 🧹 Clean Build

When switching between flavors or after changes:
```bash
flutter clean
flutter pub get
flutter run --flavor willys --dart-define=FLAVOR=willys
```

## 📱 Install on Device

### Using Flutter
```bash
# Install and run
flutter run --flavor willys --dart-define=FLAVOR=willys

# Build and install without running
flutter install --flavor willys
```

### Using ADB
```bash
# Install specific APK
adb install build/app/outputs/flutter-apk/app-willys-debug.apk
adb install build/app/outputs/flutter-apk/app-coop-debug.apk

# Install both for side-by-side testing
adb install build/app/outputs/flutter-apk/app-willys-debug.apk && \
adb install build/app/outputs/flutter-apk/app-coop-debug.apk
```

## 🧪 Test Commands

### Unit Tests
```bash
flutter test --dart-define=FLAVOR=willys
flutter test --dart-define=FLAVOR=coop
```

### Integration Tests
```bash
flutter drive --target=test_driver/app.dart --flavor willys --dart-define=FLAVOR=willys
flutter drive --target=test_driver/app.dart --flavor coop --dart-define=FLAVOR=coop
```

## 🔍 Inspect & Debug

### Check Build Variants
```bash
cd android
./gradlew tasks --all | grep assemble
```

Output should include:
- `assembleWillysDebug`
- `assembleWillysRelease`
- `assembleCoopDebug`
- `assembleCoopRelease`

### Build Specific Variant (Gradle)
```bash
cd android
./gradlew assembleWillysDebug
./gradlew assembleCoopRelease
```

### List Installed Apps
```bash
# Check if both flavors are installed
adb shell pm list packages | grep mygrocery
```

Should show:
- `com.mygrocery.willys`
- `com.mygrocery.coop`

### Uninstall
```bash
adb uninstall com.mygrocery.willys
adb uninstall com.mygrocery.coop
```

## 🎨 VS Code / Cursor

### Launch Configurations Available:
1. `Willys Debug` - Debug mode with hot reload
2. `Willys Release` - Release mode (no hot reload)
3. `Coop Debug` - Debug mode with hot reload
4. `Coop Release` - Release mode (no hot reload)

**Usage:**
1. Press `F5` or `Cmd/Ctrl + Shift + D`
2. Select configuration from dropdown
3. Click play button

## 📊 Build Analysis

### APK Size
```bash
# Build release APKs
flutter build apk --flavor willys --release
flutter build apk --flavor coop --release

# Check sizes
ls -lh build/app/outputs/flutter-apk/
```

### APK Analysis (Android Studio)
```bash
# Open APK in Android Studio
open -a "Android Studio" build/app/outputs/flutter-apk/app-willys-release.apk
```

## 🔧 Gradle Tasks

### Common Gradle Commands
```bash
cd android

# Clean
./gradlew clean

# Build all variants
./gradlew assemble

# Build specific flavor + build type
./gradlew assembleWillysDebug
./gradlew assembleWillysRelease
./gradlew assembleCoopDebug
./gradlew assembleCoopRelease

# Generate app bundles
./gradlew bundleWillysRelease
./gradlew bundleCoopRelease
```

## 🐛 Troubleshooting Commands

### Clear Everything
```bash
flutter clean
cd android
./gradlew clean
cd ..
flutter pub get
```

### Check Flutter Doctor
```bash
flutter doctor -v
```

### Check Gradle Issues
```bash
cd android
./gradlew --info assembleWillysDebug 2>&1 | tee gradle.log
```

### Verify Flavor Configuration
```bash
cd android
./gradlew -q app:dependencies --configuration willysDebugRuntimeClasspath
./gradlew -q app:dependencies --configuration coopDebugRuntimeClasspath
```

## 📝 Environment Variables for CI/CD

### GitHub Actions / GitLab CI
```yaml
- name: Build Willys Release
  run: |
    flutter build apk --flavor willys --release --dart-define=FLAVOR=willys
    
- name: Build Coop Release
  run: |
    flutter build apk --flavor coop --release --dart-define=FLAVOR=coop
```

### Build Both Flavors
```bash
#!/bin/bash
# build_all.sh

echo "Building Willys..."
flutter build apk --flavor willys --release --dart-define=FLAVOR=willys

echo "Building Coop..."
flutter build apk --flavor coop --release --dart-define=FLAVOR=coop

echo "Build complete!"
ls -lh build/app/outputs/flutter-apk/*.apk
```

## 🎯 Common Workflows

### Test Both Flavors Locally
```bash
# Clean start
flutter clean && flutter pub get

# Build both debug APKs
flutter build apk --flavor willys --debug
flutter build apk --flavor coop --debug

# Install both
adb install build/app/outputs/flutter-apk/app-willys-debug.apk
adb install build/app/outputs/flutter-apk/app-coop-debug.apk

# Verify both installed
adb shell pm list packages | grep mygrocery
```

### Prepare for Play Store
```bash
# Build release bundles
flutter build appbundle --flavor willys --release
flutter build appbundle --flavor coop --release

# Outputs ready for upload:
# build/app/outputs/bundle/willysRelease/app-willys-release.aab
# build/app/outputs/bundle/coopRelease/app-coop-release.aab
```

## 📱 Device-Specific Testing

### Test on Specific Device
```bash
# List devices
flutter devices

# Run on specific device
flutter run --flavor willys --dart-define=FLAVOR=willys -d <device-id>
```

### Test on Emulator
```bash
# Start emulator
emulator -avd Pixel_6_API_33

# Run
flutter run --flavor willys --dart-define=FLAVOR=willys
```

---

**Tip**: Add these commands as shell aliases for quick access:
```bash
# Add to ~/.zshrc or ~/.bashrc
alias willys-run='flutter run --flavor willys --dart-define=FLAVOR=willys'
alias coop-run='flutter run --flavor coop --dart-define=FLAVOR=coop'
alias willys-build='flutter build apk --flavor willys --release'
alias coop-build='flutter build apk --flavor coop --release'
```

