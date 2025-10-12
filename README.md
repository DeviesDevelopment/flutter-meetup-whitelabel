# Flutter Meetup White-Label Demo

Demo repository for Flutter meetup demonstrating comprehensive white-labeling implementation in Flutter with native Android support.

## 🎨 Overview

This project demonstrates a complete white-labeling solution that supports multiple branded variants of the same app:
- **Willys Connect** - Red branded variant
- **Coop Connect** - Green branded variant

Both apps can be installed side-by-side on the same device and published separately on app stores.

## 🏗️ Architecture

### Two-Layer White-Labeling

#### Flutter Layer (`lib/`)
Controls the in-app experience:
- ✅ **Theming**: Colors, typography, component styles
- ✅ **Assets**: Images shown within Flutter widgets
- ✅ **Business Logic**: Feature flags, routing, behavior
- ✅ **Copy/Text**: All UI strings

**Key Files:**
- `lib/config/app_flavor.dart` - Flavor enum and configuration
- `lib/config/flavor_themes.dart` - Theme definitions per flavor
- `lib/constants/colors.dart` - Brand colors (Willys Red, Coop Green)
- `lib/pages/my_home_page.dart` - Example flavor-aware page

#### Android Native Layer (`android/`)
Controls OS-level presentation:
- ✅ **Application ID**: Separate package names for each variant
- ✅ **App Name**: Launcher labels
- ✅ **Launcher Icons**: Adaptive icons with brand colors
- ✅ **Splash Screens**: Brand-colored launch backgrounds
- ✅ **Manifest Configuration**: Placeholders and authorities

**Key Files:**
- `android/app/build.gradle.kts` - Product flavor configuration
- `android/app/src/willys/` - Willys-specific resources
- `android/app/src/coop/` - Coop-specific resources

## 🚀 Quick Start

### Run the App

**Willys Flavor:**
```bash
flutter run --flavor willys --dart-define=FLAVOR=willys
```

**Coop Flavor:**
```bash
flutter run --flavor coop --dart-define=FLAVOR=coop
```

### Build APKs

```bash
# Debug builds
flutter build apk --flavor willys --debug
flutter build apk --flavor coop --debug

# Release builds
flutter build apk --flavor willys --release
flutter build apk --flavor coop --release
```

### Using VS Code / Cursor

1. Open Run and Debug panel (F5)
2. Select configuration:
   - `Willys Debug`
   - `Willys Release`
   - `Coop Debug`
   - `Coop Release`
3. Press play button

## 📱 Application IDs

Each flavor has a unique application ID:
- **Willys**: `com.mygrocery.willys`
- **Coop**: `com.mygrocery.coop`

This allows:
- Side-by-side installation on the same device
- Separate Google Play Store listings
- Independent version management
- Isolated data and preferences

## 🎨 Brand Colors

### Willys (Red Theme)
- Primary: `#E30613`
- Background: `#FFF8F8`
- Splash: `#CC0511`

### Coop (Green Theme)
- Primary: `#009639`
- Background: `#F5FBF7`
- Splash: `#007A2E`

## 📚 Documentation

Comprehensive documentation is available:

- **[ANDROID_WHITELABEL_SUMMARY.md](./ANDROID_WHITELABEL_SUMMARY.md)** - Implementation summary and getting started guide
- **[android/WHITELABEL_README.md](./android/WHITELABEL_README.md)** - Detailed Android configuration guide
- **[android/FLAVOR_COMMANDS.md](./android/FLAVOR_COMMANDS.md)** - Quick reference for all flavor commands

## 🔧 Project Structure

```
flutter_meetup_whitelabel/
├── lib/
│   ├── config/
│   │   ├── app_flavor.dart          # Flavor configuration
│   │   └── flavor_themes.dart       # Theme definitions
│   ├── constants/
│   │   └── colors.dart              # Brand colors
│   └── pages/
│       └── my_home_page.dart        # Example page
│
├── android/
│   └── app/
│       ├── build.gradle.kts         # Flavor configuration
│       └── src/
│           ├── main/                # Shared resources
│           ├── willys/              # Willys-specific
│           │   └── res/             # Icons, colors, strings
│           └── coop/                # Coop-specific
│               └── res/             # Icons, colors, strings
│
└── .vscode/
    └── launch.json                  # Pre-configured launches
```

## ✨ Features

### Flutter-Level Features
- ✅ Dynamic theme switching based on flavor
- ✅ Flavor-specific color palettes
- ✅ Brand-aware component styling
- ✅ Runtime flavor detection
- ✅ Flavor utilities (`FlavorConfig.isWillys()`, `FlavorConfig.isCoop()`)

### Android-Level Features
- ✅ Product flavors (Willys, Coop)
- ✅ Unique application IDs
- ✅ Flavor-specific app names
- ✅ Adaptive launcher icons with brand colors
- ✅ Brand-colored splash screens
- ✅ Manifest placeholders
- ✅ Ready for Firebase configuration per flavor
- ✅ Signing config support (not yet configured)

## 🧪 Testing

Both flavors can be tested simultaneously:

```bash
# Build both APKs
flutter build apk --flavor willys --debug
flutter build apk --flavor coop --debug

# Install both on device
adb install build/app/outputs/flutter-apk/app-willys-debug.apk
adb install build/app/outputs/flutter-apk/app-coop-debug.apk

# Verify both installed
adb shell pm list packages | grep mygrocery
```

Expected output:
```
package:com.mygrocery.willys
package:com.mygrocery.coop
```

## 📝 What's Included vs What's Placeholder

### ✅ Fully Implemented
- Product flavor configuration
- Unique application IDs
- App names per flavor
- Brand color definitions
- Splash screen colors
- Flutter theme system
- Launch configurations

### 📦 Placeholder (Ready to Replace)
- Launcher icons (using generic Flutter icon with brand colors)
- Adaptive icon foregrounds (simple "W" and "C" letters)
- Splash screen images (solid colors only, ready for brand imagery)

### 🔜 Not Yet Configured
- Firebase configuration (structure ready, needs `google-services.json`)
- Signing configurations (documented, needs keystores)
- Notification icons (can be added when needed)

## 🎯 Use Cases

This white-labeling approach is ideal for:
- Multiple retail brands from the same company
- B2B apps customized for different clients
- Regional variants of the same service
- A/B testing different branding strategies
- Multi-tenant SaaS mobile applications

## 🛠️ Requirements

- Flutter SDK 3.0+
- Dart 3.0+
- Android Studio / Xcode
- Android Gradle Plugin 8.0+

## 📖 Learn More

Check out the detailed documentation files for:
- Complete build and deployment workflows
- Firebase integration guide
- Signing configuration for Play Store
- Customization of launcher icons
- Adding more flavors
- Troubleshooting common issues

## 🤝 Contributing

This is a demo project for educational purposes. Feel free to use it as a reference for your own white-labeling implementations.

## 📄 License

This project is for demonstration purposes for the Flutter meetup.

---

**Demo Date**: October 23, 2025  
**Flutter Version**: Compatible with Flutter 3.0+  
**Platforms**: Android (iOS white-labeling can be added similarly)
