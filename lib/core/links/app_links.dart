import 'package:flutter/foundation.dart';

/// Link / liên hệ của app - THAY TOÀN BỘ placeholder khi làm app thật.
class AppLinks {
  AppLinks._();

  // TODO: thay bằng link thật trước khi release
  static const termsOfService = 'https://example.com/terms';
  static const privacyPolicy = 'https://example.com/privacy';
  static const supportEmail = 'support@example.com';

  /// Apple ID của app trên App Store (số trong link `apps.apple.com/app/id<số>`) - cho Share / Rate iOS.
  static const appStoreId = 'REPLACE_ME';

  static String storeUrl(String packageName) => defaultTargetPlatform == TargetPlatform.iOS
      ? 'https://apps.apple.com/app/id$appStoreId'
      : 'https://play.google.com/store/apps/details?id=$packageName';
}
