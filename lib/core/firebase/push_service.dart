import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import 'firebase_bootstrap.dart';

/// FCM push. iOS cần thêm: capability Push Notifications + APNs key upload lên Firebase console
/// (simulator không nhận được APNs token).
class PushService {
  PushService._();

  static bool get isAvailable => FirebaseBootstrap.isAvailable;

  /// Android 13+ / iOS: hiện popup xin quyền. true = được phép.
  static Future<bool> requestPermission() async {
    if (!isAvailable) return false;
    final settings = await FirebaseMessaging.instance.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  static Future<String?> fetchToken() async {
    if (!isAvailable) return null;
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        // FCM token trên iOS cần APNs token trước
        final apns = await FirebaseMessaging.instance.getAPNSToken();
        if (apns == null) return null;
      }
      final messaging = FirebaseMessaging.instance;
      final registered = messaging.onRegistered.first.timeout(const Duration(seconds: 15));
      await messaging.register();
      final token = await registered;
      debugPrint('PushService: FCM token = $token');
      return token;
    } catch (e) {
      debugPrint('PushService: lỗi lấy token - $e');
      return null;
    }
  }
}
