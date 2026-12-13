import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ad_config.dart';
import '../full_screen_ad_gate.dart';
import 'ad_revenue.dart';

/// Rewarded / Rewarded Interstitial - chỉ có loadAndShow cho khu test ở Home. App thật cần
/// rewarded thì thêm placement AD_REWARDED_* (AdPlacementSpec) và preload giống InterstitialAdManager.
class RewardedAdManager {
  RewardedAdManager._();

  static FullScreenContentCallback<T> _callback<T extends Ad>() => FullScreenContentCallback<T>(
        onAdDismissedFullScreenContent: (ad) {
          FullScreenAdGate.onDismissed();
          ad.dispose();
        },
        onAdFailedToShowFullScreenContent: (ad, _) {
          FullScreenAdGate.onDismissed();
          ad.dispose();
        },
      );

  static void loadAndShowRewarded({
    required void Function(bool loading) onStatus,
    required void Function(RewardItem reward) onReward,
  }) {
    final id = AdConfig.testRewarded;
    if (id == null) return;
    onStatus(true);
    RewardedAd.load(
      adUnitId: id,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          ad.onPaidEvent = logRevenue('rewarded', id);
          ad.fullScreenContentCallback = _callback<RewardedAd>();
          FullScreenAdGate.onShown();
          ad.show(onUserEarnedReward: (_, reward) => onReward(reward));
        },
        onAdFailedToLoad: (_) => onStatus(false),
      ),
    );
  }

  static void loadAndShowRewardedInterstitial({
    required void Function(bool loading) onStatus,
    required void Function(RewardItem reward) onReward,
  }) {
    final id = AdConfig.testRewardedInterstitial;
    if (id == null) return;
    onStatus(true);
    RewardedInterstitialAd.load(
      adUnitId: id,
      request: const AdRequest(),
      rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.onPaidEvent = logRevenue('rewarded_interstitial', id);
          ad.fullScreenContentCallback = _callback<RewardedInterstitialAd>();
          FullScreenAdGate.onShown();
          ad.show(onUserEarnedReward: (_, reward) => onReward(reward));
        },
        onAdFailedToLoad: (_) => onStatus(false),
      ),
    );
  }
}
