plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Firebase (Analytics / Crashlytics / Remote Config / FCM): chỉ bật khi có app/google-services.json.
// Chưa có file -> Dart side tự no-op, app vẫn chạy (xem lib/core/firebase/firebase_bootstrap.dart).
val hasGoogleServices = file("google-services.json").exists()
if (hasGoogleServices) {
    apply(plugin = "com.google.gms.google-services")
    apply(plugin = "com.google.firebase.crashlytics")
} else {
    logger.lifecycle("AdmobBase: android/app/google-services.json không tồn tại -> Firebase no-op.")
}

// AdMob App ID (dạng ca-app-pub-xxx~yyy) - SDK đọc từ AndroidManifest lúc init, KHÔNG lấy từ Remote Config được.
// iOS: ios/Flutter/Release.xcconfig (ADMOB_APP_ID).
val testAdmobAppId = "ca-app-pub-3940256099942544~3347511713"
val releaseAdmobAppId = "REPLACE_ME" // App ID Android thật từ AdMob console

android {
    namespace = "com.example.admobbase"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.admobbase"
        // Google Mobile Ads SDK 25.x yêu cầu minSdk 24
        minSdk = maxOf(24, flutter.minSdkVersion)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        debug {
            manifestPlaceholders["admobAppId"] = testAdmobAppId
        }
        getByName("profile") {
            manifestPlaceholders["admobAppId"] = testAdmobAppId
        }
        release {
            manifestPlaceholders["admobAppId"] = releaseAdmobAppId
            // TODO: thay bằng signing config thật trước khi release.
            signingConfig = signingConfigs.getByName("debug")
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
    // 24 layout native trong res/layout (port nguyên từ AdmobBase) dùng ConstraintLayout + sdp/ssp
    implementation("androidx.constraintlayout:constraintlayout:2.2.1")
    implementation("com.intuit.sdp:sdp-android:1.1.1")
    implementation("com.intuit.ssp:ssp-android:1.1.1")
}

// Chặn build release khi chưa điền AdMob App ID thật.
tasks.matching { it.name == "preReleaseBuild" }.configureEach {
    doFirst {
        if (releaseAdmobAppId.contains("REPLACE_ME")) {
            throw GradleException(
                "Build RELEASE đang thiếu AdMob App ID thật (còn REPLACE_ME). " +
                    "Điền releaseAdmobAppId trong android/app/build.gradle.kts."
            )
        }
    }
}
