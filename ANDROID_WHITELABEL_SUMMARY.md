# Android White-Label Implementation Summary

## ✅ What Has Been Completed

### 1. Product Flavor Configuration
- ✅ Added `flavorDimensions "brand"` to `android/app/build.gradle.kts`
- ✅ Created two product flavors: **Willys** and **Coop**
- ✅ Configured unique application IDs:
  - Willys: `com.mygrocery.willys`
  - Coop: `com.mygrocery.coop`
- ✅ Set up manifest placeholders for app labels and provider authorities

### 2. Flavor Source Sets Created

#### Willys Flavor (`android/app/src/willys/`)
```
willys/
└── res/
    ├── values/
    │   ├── colors.xml         # Willys brand colors (Red #E30613)
    │   └── strings.xml        # App name: "Willys Connect"
    ├── drawable/
    │   ├── launch_background.xml          # Splash screen
    │   └── ic_launcher_foreground.xml     # Adaptive icon foreground
    ├── drawable-v21/
    │   └── launch_background.xml          # Android 5.0+ splash
    ├── mipmap-*/
    │   └── ic_launcher.png               # Launcher icons (5 densities)
    └── mipmap-anydpi-v26/
        └── ic_launcher.xml               # Adaptive icon config
```

#### Coop Flavor (`android/app/src/coop/`)
```
coop/
└── res/
    ├── values/
    │   ├── colors.xml         # Coop brand colors (Green #009639)
    │   └── strings.xml        # App name: "Coop Connect"
    ├── drawable/
    │   ├── launch_background.xml          # Splash screen
    │   └── ic_launcher_foreground.xml     # Adaptive icon foreground
    ├── drawable-v21/
    │   └── launch_background.xml          # Android 5.0+ splash
    ├── mipmap-*/
    │   └── ic_launcher.png               # Launcher icons (5 densities)
    └── mipmap-anydpi-v26/
        └── ic_launcher.xml               # Adaptive icon config
```

### 3. Android Manifest Updates
- ✅ Updated `AndroidManifest.xml` to use `${appLabel}` placeholder
- ✅ App name now dynamically set per flavor via `manifestPlaceholders`

### 4. Brand Colors Configured

**Willys Colors:**
- Primary: `#E30613` (Red)
- Background: `#FFF8F8` (Light Pink)
- Splash: `#CC0511` (Dark Red)

**Coop Colors:**
- Primary: `#009639` (Green)
- Background: `#F5FBF7` (Light Green)
- Splash: `#007A2E` (Dark Green)

### 5. Launcher Icons
- ✅ Placeholder launcher icons copied for both flavors (all densities: mdpi, hdpi, xhdpi, xxhdpi, xxxhdpi)
- ✅ Adaptive icon configurations created (Android 8.0+)
- ✅ Simple foreground icons with "W" and "C" letters as placeholders

### 6. Splash Screens
- ✅ Flavor-specific launch backgrounds with brand colors
- ✅ Both legacy (Android <5.0) and modern (Android 5.0+) versions created
- ✅ Ready for custom brand imagery insertion

### 7. Documentation
- ✅ Comprehensive `android/WHITELABEL_README.md` created
- ✅ Includes build instructions, customization guide, and troubleshooting
- ✅ Documents what's controlled by native vs Flutter layers

### 8. Launch Configurations
- ✅ VS Code/Cursor launch configurations already set up in `.vscode/launch.json`
- ✅ Includes debug and release configurations for both flavors

## 🚀 How to Use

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

### Using VS Code/Cursor

1. Open the Run and Debug panel (⌘+Shift+D / Ctrl+Shift+D)
2. Select from dropdown:
   - `Willys Debug`
   - `Willys Release`
   - `Coop Debug`
   - `Coop Release`
3. Click the play button or press F5

## 📝 What You Need to Replace

### Placeholder Assets to Update

1. **Launcher Icons** (Priority: High)
   - Replace placeholder PNGs in both flavor directories:
     - `android/app/src/willys/res/mipmap-*/ic_launcher.png`
     - `android/app/src/coop/res/mipmap-*/ic_launcher.png`
   - Required sizes: 48dp, 72dp, 96dp, 144dp, 192dp
   - Tool: Use [Android Asset Studio](https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html)

2. **Adaptive Icon Foregrounds** (Priority: High)
   - Update vector drawables with actual brand assets:
     - `android/app/src/willys/res/drawable/ic_launcher_foreground.xml`
     - `android/app/src/coop/res/drawable/ic_launcher_foreground.xml`
   - Current: Simple "W" and "C" letter placeholders
   - Recommended: Brand logos or symbols

