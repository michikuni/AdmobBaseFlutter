import java.util.Base64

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

// Đọc --dart-define=APP_ENV=dev|prod từ Flutter CLI để chọn AdMob App ID tương ứng khi build release.
// Build release với APP_ENV=dev (QA) dùng testAdmobAppId; prod (mặc định của release) dùng releaseAdmobAppId.
val dartDefines: Map<String, String> = (project.findProperty("dart-defines") as? String)
    ?.split(",")
    ?.mapNotNull { encoded ->
        runCatching { String(Base64.getDecoder().decode(encoded), Charsets.UTF_8) }
            .getOrNull()
            ?.takeIf { it.contains("=") }
            ?.let { pair -> pair.substringBefore("=") to pair.substringAfter("=") }
    }
    ?.toMap()
    ?: emptyMap()
val appEnv = dartDefines["APP_ENV"]?.trim()?.lowercase().orEmpty()
val isDevEnv = appEnv == "dev"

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
            manifestPlaceholders["admobAppId"] = if (isDevEnv) testAdmobAppId else releaseAdmobAppId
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

// Chặn build release môi trường prod khi chưa điền AdMob App ID thật.
tasks.matching { it.name == "preReleaseBuild" }.configureEach {
    doFirst {
        if (!isDevEnv && releaseAdmobAppId.contains("REPLACE_ME")) {
            throw GradleException(
                "Build RELEASE (prod) đang thiếu AdMob App ID thật (còn REPLACE_ME). " +
                    "Điền releaseAdmobAppId trong android/app/build.gradle.kts, " +
                    "hoặc truyền --dart-define=APP_ENV=dev để build bản QA dùng ID test."
            )
        }
    }
}
