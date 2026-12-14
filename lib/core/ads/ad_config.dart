import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../config/app_env.dart';
import '../firebase/remote_config_service.dart';
import 'ad_placement.dart';
import 'ad_test_ids.dart';
import 'ads_master.dart';
import 'consent_manager.dart';
import 'fullscreen/app_open_ad_manager.dart';
import 'fullscreen/interstitial_ad_manager.dart';
import 'native/native_layout.dart';

/// Điểm truy cập duy nhất cho mọi cấu hình ads + luồng mở app. Tất cả đọc từ Remote Config qua
/// [RemoteConfigService]; file này + [AdPlacement] là nơi DUY NHẤT khai báo key + default.
///
/// MỌI KEY DÙNG CHUNG cho Android và iOS (cùng tên, cùng kiểu). Cần giá trị khác nhau theo nền
/// tảng -> Condition theo App/Platform trên Firebase console.
///
/// - [isPlacementEnabled]: công tắc tổng bật + `enable` + có ad unit id.
/// - [adUnitId]: id khác rỗng đầu tiên của `ad_unit`. Build debug/profile LUÔN dùng ID TEST của
///   đúng nền tảng (vẫn theo `enable` / `type_layout`).
/// - Key chưa khai báo / JSON hỏng -> default của placement.
///
/// AdMob App ID (`ca-app-pub-xxx~yyy`) KHÔNG lấy từ Remote Config được: Android ở
/// android/app/build.gradle.kts, iOS ở ios/Flutter/Release.xcconfig.
class AdConfig {
  AdConfig._();

  // ---- Keys (trùng tên param trên Firebase console) ----

  /// Công tắc tổng - false là tắt sạch ads ([AdsMaster]). Đè lên mọi key bên dưới.
  static const keyAdsEnabled = 'ads_enabled';

  /// Luồng mở app đầu tiên (Choose Language -> Native Full -> Onboarding -> Start) cho CẢ Android
  /// lẫn iOS. false = sau Splash vào thẳng Home.
  static const keyOnboardingFlowEnable = 'onboarding_flow_enable';

  static const _fieldEnable = 'enable';
  static const _fieldAdUnit = 'ad_unit';
  static const _fieldTypeLayout = 'type_layout';

  static const _keyAppOpenMinGapSec = 'app_open_min_gap_sec';
  static const _keyInterstitialMinIntervalSec = 'interstitial_min_interval_sec';
  static const _keyInterstitialMaxPerSession = 'interstitial_max_per_session';
  static const _keyLanguageLoadingEnabled = 'language_loading_enabled';
  static const _keyLanguageLoadingTimeMs = 'language_loading_time_ms';
  static const _keyNativeFullCloseDelayMs = 'native_full_close_delay_ms';
  static const _keyNativeFullAutoSkipMs = 'native_full_auto_skip_ms';

  /// Trần thời gian ẩn nút đóng của Native Full, kể cả khi Remote Config cấu hình sai.
  static const _nativeFullMaxCloseDelayMs = 5000;

  /// Default công tắc tổng khi Firebase chưa cấu hình / chưa fetch xong.
  /// Đổi thành `false` ở đây là tắt ads ngay cả khi không có Firebase.
  static const defaultAdsEnabled = true;

  @visibleForTesting
  static bool? debugUseTestIdsOverride;

  /// Môi trường `dev` hoặc build debug/profile khóa cứng ID test - không bao giờ load ad thật khi dev/QA.
  static bool get useTestIds => debugUseTestIdsOverride ?? AppEnvConfig.useTestAdIds;

  /// Gọi 1 lần trong main(), TRƯỚC [RemoteConfigService.init].
  static void init() => RemoteConfigService.addOnActivatedListener(_applyToAdManagers);

  // ---- Placement (key AD_*) ----

  static _PlacementConfig _config(AdPlacementSpec placement) =>
      _parse(placement, RemoteConfigService.getString(placement.key, '')) ??
      _PlacementConfig(placement.defaultEnable, _firstAdUnit(placement.defaultAdUnits), null);

  /// Id khác rỗng đầu tiên: ["", "ca-app-pub-..."] -> phần tử thứ 2.
  static String? _firstAdUnit(Iterable<String> units) {
    for (final unit in units) {
      final trimmed = unit.trim();
      if (trimmed.isNotEmpty) return trimmed;
    }
    return null;
  }

