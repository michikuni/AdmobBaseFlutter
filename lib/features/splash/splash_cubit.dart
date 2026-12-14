import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/consent_manager.dart';
import '../../core/ads/first_flow_ads.dart';
import '../../core/ads/fullscreen/app_open_ad_manager.dart';
import '../../core/ads/fullscreen/interstitial_ad_manager.dart';
import '../../core/firebase/remote_config_service.dart';
import '../../core/storage/prefs.dart';

enum SplashTarget { home, chooseLanguage }

class SplashState {
  const SplashState({this.showAd = false, this.target});

  /// Vẽ (= bắt đầu load) native Splash: chỉ sau khi consent cho phép và placement đang bật.
  final bool showAd;

  /// Khác null = điều hướng (đúng 1 lần).
  final SplashTarget? target;
}

/// Splash cho cả Android lẫn iOS:
/// 1. Chờ lần fetch Remote Config đầu tiên (tối đa [_remoteConfigTimeout]) để `ads_enabled` /
///    `onboarding_flow_enable` / AD_* đúng giá trị console ngay từ lần mở app đầu tiên.
/// 2. Consent UMP (+ ATT trên iOS) -> preload App Open + (user mới) native cả luồng + interstitial.
/// 3. Native Splash: load xong giữ 1s rồi đi; fail đi luôn; tối đa 10s (đếm sau khi consent xong).
/// 4. Đi tiếp: user cũ / `onboarding_flow_enable = false` -> Home, còn lại -> Choose Language.
class SplashCubit extends Cubit<SplashState> {
  SplashCubit({
    Future<void> Function()? waitForRemoteConfig,
    Future<bool> Function()? gatherConsent,
    VoidCallback? preloadAppOpen,
    VoidCallback? preloadFirstFlow,
    void Function(String? adUnitId)? preloadInterstitial,
  })  : _waitForRemoteConfig = waitForRemoteConfig ?? _defaultWaitForRemoteConfig,
        _gatherConsent = gatherConsent ?? ConsentManager.gatherConsent,
        _preloadAppOpen = preloadAppOpen ?? AppOpenAdManager.preload,
        _preloadFirstFlow = preloadFirstFlow ?? FirstFlowAds.preloadAll,
        _preloadInterstitial = preloadInterstitial ?? InterstitialAdManager.preload,
        super(const SplashState()) {
    _start();
  }

  static const _remoteConfigTimeout = Duration(seconds: 3);
  static const _navigateDelay = Duration(seconds: 1);
  static const _adLoadTimeout = Duration(seconds: 10);

  static Future<void> _defaultWaitForRemoteConfig() =>
      RemoteConfigService.firstFetch.timeout(_remoteConfigTimeout, onTimeout: () {});

  final Future<void> Function() _waitForRemoteConfig;
  final Future<bool> Function() _gatherConsent;
  final VoidCallback _preloadAppOpen;
  final VoidCallback _preloadFirstFlow;
  final void Function(String? adUnitId) _preloadInterstitial;

  Timer? _timer;

  /// User chưa qua luồng mở app + luồng đang bật -> đi luồng Choose Language ... Start.
  static bool get _runFirstFlow => !OnboardingPrefs.isCompleted && AdConfig.isOnboardingFlowEnabled;

  Future<void> _start() async {
    await _waitForRemoteConfig();
    final allowed = await _gatherConsent();
    if (isClosed) return;

    if (allowed) {
      // App Open cho lần foreground kế tiếp
      _preloadAppOpen();
      if (_runFirstFlow) {
        // Load sẵn native cả luồng (gồm native Splash) + interstitial Onboarding để show được liền
        _preloadFirstFlow();
        _preloadInterstitial(AdConfig.interstitialOnboarding);
      }
    }

    final splashAd = allowed && AdConfig.isPlacementEnabled(AdPlacement.nativeSplash);
    if (!splashAd) {
      _navigate();
      return;
    }
    emit(const SplashState(showAd: true));
    _timer = Timer(_adLoadTimeout, _navigate);
  }

  void onAdLoaded() {
    _timer?.cancel();
    _timer = Timer(_navigateDelay, _navigate);
  }

  void onAdFailed() {
    _timer?.cancel();
    _navigate();
  }

  void _navigate() {
    if (isClosed || state.target != null) return;
    _timer?.cancel();
    // onboarding_flow_enable = false cũng vào thẳng Home (không đánh dấu đã qua luồng)
    emit(SplashState(
      showAd: state.showAd,
      target: _runFirstFlow ? SplashTarget.chooseLanguage : SplashTarget.home,
    ));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
