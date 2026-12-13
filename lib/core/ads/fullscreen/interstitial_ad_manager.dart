import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ad_config.dart';
import '../ads_master.dart';
import '../full_screen_ad_gate.dart';
import 'ad_revenue.dart';

/// Load / show Interstitial - dùng chung cho mọi placement, cache tách theo ad unit.
///
/// Flow: [preload] sớm -> [show] (onDismiss). `onDismiss` LUÔN được gọi (chưa load kịp, show fail,
/// bị frequency cap) để điều hướng không bao giờ kẹt.
///
/// Frequency capping (Remote Config đè được), tính CHUNG cho mọi ad unit:
/// - [minShowInterval] kể từ lúc fullscreen ad gần nhất ĐÓNG ([FullScreenAdGate]).
/// - [maxShowsPerSession] (session = 1 lần chạy app).
/// - Có fullscreen ad khác đang mở -> không show đè.
class InterstitialAdManager {
  InterstitialAdManager._();

  /// Ad trong cache quá 1 giờ coi như hết hạn (khuyến nghị Google).
  static const _adExpiry = Duration(hours: 1);

  static Duration minShowInterval = const Duration(seconds: 60);
  static int maxShowsPerSession = 5;

  static final _cache = <String, _Entry>{};
  static final _loading = <String>{};
  static int _shownThisSession = 0;

  static bool isReady(String? adUnitId) => adUnitId != null && _available(adUnitId) != null;

  static InterstitialAd? _available(String adUnitId) {
    final entry = _cache[adUnitId];
    if (entry == null) return null;
    if (entry.loadedAt.elapsed > _adExpiry) {
      entry.ad.dispose();
      _cache.remove(adUnitId);
      return null;
    }
    return entry.ad;
  }

  static void preload(String? adUnitId) {
    if (!AdsMaster.isEnabled || adUnitId == null) return;
    if (_available(adUnitId) != null || _loading.contains(adUnitId)) return;
    _loading.add(adUnitId);
    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('InterstitialAdManager: loaded ($adUnitId)');
          ad.onPaidEvent = logRevenue('interstitial', adUnitId);
          _cache[adUnitId] = _Entry(ad, Stopwatch()..start());
          _loading.remove(adUnitId);
        },
        onAdFailedToLoad: (error) {
          debugPrint('InterstitialAdManager: failed ($adUnitId) ${error.message}');
          _loading.remove(adUnitId);
        },
      ),
    );
  }

  static bool get _isCapped =>
      FullScreenAdGate.isShowing ||
      _shownThisSession >= maxShowsPerSession ||
      !FullScreenAdGate.hasElapsedSinceLastDismiss(minShowInterval);

  /// [reloadAfter] load sẵn ad mới sau khi show / khi chưa có ad. Tắt cho placement chỉ xuất
  /// hiện 1 lần (VD Onboarding) để không request thừa.
  static void show(String? adUnitId, {bool reloadAfter = true, required VoidCallback onDismiss}) {
    if (!AdsMaster.isEnabled || adUnitId == null) {
      onDismiss();
      return;
    }
    if (_isCapped) {
      debugPrint('InterstitialAdManager: capped ($_shownThisSession/$maxShowsPerSession)');
      onDismiss();
      return;
    }
    final ad = _available(adUnitId);
    if (ad == null) {
      if (reloadAfter) preload(adUnitId);
      onDismiss();
      return;
    }
    _cache.remove(adUnitId);

    void finish() {
      FullScreenAdGate.onDismissed();
      ad.dispose();
      if (reloadAfter) preload(adUnitId);
      onDismiss();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) => _shownThisSession++,
      onAdDismissedFullScreenContent: (_) => finish(),
      onAdFailedToShowFullScreenContent: (_, error) {
        debugPrint('InterstitialAdManager: failed to show ${error.message}');
        finish();
      },
    );
    FullScreenAdGate.onShown();
    ad.show();
  }

  /// Load rồi show ngay, BỎ QUA capping - chỉ cho nút test ở Home.
  static void loadAndShowForTest({required void Function(bool loading) onStatus}) {
    final adUnitId = AdConfig.testInterstitial;
    if (adUnitId == null) return;
    onStatus(true);
    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.onPaidEvent = logRevenue('interstitial', adUnitId);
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

class _Entry {
  _Entry(this.ad, this.loadedAt);

  final InterstitialAd ad;
  final Stopwatch loadedAt;
}
