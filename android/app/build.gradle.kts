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

    flavorDimensions.add("brand")

    productFlavors {
        create("willys") {
            dimension = "brand"
            applicationId = "com.example.whitelabel.willys"
            resValue("string", "app_name", "Willys")
            manifestPlaceholders["appLabel"] = "Willys"
            manifestPlaceholders["providerAuthoritySuffix"] = ".willys"
            manifestPlaceholders["deepLinkHost"] = "willys.example.com"
            buildConfigField("String", "BRAND", "\"willys\"")
        }
        create("coop") {
            dimension = "brand"
            applicationId = "com.example.whitelabel.coop"
            resValue("string", "app_name", "Coop")
            manifestPlaceholders["appLabel"] = "Coop"
            manifestPlaceholders["providerAuthoritySuffix"] = ".coop"
            manifestPlaceholders["deepLinkHost"] = "coop.example.com"
            buildConfigField("String", "BRAND", "\"coop\"")
        }
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.flutter_meetup_whitelabel"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        manifestPlaceholders["appLabel"] = "Flutter Meetup Whitelabel"
        manifestPlaceholders["providerAuthoritySuffix"] = ""
        manifestPlaceholders["deepLinkHost"] = "example.com"
    }

    buildTypes {
        debug {
            applicationIdSuffix = ".debug"
            versionNameSuffix = "-debug"
        }
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
        }
    }

    signingConfigs {
        create("release") {
            // TODO: Configure these in gradle.properties or environment variables
            // storeFile = file(System.getenv("ANDROID_KEYSTORE") ?: "path/to/keystore.jks")
            // storePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD") ?: "store_password"
            // keyAlias = System.getenv("ANDROID_KEY_ALIAS") ?: "key_alias"
            // keyPassword = System.getenv("ANDROID_KEY_PASSWORD") ?: "key_password"

            // For now, using debug config for development
            initWith(signingConfigs.getByName("debug"))
        }
    }
}

flutter {
    source = "../.."
}
