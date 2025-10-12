# Android White-Label Implementation Checklist

Use this checklist to verify the white-labeling implementation or to implement similar features in other projects.

## ✅ Core Configuration

### Gradle Configuration
- [x] Added `flavorDimensions "brand"` in `build.gradle.kts`
- [x] Created `productFlavors` block with all variants
- [x] Set unique `applicationId` for each flavor
- [x] Configured `resValue` for app names
- [x] Set up `manifestPlaceholders` for dynamic values
- [ ] Added `signingConfig` per flavor (when ready for production)
- [ ] Added Google Services plugin (when Firebase is needed)

### Manifest Configuration
- [x] Updated app label to use `${appLabel}` placeholder
- [x] App icon pointing to `@mipmap/ic_launcher`
- [ ] Added notification icon meta-data (when push notifications needed)
- [ ] Configured FileProvider with flavor-specific authority (when file sharing needed)
- [ ] Added deep link intent filters per flavor (when deep links needed)

## ✅ Flavor Source Sets

### Directory Structure Created
- [x] `android/app/src/willys/res/`
- [x] `android/app/src/coop/res/`
- [x] Values directories (colors, strings)
- [x] Drawable directories
- [x] Mipmap directories (all densities)
- [x] Adaptive icon directories

### Willys Flavor Resources
- [x] `values/colors.xml` - Brand colors defined
- [x] `values/strings.xml` - App name set
- [x] `drawable/launch_background.xml` - Splash screen
- [x] `drawable-v21/launch_background.xml` - Modern splash
- [x] `drawable/ic_launcher_foreground.xml` - Adaptive icon foreground
- [x] `mipmap-anydpi-v26/ic_launcher.xml` - Adaptive icon config
- [x] `mipmap-*/ic_launcher.png` - Launcher icons (placeholder)
- [ ] Replace placeholder launcher icons with actual Willys branding
- [ ] Add custom splash screen imagery (optional)
- [ ] Add notification icons (when needed)
- [ ] Add `google-services.json` (when Firebase ready)

### Coop Flavor Resources
- [x] `values/colors.xml` - Brand colors defined
- [x] `values/strings.xml` - App name set
- [x] `drawable/launch_background.xml` - Splash screen
- [x] `drawable-v21/launch_background.xml` - Modern splash
- [x] `drawable/ic_launcher_foreground.xml` - Adaptive icon foreground
- [x] `mipmap-anydpi-v26/ic_launcher.xml` - Adaptive icon config
- [x] `mipmap-*/ic_launcher.png` - Launcher icons (placeholder)
- [ ] Replace placeholder launcher icons with actual Coop branding
- [ ] Add custom splash screen imagery (optional)
- [ ] Add notification icons (when needed)
- [ ] Add `google-services.json` (when Firebase ready)

## ✅ Build System Validation

### Gradle Tasks Available
- [x] Verified `assembleWillysDebug` exists
- [x] Verified `assembleWillysRelease` exists
- [x] Verified `assembleCoopDebug` exists
- [x] Verified `assembleCoopRelease` exists
- [x] Verified `bundleWillysRelease` exists
- [x] Verified `bundleCoopRelease` exists
- [x] Gradle configuration compiles without errors

### Test Builds
- [ ] Successfully built Willys debug APK
- [ ] Successfully built Willys release APK
- [ ] Successfully built Coop debug APK
- [ ] Successfully built Coop release APK
- [ ] Installed both flavors side-by-side on device
- [ ] Verified different app names in launcher
- [ ] Verified different icons display correctly
- [ ] Verified different splash screens show correct colors

## ✅ Flutter Integration

### Flavor Detection
- [x] Flutter layer has `Flavor` enum (willys, coop)
- [x] `FlavorConfig` singleton configured
- [x] Launch configurations pass `--dart-define=FLAVOR=<flavor>`
- [ ] Optional: Method channel to read `BuildConfig.FLAVOR` from native

### Launch Configurations
- [x] VS Code/Cursor `launch.json` configured
- [x] Willys Debug configuration
- [x] Willys Release configuration
- [x] Coop Debug configuration
- [x] Coop Release configuration
- [x] All configs include `--flavor` and `--dart-define` args

## ✅ Documentation

### Documentation Files Created
- [x] `android/WHITELABEL_README.md` - Comprehensive guide
- [x] `android/FLAVOR_COMMANDS.md` - Quick command reference
- [x] `ANDROID_WHITELABEL_SUMMARY.md` - Implementation summary
- [x] Updated main `README.md` with white-label features
- [x] This checklist (`IMPLEMENTATION_CHECKLIST.md`)

### Documentation Coverage
- [x] Build and run instructions
- [x] Customization guide
- [x] Firebase setup instructions
- [x] Signing configuration guide
- [x] Troubleshooting section
- [x] What's controlled by native vs Flutter layers
- [x] Directory structure explanation
- [x] Testing procedures

## 🔜 Production Readiness (To Do Later)

### Assets to Replace
- [ ] Professional Willys launcher icons (all densities)
- [ ] Professional Coop launcher icons (all densities)
- [ ] Willys adaptive icon foreground (branded)
- [ ] Coop adaptive icon foreground (branded)
- [ ] Optional: Willys splash screen brand imagery
- [ ] Optional: Coop splash screen brand imagery
- [ ] Optional: Notification icons per flavor

### Firebase / Services
- [ ] Create Firebase project for Willys
- [ ] Create Firebase project for Coop
- [ ] Download and add `willys/google-services.json`
- [ ] Download and add `coop/google-services.json`
- [ ] Add Google Services Gradle plugin
- [ ] Configure Crashlytics per flavor (if needed)
- [ ] Configure Analytics per flavor (if needed)
- [ ] Test FCM notifications per flavor

