import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';

/// Khởi tạo Firebase an toàn: base build được và chạy được KHI CHƯA có Firebase.
///
/// Thứ tự thử: `lib/firebase_options.dart` (flutterfire configure) -> cấu hình native
/// (google-services.json / GoogleService-Info.plist) -> không có gì thì [isAvailable] = false và
/// mọi wrapper (Analytics, Remote Config, Crashlytics, FCM) tự no-op.
class FirebaseBootstrap {
  FirebaseBootstrap._();

  static bool _available = false;

  static bool get isAvailable => _available;

  static Future<void> init() async {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      _available = true;
    } catch (_) {
      try {
        await Firebase.initializeApp();
        _available = true;
      } catch (e) {
        debugPrint('FirebaseBootstrap: Firebase chưa cấu hình - Analytics/Crashlytics/Remote Config no-op ($e)');
      }
    }
    if (_available) _setUpCrashlytics();
  }

  static void _setUpCrashlytics() {
    final crashlytics = FirebaseCrashlytics.instance;
    // Không gửi crash từ build debug (dev tự xem log)
    crashlytics.setCrashlyticsCollectionEnabled(kReleaseMode);
    FlutterError.onError = crashlytics.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      crashlytics.recordError(error, stack, fatal: true);
      return true;
    };
  }
}
