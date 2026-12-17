plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.genofax.ios.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // flutter_local_notifications needs java.time on API levels below 26.
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.genofax.ios.app"
        // Was 23 (Android 6.0). After the dependency upgrade six transitive plugins
        // declare minSdk 24 - shared_preferences_android, path_provider_android,
        // local_auth_android, url_launcher_android, webview_flutter_android and
        // flutter_plugin_android_lifecycle - so the manifest merger raises the floor to
        // 24 whatever is written here. flutter.minSdkVersion is also 24, so this now
        // matches the real floor. Android 6.0 devices can no longer install the app.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // No release keystore exists in this repository. Until one is supplied the
            // release variant is signed with the debug key, which Google Play rejects.
            // See docs/audit for the required key.properties / signingConfigs setup.
            signingConfig = signingConfigs.getByName("debug")

            // AGP 9 turns these on by default, where AGP 7 left them off. R8 then strips
            // Firebase's reflectively-loaded ComponentRegistrar classes, so Firebase never
            // initialises and every Firebase call throws [core/no-app] — a release-only
            // failure that blanks the screen after login. Set explicitly rather than
            // inheriting a default that changed underneath us. Re-enabling R8 needs a
            // validated keep-rule set and a full regression pass; see docs/audit §15.2.
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
}
