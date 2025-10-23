# White-label Setup Guide

This document explains how to build and run the Flutter app for different white-label brands.

## Overview

The app now supports white-labeling for two brands:
- **Willys** - Grocery brand
- **Coop** - Grocery brand

Both Android and iOS platforms are configured with separate build variants/targets for each brand.

## Android Setup

### Build Variants

Android uses **product flavors** to create separate builds for each brand:

- `willysDebug` / `willysRelease` - Willys branded builds
- `coopDebug` / `coopRelease` - Coop branded builds

### Configuration

Each flavor has unique:
- Application ID (package name)
- App display name
- Icons and splash screens
- BuildConfig.BRAND value

### Building Android

#### Using Gradle (Direct)
```bash
# Build Willys Debug APK
./gradlew :app:assembleWillysDebug

# Build Willys Release APK
./gradlew :app:assembleWillysRelease

# Build Coop Debug APK
./gradlew :app:assembleCoopDebug

# Build Coop Release APK
./gradlew :app:assembleCoopRelease
```

#### Using Flutter (Recommended)
```bash
# Build and run Willys
flutter run --flavor willys -t lib/main.dart --dart-define=FLAVOR=willys

# Build and run Coop
flutter run --flavor coop -t lib/main.dart --dart-define=FLAVOR=coop

# Build APKs
flutter build apk --flavor willys --dart-define=FLAVOR=willys
flutter build apk --flavor coop --dart-define=FLAVOR=coop

# Build App Bundles
flutter build appbundle --flavor willys --dart-define=FLAVOR=willys
flutter build appbundle --flavor coop --dart-define=FLAVOR=coop
```

## iOS Setup

### Targets and Schemes

iOS uses separate **targets and schemes** for each brand:

- **Runner-willys** - Willys target and scheme
- **Runner-coop** - Coop target and scheme

### Configuration

Each target has unique:
- Bundle Identifier
- Display Name (localized via InfoPlist.strings)
- App Icons (separate asset catalogs)
- Build settings (BRAND value)

### Setting up iOS Targets

**IMPORTANT**: You need to manually create the iOS targets in Xcode.

Run the setup script for detailed instructions:
```bash
./ios/setup_ios_targets.sh
```

Or follow these steps:

1. **Open Xcode Project**:
   - Open `ios/Runner.xcodeproj` in Xcode

2. **Create Targets**:
   - Select the project in Project Navigator
   - Click the '+' button under TARGETS
   - Duplicate the "Runner" target twice
   - Name them: `Runner-willys` and `Runner-coop`

3. **Configure Each Target**:
   - **Runner-willys**:
     - Bundle ID: `com.example.whitelabel.willys`
     - Product Name: `Willys`
     - App Icon: `AppIconWillys`
     - User-Defined Setting: `BRAND = willys`
   - **Runner-coop**:
     - Bundle ID: `com.example.whitelabel.coop`
     - Product Name: `Coop`
     - App Icon: `AppIconCoop`
     - User-Defined Setting: `BRAND = coop`

4. **Create Schemes**:
   - Go to Product > Scheme > Manage Schemes
   - Create schemes: `Runner-willys` and `Runner-coop`

5. **Set InfoPlist.strings**:
   - In each target's Info tab, set the Info.plist to use the corresponding InfoPlist-[brand].strings file

### Building iOS

#### Using Flutter
```bash
# Build Willys
flutter build ios --flavor willys --dart-define=FLAVOR=willys

# Build Coop
flutter build ios --flavor coop --dart-define=FLAVOR=coop

# Run on device/simulator (requires proper scheme setup)
flutter run --flavor willys -t lib/main.dart --dart-define=FLAVOR=willys
flutter run --flavor coop -t lib/main.dart --dart-define=FLAVOR=coop
```

#### Using xcodebuild
```bash
# Build Willys Release
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner-willys -configuration Release -sdk iphoneos build

# Build Coop Release
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner-coop -configuration Release -sdk iphoneos build

# Archive for distribution
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner-willys -configuration Release -archivePath build/Runner-willys.xcarchive archive
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner-coop -configuration Release -archivePath build/Runner-coop.xcarchive archive
```

