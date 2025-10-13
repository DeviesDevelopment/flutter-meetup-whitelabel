# iOS White-Labeling Configuration

This document describes the iOS white-labeling implementation for the Flutter Meetup Whitelabel project, supporting **Willys** and **Coop** flavors.

## Overview

The iOS project has been configured with separate schemes and build configurations for each flavor, allowing different app identities, display names, and app icons.

## Project Structure

### Schemes

Two schemes are available in addition to the default Runner scheme:

- **Willys** - Builds the Willys branded app
- **Coop** - Builds the Coop branded app

### Build Configurations

Each scheme uses flavor-specific build configurations:

#### Willys Configurations
- `Debug-Willys`
- `Release-Willys`
- `Profile-Willys`

#### Coop Configurations
- `Debug-Coop`
- `Release-Coop`
- `Profile-Coop`

### Configuration Files (xcconfig)

Located in `ios/Flutter/`:

**Willys:**
- `Debug-Willys.xcconfig`
- `Release-Willys.xcconfig`
- `Profile-Willys.xcconfig`

**Coop:**
- `Debug-Coop.xcconfig`
- `Release-Coop.xcconfig`
- `Profile-Coop.xcconfig`

Each xcconfig file defines:
- `PRODUCT_BUNDLE_IDENTIFIER` - Unique bundle ID per flavor
- `BUNDLE_DISPLAY_NAME` - App display name
- `ASSETCATALOG_COMPILER_APPICON_NAME` - App icon set name
- `SWIFT_ACTIVE_COMPILATION_CONDITIONS` - Compilation flags (WILLYS/COOP)

## Flavor-Specific Settings

### Willys
- **Bundle ID:** `com.mygrocery.willys`
- **Display Name:** Willys Connect
- **App Icon:** AppIcon-Willys
- **Compilation Flag:** WILLYS

### Coop
- **Bundle ID:** `com.mygrocery.coop`
- **Display Name:** Coop Connect
- **App Icon:** AppIcon-Coop
- **Compilation Flag:** COOP

## App Icons

App icon sets are located in `ios/Runner/Assets.xcassets/`:

- `AppIcon-Willys.appiconset/` - Willys app icons
- `AppIcon-Coop.appiconset/` - Coop app icons

**Note:** Currently both icon sets use the same placeholder icons. Replace the PNG files in each directory with your flavor-specific icons.

## Building the App

### Using Flutter CLI

#### Build for Willys (Debug)
```bash
flutter build ios --flavor willys --dart-define=APP_FLAVOR=willys
```

#### Build for Willys (Release)
```bash
flutter build ios --release --flavor willys --dart-define=APP_FLAVOR=willys
```

#### Build for Coop (Debug)
```bash
flutter build ios --flavor coop --dart-define=APP_FLAVOR=coop
```

#### Build for Coop (Release)
```bash
flutter build ios --release --flavor coop --dart-define=APP_FLAVOR=coop
```

### Using Xcode

1. Open `ios/Runner.xcworkspace` in Xcode
2. Select the desired scheme from the scheme dropdown:
   - **Willys** for Willys branded app
   - **Coop** for Coop branded app
3. Select your target device/simulator
4. Click Run (⌘R) or Archive for App Store distribution

### Running on Simulator/Device

#### Run Willys on iOS Simulator
```bash
flutter run --flavor willys --dart-define=APP_FLAVOR=willys
```

#### Run Coop on iOS Simulator
```bash
flutter run --flavor coop --dart-define=APP_FLAVOR=coop
```

## Xcode Configuration Details

### Info.plist

The `Runner/Info.plist` uses variables that are populated from the xcconfig files:

```xml
<key>CFBundleDisplayName</key>
<string>$(BUNDLE_DISPLAY_NAME)</string>
```

This allows each flavor to have its own display name without duplicating the Info.plist.

### Build Settings

The following build settings are configured per flavor in the project:

- **Product Bundle Identifier:** Unique per flavor
- **Asset Catalog Compiler - Appicon Name:** Points to flavor-specific icon set
- **Swift Active Compilation Conditions:** Enables conditional compilation in Swift code

## Using Compilation Conditions in Swift

You can use the flavor-specific compilation conditions in your Swift code:

```swift
#if WILLYS
    // Willys-specific code
    let apiEndpoint = "https://api.willys.com"
#elseif COOP
    // Coop-specific code
    let apiEndpoint = "https://api.coop.com"
#else
    // Default code
    let apiEndpoint = "https://api.default.com"
#endif
```

## App Signing and Provisioning

**Important:** Signing and provisioning profiles are not configured in this setup. You'll need to:

1. Configure signing for each flavor in Xcode:
   - Select the Runner target
   - Go to "Signing & Capabilities" tab
   - Configure signing for each build configuration (Debug-Willys, Release-Willys, etc.)

2. Each flavor may require separate provisioning profiles and certificates due to different bundle identifiers.

## Distribution

### App Store Distribution

Each flavor can be distributed as a separate app in the App Store since they have unique bundle identifiers:

1. Use the appropriate scheme (Willys or Coop)
2. Archive the app (Product → Archive in Xcode)
3. Upload to App Store Connect
4. Each app will appear as a separate listing due to unique bundle IDs

## CocoaPods

CocoaPods integration works across all configurations automatically. After adding new dependencies:

```bash
cd ios
pod install
cd ..
```

## Troubleshooting

### Build fails with "Configuration not found"
- Ensure you've run `pod install` after modifying configurations
- Clean the build folder (Product → Clean Build Folder in Xcode)

### App displays wrong name/icon
- Check that the correct scheme is selected in Xcode
- Verify the `--flavor` flag matches the scheme name when building with Flutter CLI
- Clean the build and rebuild

### CocoaPods errors
- Run `pod install` in the ios/ directory
- If issues persist, try `pod deintegrate && pod install`

## VS Code / IDE Configuration

If you're using VS Code or another IDE, you can add launch configurations for each flavor:

**Example `.vscode/launch.json`:**
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Flutter (Willys)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--flavor",
        "willys",
        "--dart-define=APP_FLAVOR=willys"
      ]
    },
    {
      "name": "Flutter (Coop)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--flavor",
        "coop",
        "--dart-define=APP_FLAVOR=coop"
      ]
    }
  ]
}
```

## Summary

✅ **Completed:**
- Two schemes (Willys, Coop) with dedicated build configurations
- Flavor-specific xcconfig files with unique bundle IDs and display names
- Separate app icon sets for each flavor
- Swift compilation conditions for native flavor-specific code
- Documentation and build commands

⚠️ **To Do (by you):**
- Configure signing certificates and provisioning profiles for each flavor
- Replace placeholder app icons with actual branded icons
- Set up any flavor-specific entitlements files if needed
- Configure Firebase or other native SDKs if flavor-specific configs are required
- Test builds on physical devices with proper signing

## Related Documentation

- [Android White-Labeling](../android/WHITELABEL_README.md)
- [Flutter Flavor Configuration](../lib/config/app_flavor.dart)
- Main project README

