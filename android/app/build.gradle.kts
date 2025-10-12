plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.flutter_meetup_whitelabel"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // Base application ID - will be overridden by flavor-specific IDs
        applicationId = "com.mygrocery.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    flavorDimensions += "brand"
    
    productFlavors {
        create("willys") {
            dimension = "brand"
            applicationId = "com.mygrocery.willys"
            resValue("string", "app_name", "Willys Connect")
            manifestPlaceholders["appLabel"] = "Willys Connect"
            manifestPlaceholders["providerAuthoritySuffix"] = ".willys"
        }
        
        create("coop") {
            dimension = "brand"
            applicationId = "com.mygrocery.coop"
            resValue("string", "app_name", "Coop Connect")
            manifestPlaceholders["appLabel"] = "Coop Connect"
            manifestPlaceholders["providerAuthoritySuffix"] = ".coop"
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