3. **Splash Screen Images** (Priority: Medium)
   - Optionally add brand imagery to launch backgrounds:
     - `android/app/src/willys/res/drawable/launch_background.xml`
     - `android/app/src/coop/res/drawable/launch_background.xml`
   - Currently: Solid brand colors only
   - See documentation comments in files for how to add images

4. **Notification Icons** (Priority: Low)
   - Create small notification icons (24dp, white/transparent):
     - `android/app/src/willys/res/drawable-*/ic_notification.png`
     - `android/app/src/coop/res/drawable-*/ic_notification.png`
   - Not yet implemented; add when push notifications are needed

## 🔐 Production Setup (When Ready)

### 1. Firebase Configuration

When you're ready to add Firebase:

1. Create separate Firebase projects for Willys and Coop
2. Download `google-services.json` for each
3. Place them:
   - `android/app/src/willys/google-services.json`
   - `android/app/src/coop/google-services.json`
4. Add plugin to `android/app/build.gradle.kts`:
   ```kotlin
   plugins {
       id("com.google.gms.google-services")
   }
   ```

### 2. Signing Configurations

For Play Store releases:

1. Generate keystores:
   ```bash
   keytool -genkey -v -keystore willys_release.keystore -alias willys -keyalg RSA -keysize 2048 -validity 10000
   keytool -genkey -v -keystore coop_release.keystore -alias coop -keyalg RSA -keysize 2048 -validity 10000
   ```

2. Add signing configs to `android/app/build.gradle.kts` (see documentation)
3. Store credentials securely (never commit keystores!)

## ✨ Key Benefits

### Side-by-Side Installation
Both Willys and Coop apps can be installed on the same device simultaneously because they have unique application IDs.

### Independent App Store Listings
Each flavor can be published as a separate app on Google Play Store with its own:
- App name and description
- Screenshots and promotional materials
- Version history and update schedule
- User reviews and ratings

### Native-Level Customization
Everything the OS sees is properly branded:
- ✅ Launcher icon
- ✅ App name in launcher
- ✅ Splash screen
- ✅ App switcher
- ✅ Settings menu
- ✅ Permissions dialogs

### Clean Separation
- Flutter code in `lib/` handles UI theming and business logic
- Android code in `android/` handles OS-level presentation
- No conflicts or runtime checks needed for native resources

## 🎨 Brand Color Alignment

The Android native colors match your Flutter colors (`lib/constants/colors.dart`):

| Element | Willys | Coop |
|---------|---------|-------|
| Primary | #E30613 | #009639 |
| Background | #FFF8F8 | #F5FBF7 |
| Splash | #CC0511 | #007A2E |

## 🧪 Testing

### Verify Flavor Isolation

1. Build both flavors:
   ```bash
   flutter build apk --flavor willys
   flutter build apk --flavor coop
   ```

2. Install both on a device:
   ```bash
   adb install build/app/outputs/flutter-apk/app-willys-debug.apk
   adb install build/app/outputs/flutter-apk/app-coop-debug.apk
   ```

3. Verify:
   - [ ] Both apps appear in launcher with correct names
   - [ ] Icons show correct colors (red/green backgrounds)
   - [ ] Splash screens show correct colors
   - [ ] Apps run independently without conflicts

## 📚 Additional Documentation

For detailed information, see:
- **android/WHITELABEL_README.md** - Comprehensive guide with examples
- **.vscode/launch.json** - Pre-configured launch settings

## 🐛 Troubleshooting

**Issue: Build fails with "no flavor found"**
- Solution: Make sure you're in the project root, not `android/` directory

**Issue: Wrong app name shows**
- Solution: Clean build: `flutter clean && flutter pub get`

**Issue: Both apps have same icon**
- Solution: This is expected until you replace the placeholder icons with brand-specific ones

## 🎯 Next Steps

1. **Immediate**: Test both flavors with `flutter run --flavor <flavor>`
2. **High Priority**: Replace placeholder launcher icons with actual brand assets
3. **Medium Priority**: Add custom splash screen imagery if desired
4. **Low Priority**: Set up Firebase when backend services are ready
5. **Production**: Configure signing for Play Store releases

## 📞 Support

For questions or issues:
1. Check `android/WHITELABEL_README.md` for detailed guides
2. Review Android Product Flavors documentation
3. Test changes with `flutter clean` between builds

---

**Status**: ✅ Complete and Ready to Use
**Last Updated**: October 2025
**Tested**: Flavor configuration validated