## Customization

### Icons and Assets

#### Android
- Replace icons in `android/app/src/[flavor]/res/mipmap-*` directories
- Update adaptive icon configurations in `android/app/src/[flavor]/res/mipmap-anydpi-v26/ic_launcher.xml`

#### iOS
- Replace icons in `ios/Runner/Assets.xcassets/AppIcon[Brand].appiconset/`
- Update Contents.json files as needed

### Splash Screens

#### Android
- Modify splash screen colors in `android/app/src/[flavor]/res/values-v31/styles.xml`
- Update splash screen drawables in `android/app/src/[flavor]/res/drawable/` directories

#### iOS
- Update LaunchScreen.storyboard for each target
- Or use SwiftUI-based launch screens if preferred

### Theming

The Flutter app reads the brand from native configuration and applies appropriate themes:

- **Willys**: Blue theme (WillysColors)
- **Coop**: Red theme (CoopColors)

Themes are defined in `lib/config/flavor_themes.dart` and applied in `lib/main.dart`.

## Native Bridge

The app uses a MethodChannel to communicate between Flutter and native layers:

- **Channel**: `com.example.flutter_meetup_whitelabel/brand`
- **Method**: `getBrand`

### Android Implementation
- Located in `MainActivity.kt`
- Returns `BuildConfig.BRAND` (set by product flavor)

### iOS Implementation
- Located in `AppDelegate.swift`
- Returns `AppBrand` from Info.plist (set by build configuration)

## CI/CD Setup

### Android
Create separate build jobs for each flavor:

```yaml
# Example GitHub Actions
- name: Build Willys APK
  run: ./gradlew :app:assembleWillysRelease

- name: Build Coop APK
  run: ./gradlew :app:assembleCoopRelease
```

### iOS
Create separate build jobs for each target:

```yaml
# Example GitHub Actions
- name: Build Willys IPA
  run: |
    xcodebuild -workspace ios/Runner.xcworkspace \
               -scheme Runner-willys \
               -configuration Release \
               -archivePath build/Runner-willys.xcarchive \
               archive

- name: Build Coop IPA
  run: |
    xcodebuild -workspace ios/Runner.xcworkspace \
               -scheme Runner-coop \
               -configuration Release \
               -archivePath build/Runner-coop.xcarchive \
               archive
```

## Testing

### Android
- Install different flavors on the same device (different package names)
- Test that icons, names, and themes are correct
- Verify FileProvider authorities are unique
- Test deep links if configured

### iOS
- Install different targets on the same device (different bundle IDs)
- Test that icons, names, and themes are correct
- Verify Universal Links if configured

## Troubleshooting

### Android Issues

1. **BuildConfig.BRAND not found**
   - Clean and rebuild: `./gradlew clean build`
   - Check that product flavors are correctly defined in `build.gradle.kts`

2. **App icons not showing**
   - Verify mipmap directories exist in flavor-specific folders
   - Check that `ic_launcher.xml` references correct foreground/background

3. **Manifest placeholders not working**
   - Ensure `defaultConfig` has fallback values for placeholders
   - Check that flavor configurations override the placeholders correctly

### iOS Issues

1. **Bundle ID conflicts**
   - Ensure each target has a unique bundle identifier
   - Check that schemes are correctly configured

2. **App icons not showing**
   - Verify asset catalog names match target build settings
   - Check that Contents.json files are correct

3. **Display name not localized**
   - Ensure InfoPlist-[brand].strings files are correctly configured
   - Check that target's Info tab references the correct strings file

### Flutter Issues

1. **Brand detection not working**
   - Check that MethodChannel is properly implemented in both platforms
   - Verify channel name matches between Flutter and native code

2. **Theme not applying**
   - Ensure `FlavorConfig` is initialized before `runApp()`
   - Check that theme constants are correctly defined

## Support

For issues or questions:
1. Check this README for common solutions
2. Verify all manual Xcode configuration steps are completed
3. Test with both `--dart-define` and native bridge approaches
4. Clean and rebuild both native and Flutter components
