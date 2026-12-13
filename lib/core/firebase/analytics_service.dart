import 'package:firebase_analytics/firebase_analytics.dart';

import 'firebase_bootstrap.dart';

/// Wrapper Analytics (no-op khi Firebase chưa cấu hình).
class AnalyticsService {
  AnalyticsService._();

  static FirebaseAnalytics? get _analytics =>
      FirebaseBootstrap.isAvailable ? FirebaseAnalytics.instance : null;

  static Future<void> logEvent(String name, [Map<String, Object>? params]) async {
    await _analytics?.logEvent(name: name, parameters: params);
  }

  /// Log doanh thu impression-level (onPaidEvent) bằng event chuẩn `ad_impression` - nền tảng đo
  /// LTV/ROAS khi chạy UA. Nếu link AdMob <-> Firebase thì ad_impression được thu TỰ ĐỘNG: khi đó
  /// đổi tên event ở đây (VD "paid_ad_impression") để tránh đếm đôi.
  ///
  /// [format]: banner / native / interstitial / rewarded / app_open...
  /// [adSourceName]: mạng thực sự fill (có nghĩa khi bật mediation); null -> AdMob.
  static Future<void> logAdRevenue({
    required double valueMicros,
    required String currencyCode,
    required String format,
    required String adUnitId,
    String? adSourceName,
  }) async {
    final analytics = _analytics;
    if (analytics == null) return;
    await analytics.logAdImpression(
      adPlatform: 'admob',
      adSource: adSourceName ?? 'AdMob',
      adFormat: format,
      adUnitName: adUnitId,
      value: valueMicros / 1000000,
      currency: currencyCode,
    );
  }
}