  static _PlacementConfig? _parse(AdPlacementSpec placement, String raw) {
    if (raw.trim().isEmpty) return null;
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      final units = (json[_fieldAdUnit] as List?)?.map((e) => '$e') ?? const <String>[];
      final layout = json[_fieldTypeLayout];
      return _PlacementConfig(
        json[_fieldEnable] is bool ? json[_fieldEnable] as bool : true,
        _firstAdUnit(units),
        layout is String && layout.trim().isNotEmpty ? layout : null,
      );
    } catch (e) {
      debugPrint('AdConfig: ${placement.key} JSON không hợp lệ - $raw ($e)');
      return null;
    }
  }

  /// Ad unit id của [placement]; `null` = không có ad để load (công tắc tổng tắt, `enable` false,
  /// hoặc `ad_unit` không có id nào ở release).
  static String? adUnitId(AdPlacementSpec placement) {
    if (!AdsMaster.isEnabled) return null;
    final config = _config(placement);
    if (!config.enable) return null;
    if (useTestIds) return placement.testId;
    return config.adUnit;
  }

  /// Layout native theo `type_layout`; thiếu / tên lạ -> layout mặc định của placement.
  static NativeLayout nativeLayout(AdPlacementSpec placement) =>
      NativeLayout.fromName(_config(placement).layoutName) ?? placement.defaultLayout;

  /// Placement có ad để hiện không (công tắc tổng + `enable` + có id).
  static bool isPlacementEnabled(AdPlacementSpec placement) => adUnitId(placement) != null;

  /// [isPlacementEnabled] + đã được phép request ad (UMP consent) - cho các màn sau Splash.
  static bool canShowPlacement(AdPlacementSpec placement) =>
      isPlacementEnabled(placement) && ConsentManager.canRequestAds;

  static String? get interstitialOnboarding => adUnitId(AdPlacement.interOnboarding);

  static String? get appOpen => adUnitId(AdPlacement.appOpen);

  // ---- Khu test ad (Home, debug): luôn ID test, không có key ----

  static String? _testOnly(String id) => AdsMaster.isEnabled ? id : null;
  static String? get testBanner => _testOnly(AdTestIds.banner);
  static String? get testNative => _testOnly(AdTestIds.native);
  static String? get testNativeVideo => _testOnly(AdTestIds.nativeVideo);
  static String? get testInterstitial => _testOnly(AdTestIds.interstitial);
  static String? get testAppOpen => _testOnly(AdTestIds.appOpen);
  static String? get testRewarded => _testOnly(AdTestIds.rewarded);
  static String? get testRewardedInterstitial => _testOnly(AdTestIds.rewardedInterstitial);

  // ---- Luồng mở app ----

  /// false = sau Splash vào thẳng Home (bỏ Choose Language / Native Full / Onboarding / Start),
  /// không đánh dấu đã qua luồng: bật lại thì user chưa qua vẫn thấy luồng ở lần mở sau.
  static bool get isOnboardingFlowEnabled => RemoteConfigService.getBool(keyOnboardingFlowEnable, true);

  static bool get isLanguageLoadingEnabled => RemoteConfigService.getBool(_keyLanguageLoadingEnabled, true);

  static Duration get languageLoadingTime =>
      Duration(milliseconds: RemoteConfigService.getInt(_keyLanguageLoadingTimeMs, 2000));

  static Duration get nativeFullCloseDelay => Duration(
      milliseconds:
          RemoteConfigService.getInt(_keyNativeFullCloseDelayMs, 0).clamp(0, _nativeFullMaxCloseDelayMs));

  /// Tự đi tiếp sau chừng này kể từ impression; <= 0 = chờ user đóng.
  static Duration get nativeFullAutoSkip =>
      Duration(milliseconds: RemoteConfigService.getInt(_keyNativeFullAutoSkipMs, 3000));

  static void _applyToAdManagers() {
    // Công tắc tổng trước tiên: manager nào cũng tự check AdsMaster khi load / show
    AdsMaster.instance.set(RemoteConfigService.getBool(keyAdsEnabled, defaultAdsEnabled));
    InterstitialAdManager.minShowInterval =
        Duration(seconds: RemoteConfigService.getInt(_keyInterstitialMinIntervalSec, 60));
    InterstitialAdManager.maxShowsPerSession = RemoteConfigService.getInt(_keyInterstitialMaxPerSession, 5);
    AppOpenAdManager.isEnabled = _config(AdPlacement.appOpen).enable;
    AppOpenAdManager.minGapAfterFullScreen =
        Duration(seconds: RemoteConfigService.getInt(_keyAppOpenMinGapSec, 10));
  }
}

class _PlacementConfig {
  const _PlacementConfig(this.enable, this.adUnit, this.layoutName);

  final bool enable;
  final String? adUnit;
  final String? layoutName;
}
