import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ad_config.dart';
import '../ads_master.dart';
import '../consent_manager.dart';
import '../full_screen_ad_gate.dart';
import 'ad_revenue.dart';

/// App Open ad: preload sẵn, show khi app quay lại foreground.
///
/// Dùng [AppStateEventNotifier] của plugin (Android: ProcessLifecycleOwner, iOS: UIApplication
/// background/foreground) - không bị kích hoạt bởi fullscreen ad / dialog hệ thống / popup ATT
/// như AppLifecycleState của Flutter.
///
/// KHÔNG show khi: [isEnabled] tắt, [isBlocked] (đang ở luồng mở app đầu tiên - router set),
/// chưa có consent, đang có fullscreen ad khác, hoặc ad khác vừa đóng chưa đủ [minGapAfterFullScreen].
/// Lần mở app đầu (cold start) không show: Splash đã lo ad, preload lần đầu do Splash gọi.
class AppOpenAdManager {
  AppOpenAdManager._();

  static const _adExpiry = Duration(hours: 4);

  static bool isEnabled = true;
  static Duration minGapAfterFullScreen = const Duration(seconds: 10);

  /// Màn hiện tại không muốn app open show đè (Splash + luồng mở app đầu tiên).
  static bool isBlocked = true;

  static AppOpenAd? _ad;
  static final Stopwatch _loadedAt = Stopwatch();
  static bool _isLoading = false;

  /// Chỉ show khi thực sự đã xuống background rồi quay lại (bỏ qua event "foreground" lúc khởi động).
  static bool _wentBackground = false;
  static StreamSubscription<AppState>? _subscription;

  /// Gọi 1 lần trong main().
  static void register() {
    AppStateEventNotifier.startListening();
    _subscription ??= AppStateEventNotifier.appStateStream.listen((state) {
      if (state == AppState.background) {
        _wentBackground = true;
      } else if (_wentBackground) {
        _showIfAvailable();
      }
    });
  }

  static AppOpenAd? get _available {
    final ad = _ad;
    if (ad == null) return null;
    if (_loadedAt.elapsed > _adExpiry) {
      ad.dispose();
      _ad = null;
      return null;
    }
    return ad;
  }

  static void preload([String? adUnitId]) {
    final id = adUnitId ?? AdConfig.appOpen;
    if (!AdsMaster.isEnabled || id == null) return;
    if (_available != null || _isLoading || !ConsentManager.canRequestAds) return;
    _isLoading = true;
    AppOpenAd.load(
      adUnitId: id,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          ad.onPaidEvent = logRevenue('app_open', id);
          _ad = ad;
          _loadedAt
            ..reset()
            ..start();
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          debugPrint('AppOpenAdManager: failed ${error.message}');
          _isLoading = false;
        },
      ),
    );
  }

  static void _showIfAvailable() {
    if (!AdsMaster.isEnabled || !isEnabled || isBlocked) return;
    if (FullScreenAdGate.isShowing) return;
    if (!FullScreenAdGate.hasElapsedSinceLastDismiss(minGapAfterFullScreen)) return;
    if (!ConsentManager.canRequestAds) return;

    final ad = _available;
    if (ad == null) {
      // Không chặn user chờ load; chuẩn bị cho lần sau
      preload();
      return;
    }
    _ad = null;

    void finish() {
      FullScreenAdGate.onDismissed();
      ad.dispose();
      preload();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (_) => finish(),
      onAdFailedToShowFullScreenContent: (_, error) {
        debugPrint('AppOpenAdManager: failed to show ${error.message}');
        finish();
      },
    );
    FullScreenAdGate.onShown();
    ad.show();
  }

  /// Load rồi show ngay, bỏ qua mọi điều kiện - chỉ cho nút test ở Home.
  static void loadAndShowForTest({required void Function(bool loading) onStatus}) {
    final id = AdConfig.testAppOpen;
    if (id == null) return;
    onStatus(true);
    AppOpenAd.load(
      adUnitId: id,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          ad.onPaidEvent = logRevenue('app_open', id);
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              FullScreenAdGate.onDismissed();
              ad.dispose();
            },
            onAdFailedToShowFullScreenContent: (ad, _) {
              FullScreenAdGate.onDismissed();
              ad.dispose();
            },
          );
          FullScreenAdGate.onShown();
          ad.show();
        },
        onAdFailedToLoad: (_) => onStatus(false),
      ),
    );
  }
}
