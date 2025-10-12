# Android White-Label Configuration

This document describes the Android native white-labeling setup for the Willys and Coop variants.

## Overview

The app uses Android product flavors to support multiple branded variants that can be:
- Installed side-by-side on the same device
- Published separately on Google Play Store
- Built with different configurations, assets, and resources

## Product Flavors

### Flavor Configuration

Two flavors are defined in `android/app/build.gradle.kts`:

1. **Willys**
   - Application ID: `com.mygrocery.willys`
   - App Name: `Willys Connect`
   - Brand Color: Red (#E30613)
   - Background: #FFF8F8

2. **Coop**
   - Application ID: `com.mygrocery.coop`
   - App Name: `Coop Connect`
   - Brand Color: Green (#009639)
   - Background: #F5FBF7

## Directory Structure

```
android/app/src/
├── main/              # Shared resources across all flavors
│   ├── AndroidManifest.xml
│   ├── kotlin/
│   └── res/
│
├── willys/            # Willys-specific resources
│   └── res/
│       ├── values/
│       │   ├── colors.xml
│       │   └── strings.xml
│       ├── drawable/
│       │   ├── launch_background.xml
│       │   └── ic_launcher_foreground.xml
│       ├── drawable-v21/
│       │   └── launch_background.xml
│       ├── mipmap-*/
│       │   └── ic_launcher.png
│       └── mipmap-anydpi-v26/
│           └── ic_launcher.xml
│
└── coop/              # Coop-specific resources
    └── res/
        ├── values/
        │   ├── colors.xml
        │   └── strings.xml
        ├── drawable/
        │   ├── launch_background.xml
        │   └── ic_launcher_foreground.xml
        ├── drawable-v21/
        │   └── launch_background.xml
        ├── mipmap-*/
        │   └── ic_launcher.png
        └── mipmap-anydpi-v26/
            └── ic_launcher.xml
```

## Building and Running

### Command Line

Build specific flavor:
```bash
# Debug builds
flutter build apk --flavor willys --debug
flutter build apk --flavor coop --debug

# Release builds
flutter build apk --flavor willys --release
flutter build apk --flavor coop --release

# Run on device
flutter run --flavor willys
flutter run --flavor coop
```

### VS Code / Cursor

Add launch configurations in `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Willys (Debug)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--flavor",
        "willys",
        "--dart-define",
        "FLAVOR=willys"
      ]
    },
    {
      "name": "Coop (Debug)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--flavor",
        "coop",
        "--dart-define",
        "FLAVOR=coop"
      ]
    }
  ]
}
```

### Android Studio

1. Open `android/` folder in Android Studio
2. Select flavor from Build Variants panel (View → Tool Windows → Build Variants)
3. Choose between `willysDebug`, `willysRelease`, `coopDebug`, `coopRelease`
4. Run the app

## Customization Guide

### Adding Brand-Specific Assets

#### App Icon

1. Generate icon sets for each flavor (recommended: 48dp, 72dp, 96dp, 144dp, 192dp)
2. Place icons in respective flavor directories:
   ```
   android/app/src/willys/res/mipmap-*/ic_launcher.png
   android/app/src/coop/res/mipmap-*/ic_launcher.png
   ```

#### Adaptive Icons (Android 8.0+)

Edit the foreground icon vectors:
- `android/app/src/willys/res/drawable/ic_launcher_foreground.xml`
- `android/app/src/coop/res/drawable/ic_launcher_foreground.xml`

The background color is defined in `colors.xml` as `brand_primary`.

#### Splash Screen

Customize the launch background:
- `android/app/src/<flavor>/res/drawable/launch_background.xml` (Android 5.0 and below)
- `android/app/src/<flavor>/res/drawable-v21/launch_background.xml` (Android 5.0+)

You can add brand images by uncommenting and configuring the bitmap layer.

#### Brand Colors

Edit `android/app/src/<flavor>/res/values/colors.xml`:
```xml
<color name="brand_primary">#E30613</color>
<color name="brand_background">#FFF8F8</color>
<color name="brand_splash">#CC0511</color>
```

### Adding Firebase / Google Services

For flavor-specific Firebase configuration:

1. Create separate Firebase projects for Willys and Coop
2. Download `google-services.json` for each app
3. Place them in:
   ```
   android/app/src/willys/google-services.json
   android/app/src/coop/google-services.json
   ```
4. Add Google Services plugin to `android/app/build.gradle.kts`:
   ```kotlin
   plugins {
       id("com.google.gms.google-services")
   }
   ```

### Adding Signing Configurations

For production releases, configure separate keystores:

1. Create keystores for each flavor:
   ```bash
   keytool -genkey -v -keystore willys_release.keystore -alias willys -keyalg RSA -keysize 2048 -validity 10000
   keytool -genkey -v -keystore coop_release.keystore -alias coop -keyalg RSA -keysize 2048 -validity 10000
   ```

2. Add signing configs to `android/app/build.gradle.kts`:
   ```kotlin
   android {
       signingConfigs {
           create("willysRelease") {
               storeFile = file("willys_release.keystore")
               storePassword = System.getenv("WILLYS_STORE_PASSWORD")
               keyAlias = System.getenv("WILLYS_KEY_ALIAS")
               keyPassword = System.getenv("WILLYS_KEY_PASSWORD")
           }
           create("coopRelease") {
               storeFile = file("coop_release.keystore")
               storePassword = System.getenv("COOP_STORE_PASSWORD")
               keyAlias = System.getenv("COOP_KEY_ALIAS")
               keyPassword = System.getenv("COOP_KEY_PASSWORD")
           }
       }
       
       productFlavors {
           getByName("willys") {
               // ... existing config
               signingConfig = signingConfigs.getByName("willysRelease")
           }
           getByName("coop") {
               // ... existing config
               signingConfig = signingConfigs.getByName("coopRelease")
           }
       }
   }
   ```

3. Never commit keystores or passwords to version control!

## What's Controlled by Android Native Layer

The following aspects MUST be configured in the Android native layer (cannot be changed by Flutter at runtime):

- ✅ **Application ID** (package name) - determines Play Store listing and app identity
- ✅ **App Name** - displayed in launcher and system UI
- ✅ **Launcher Icon** - app icon on device home screen
- ✅ **Splash Screen** - initial screen before Flutter loads
- ✅ **Notification Icons** - small icons in status bar
- ✅ **Deep Links & Intent Filters** - URL schemes and app links
- ✅ **FileProvider Authorities** - for sharing files
- ✅ **Firebase Configuration** - Analytics, FCM, Crashlytics
- ✅ **Signing Configuration** - release keystores
- ✅ **Permissions** - Android manifest permissions
- ✅ **Build Configuration** - ProGuard, R8, build variants

## What's Controlled by Flutter Layer

The following aspects are controlled by Flutter code (see `lib/config/`):

- ✅ **In-app Theming** - colors, typography, component styles
- ✅ **In-app Assets** - images displayed within Flutter widgets
- ✅ **Text/Copy** - strings rendered in Flutter UI
- ✅ **Business Logic** - feature flags, routing, behavior
- ✅ **Runtime Configuration** - API endpoints, analytics events

## Flavor Detection Bridge

To automatically detect the Android flavor in Flutter:

### Option 1: Method Channel (Native Bridge)

Create a method channel in `MainActivity.kt`:

```kotlin
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.mygrocery/flavor"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "getFlavor") {
                result.success(BuildConfig.FLAVOR)
            } else {
                result.notImplemented()
            }
        }
    }
}
```

In Flutter, call:
```dart
final channel = MethodChannel('com.mygrocery/flavor');
final flavor = await channel.invokeMethod('getFlavor');
```

### Option 2: dart-define (Recommended)

Pass flavor as build argument:
```bash
flutter run --flavor willys --dart-define=FLAVOR=willys
flutter run --flavor coop --dart-define=FLAVOR=coop
```

Read in Dart:
```dart
const flavorString = String.fromEnvironment('FLAVOR', defaultValue: 'willys');
final flavor = Flavor.values.firstWhere(
  (f) => f.name == flavorString,
  orElse: () => Flavor.willys,
);
```

## Testing

### Unit Tests
```bash
# Run with specific flavor configuration
flutter test --dart-define=FLAVOR=willys
flutter test --dart-define=FLAVOR=coop
```

### Integration Tests
```bash
# Run integration tests with flavor
flutter drive --target=test_driver/app.dart --flavor willys
flutter drive --target=test_driver/app.dart --flavor coop
```

## Troubleshooting

### Build Failures

**Error**: "No flavor with name 'willys' found"
- **Solution**: Make sure you're building from the project root, not the `android/` directory

**Error**: "Duplicate resources"
- **Solution**: Check that flavor-specific resources don't conflict with `main/` resources

### Runtime Issues

**Issue**: Wrong app name or icon displayed
- **Solution**: Clean build and rebuild: `flutter clean && flutter pub get && flutter build apk --flavor willys`

**Issue**: Both flavors can't be installed simultaneously
- **Solution**: Verify each flavor has unique `applicationId` in build.gradle

### Resource Resolution

Resources are resolved in this order:
1. Flavor-specific resources (`src/<flavor>/res/`)
2. Build type resources (`src/<buildType>/res/`)
3. Main resources (`src/main/res/`)

Flavor resources override main resources when they have the same name.

## Additional Resources

- [Android Product Flavors Documentation](https://developer.android.com/studio/build/build-variants)
- [Flutter Flavors Guide](https://docs.flutter.dev/deployment/flavors)
- [Adaptive Icons Guidelines](https://developer.android.com/guide/practices/ui_guidelines/icon_design_adaptive)

## Maintenance

When adding new native features:
1. Determine if it needs flavor-specific configuration
2. Add to appropriate flavor source sets if needed
3. Test both flavors thoroughly
4. Update this documentation

---

**Last Updated**: October 2025
**Flutter Version**: Compatible with Flutter 3.0+
**Android Gradle Plugin**: 8.0+

