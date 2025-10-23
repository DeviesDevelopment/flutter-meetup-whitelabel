#!/bin/bash

# Script to set up iOS targets and schemes for white-labeling
# This script provides instructions and helps configure Xcode project for multiple brands

echo "iOS White-label Setup Script"
echo "============================"
echo ""
echo "This script will help you set up iOS targets and schemes for white-labeling."
echo "For complete setup, you'll need to manually create targets in Xcode."
echo ""

# Function to create a new target configuration
setup_target() {
    local brand=$1
    local bundle_id=$2

    echo "Setting up $brand target..."
    echo "1. Open ios/Runner.xcodeproj in Xcode"
    echo "2. Select the project in the Project Navigator"
    echo "3. Click the '+' button under TARGETS to duplicate the Runner target"
    echo "4. Name the new target: 'Runner-$brand'"
    echo "5. In Build Settings for the new target:"
    echo "   - Set PRODUCT_BUNDLE_IDENTIFIER to: $bundle_id"
    echo "   - Set PRODUCT_NAME to: $brand"
    echo "   - Set ASSETCATALOG_COMPILER_APPICON_NAME to: AppIcon$brand"
    echo "   - Add User-Defined setting: BRAND = $brand"
    echo "6. In Info tab, set the target's Info.plist file to use InfoPlist-$brand.strings"
    echo ""
}

# Willys configuration
setup_target "willys" "com.example.whitelabel.willys"

echo ""

# Coop configuration
setup_target "coop" "com.example.whitelabel.coop"

echo "Additional Setup Steps:"
echo "======================="
echo ""
echo "After creating targets in Xcode:"
echo ""
echo "1. Create Schemes:"
echo "   - Go to Product > Scheme > Manage Schemes"
echo "   - Click '+' to create new schemes for each target"
echo "   - Name: 'Runner-willys' and 'Runner-coop'"
echo "   - Set appropriate build configurations"
echo ""
echo "2. Update Build Configurations:"
echo "   - For each target, ensure Debug/Release configurations are set"
echo "   - Set proper code signing for each target"
echo ""
echo "3. Test the setup:"
echo "   - Build each target separately"
echo "   - Verify bundle IDs are unique"
echo "   - Test Flutter integration with native bridge"
echo ""
echo "4. For CI/CD:"
echo "   - Create separate lanes/jobs for each target"
echo "   - Configure signing for each target"
echo "   - Use xcodebuild with specific scheme/target"
echo ""

echo "Manual Xcode Project Configuration Complete!"
echo "You can now build for each brand using:"
echo "  flutter build ios --flavor willys --dart-define=FLAVOR=willys"
echo "  flutter build ios --flavor coop --dart-define=FLAVOR=coop"
echo ""
echo "Or using xcodebuild:"
echo "  xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner-willys -configuration Release"
echo "  xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner-coop -configuration Release"
