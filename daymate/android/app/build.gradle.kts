plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("org.jetbrains.kotlin.android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.daymate"
    compileSdk = 35 // Updated to support latest plugin requirements
    ndkVersion = "27.0.12077973" // Important: match plugin NDK

    defaultConfig {
        applicationId = "com.example.daymate"
        minSdk = 23
        targetSdk = 35
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        // Enable Java 8+ features and desugaring support
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "1.8"
    }

    buildTypes {
        release {
            // TODO: Replace with your own signing config for release build
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Kotlin and Android support
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.9.24")

    // Required for Java 8 desugaring features
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // Your other dependencies (automatically managed by Flutter)
}
