import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import 'firebase_bootstrap.dart';

/// Wrapper Remote Config - CHỈ lo fetch/activate và đọc giá trị thô.
///
/// Không chứa key / default của app: key + default + logic áp giá trị nằm ở AdConfig
/// (lib/core/ads/ad_config.dart) và AdPlacement.
///
/// 1 key dùng chung cho Android lẫn iOS. Muốn giá trị khác nhau theo nền tảng (VD tắt
/// onboarding_flow_enable cho iOS lúc Apple review, hoặc ad unit id của từng nền tảng trong AD_*)
/// thì tạo Condition theo App / Platform ngay trên Firebase console - code không đổi gì.
///
/// Firebase chưa cấu hình -> mọi getter trả `defaultValue` caller truyền vào.
class RemoteConfigService {
  RemoteConfigService._();

  static FirebaseRemoteConfig? _config;
  static final _listeners = <VoidCallback>[];
  static Completer<void> _firstFetch = Completer<void>();

  /// Đăng ký callback chạy mỗi khi có bộ giá trị mới: lúc [init] (giá trị đã activate từ phiên
  /// trước) và sau mỗi lần fetch thành công. Đăng ký TRƯỚC [init] để không lỡ đợt đầu.
  static void addOnActivatedListener(VoidCallback listener) => _listeners.add(listener);

  /// Xong lần fetch đầu tiên của phiên (thành công hay lỗi). Splash chờ cái này (có timeout) trước
  /// khi quyết định luồng, để ngay lần mở app ĐẦU TIÊN đã theo đúng giá trị trên console
  /// (VD onboarding_flow_enable = false cho iOS lúc review).
  static Future<void> get firstFetch => _firstFetch.future;

  static Future<void> init() async {
    if (!FirebaseBootstrap.isAvailable) {
      debugPrint('RemoteConfigService: Firebase chưa cấu hình - dùng defaults trong code');
      _completeFirstFetch();
      return;
    }
    try {
      final config = FirebaseRemoteConfig.instance;
      await config.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        // Debug fetch không giới hạn để test; release theo khuyến nghị 1 giờ
        minimumFetchInterval: kReleaseMode ? const Duration(hours: 1) : Duration.zero,
      ));
      await config.ensureInitialized();
      _config = config;
      // Giá trị đã activate từ phiên trước dùng được ngay
      _notify();
      unawaited(_fetch(config));
    } catch (e) {
      debugPrint('RemoteConfigService: init lỗi - $e');
      _completeFirstFetch();
    }
  }

  static Future<void> _fetch(FirebaseRemoteConfig config) async {
    try {
      final updated = await config.fetchAndActivate();
      debugPrint('RemoteConfigService: fetched, updated=$updated');
      _notify();
    } catch (e) {
      debugPrint('RemoteConfigService: fetch lỗi - $e');
    } finally {
      _completeFirstFetch();
    }
  }

  static void _completeFirstFetch() {
    if (!_firstFetch.isCompleted) _firstFetch.complete();
  }

  static void _notify() {
    for (final listener in _listeners) {
      listener();
    }
  }

  /// Giá trị trên console, hoặc null khi chưa cấu hình / key không khai báo (source static).
  static RemoteConfigValue? _value(String key) {
    final value = _config?.getValue(key);
    if (value == null || value.source == ValueSource.valueStatic) return null;
    return value;
  }

  static String getString(String key, String defaultValue) => _value(key)?.asString() ?? defaultValue;

  static bool getBool(String key, bool defaultValue) => _value(key)?.asBool() ?? defaultValue;

  static int getInt(String key, int defaultValue) => _value(key)?.asInt() ?? defaultValue;

  @visibleForTesting
  static void setConfigForTesting(
    FirebaseRemoteConfig? config, {
    bool notify = true,
    bool completeFirstFetch = true,
  }) {
    _config = config;
    if (notify) _notify();
    if (completeFirstFetch) _completeFirstFetch();
  }

  @visibleForTesting
  static void resetForTesting() {
    _config = null;
    _listeners.clear();
    _firstFetch = Completer<void>();
  }
}
