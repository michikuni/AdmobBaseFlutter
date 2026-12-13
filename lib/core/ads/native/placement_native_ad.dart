import 'package:flutter/widgets.dart';

import '../ad_config.dart';
import '../ad_placement.dart';
import 'native_ad_template.dart';

/// Native của 1 placement: ad unit + layout lấy từ key AD_NATIVE_* tương ứng.
/// Placement tắt / không có id -> không vẽ gì.
class PlacementNativeAd extends StatelessWidget {
  const PlacementNativeAd({
    super.key,
    required this.placement,
    this.onAdLoaded,
    this.onAdFailedToLoad,
    this.onAdImpression,
  });

  final AdPlacementSpec placement;
  final VoidCallback? onAdLoaded;
  final VoidCallback? onAdFailedToLoad;
  final VoidCallback? onAdImpression;

  @override
  Widget build(BuildContext context) => NativeAdTemplate(
        adUnitId: AdConfig.adUnitId(placement),
        layout: AdConfig.nativeLayout(placement),
        onAdLoaded: onAdLoaded,
        onAdFailedToLoad: onAdFailedToLoad,
        onAdImpression: onAdImpression,
      );
}