### Signing Configuration
- [ ] Generate Willys release keystore
- [ ] Generate Coop release keystore
- [ ] Securely store keystore passwords
- [ ] Configure signing in `build.gradle.kts`
- [ ] Set up environment variables for CI/CD
- [ ] Test signed release builds
- [ ] Store keystores in secure location (not in git!)

### Play Store Preparation
- [ ] Prepare Willys Play Store listing
- [ ] Prepare Coop Play Store listing
- [ ] Create app screenshots per flavor
- [ ] Write flavor-specific descriptions
- [ ] Set up Play Store internal testing tracks
- [ ] Configure app bundle signing
- [ ] Test Play Store submission process

### CI/CD Setup
- [ ] Create CI/CD pipeline for Willys builds
- [ ] Create CI/CD pipeline for Coop builds
- [ ] Configure environment variables in CI
- [ ] Set up automated testing per flavor
- [ ] Configure automatic deployment
- [ ] Add flavor-specific build status badges

### Advanced Features (Optional)
- [ ] Deep link configuration per flavor
- [ ] FileProvider configuration per flavor
- [ ] Flavor-specific notification channels
- [ ] Custom intent filters per flavor
- [ ] Flavor-specific permissions (if different)
- [ ] ProGuard/R8 rules per flavor (if different)

## 🧪 Testing Checklist

### Unit Tests
- [ ] Tests run with `FLAVOR=willys`
- [ ] Tests run with `FLAVOR=coop`
- [ ] Flavor configuration tests pass
- [ ] All existing tests still pass

### Integration Tests
- [ ] Integration tests run with Willys flavor
- [ ] Integration tests run with Coop flavor
- [ ] Flavor-specific behaviors tested
- [ ] Navigation tests pass for both flavors

### Manual Testing
- [ ] App launches with correct splash for Willys
- [ ] App launches with correct splash for Coop
- [ ] Correct app name shows in launcher (Willys Connect)
- [ ] Correct app name shows in launcher (Coop Connect)
- [ ] Correct icons display for Willys (red background)
- [ ] Correct icons display for Coop (green background)
- [ ] Both apps install simultaneously
- [ ] Both apps run independently
- [ ] Settings show correct app names
- [ ] App switcher shows correct names
- [ ] Uninstall works independently

### Regression Testing
- [ ] All existing features work in Willys flavor
- [ ] All existing features work in Coop flavor
- [ ] No cross-flavor contamination
- [ ] Flavor-specific themes apply correctly
- [ ] Asset loading works per flavor

## 📊 Verification Commands

### Check Gradle Configuration
```bash
cd android && ./gradlew tasks --all | grep -E "(willys|coop)"
```
Expected: Should list assemble and bundle tasks for both flavors

### Verify Package Names
```bash
# After installing both
adb shell pm list packages | grep mygrocery
```
Expected:
- `package:com.mygrocery.willys`
- `package:com.mygrocery.coop`

### Check Build Outputs
```bash
ls -lh build/app/outputs/flutter-apk/
```
Expected: APK files for all flavor/buildType combinations

### Verify Flavors in Code
```bash
cd android && ./gradlew -q app:dependencies --configuration willysDebugRuntimeClasspath | head -20
```
Expected: Should show willysDebug configuration

## 🚨 Common Issues & Solutions

### Issue: Gradle fails to sync
- [ ] Verified Android Gradle Plugin version
- [ ] Checked Kotlin version compatibility
- [ ] Ran `./gradlew clean`
- [ ] Invalidated Android Studio caches

### Issue: Resources not found
- [ ] Verified resource names match across flavors
- [ ] Checked for typos in resource references
- [ ] Ran `flutter clean`
- [ ] Rebuilt project

### Issue: Wrong flavor resources used
- [ ] Verified flavor is specified in run command
- [ ] Checked resource resolution order
- [ ] Verified no conflicts with main resources
- [ ] Cleaned build directory

### Issue: Both apps can't install together
- [ ] Verified unique `applicationId` per flavor
- [ ] Checked for hardcoded package references
- [ ] Verified manifest placeholders working

## 📈 Success Criteria

The implementation is considered complete when:

- [x] ✅ Gradle builds without errors
- [x] ✅ All flavor tasks are available
- [x] ✅ Product flavors correctly configured
- [x] ✅ Unique app IDs per flavor
- [x] ✅ Flavor-specific resources created
- [x] ✅ Documentation is comprehensive
- [ ] ⏳ Both apps install simultaneously on device
- [ ] ⏳ Apps show correct names in launcher
- [ ] ⏳ Apps show correct icons (after replacing placeholders)
- [ ] ⏳ Splash screens display correct colors
- [ ] ⏳ Apps run independently without conflicts

Legend:
- ✅ = Complete
- ⏳ = Ready to test (needs device/emulator)
- [ ] = Not started

## 🎓 Learning Resources

Helpful links for team members:
- [Android Product Flavors](https://developer.android.com/studio/build/build-variants)
- [Flutter Flavors](https://docs.flutter.dev/deployment/flavors)
- [Adaptive Icons](https://developer.android.com/guide/practices/ui_guidelines/icon_design_adaptive)
- [App Signing](https://developer.android.com/studio/publish/app-signing)

## 📝 Notes

### Design Decisions
- Chose descriptive flavor names (willys, coop) over generic names
- Used brand colors from actual Willys and Coop websites
- Created placeholder assets instead of no assets for immediate testability
- Structured documentation for both developers and designers

### Future Considerations
- Could add iOS flavor support using Xcode schemes
- Could automate icon generation with a script
- Could add flavor-specific build variants (staging, production)
- Could implement flavor-specific feature flags

---

**Last Updated**: October 2025  
**Status**: Core implementation complete, production assets needed  
**Next Review**: Before Play Store submission

