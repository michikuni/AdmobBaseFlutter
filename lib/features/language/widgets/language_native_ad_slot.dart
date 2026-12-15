import 'package:flutter/material.dart';

import '../../../core/ads/native/native_ad_slot.dart';
import '../../../core/ads/native/placement_native_ad.dart';
import '../choose_language_cubit.dart';

/// Vùng hiển thị Native Ad ở đáy màn Choose Language, giữ nguyên vị trí qua các phase.
class LanguageNativeAdSlot extends StatelessWidget {
  const LanguageNativeAdSlot({
    super.key,
    required this.phase,
    required this.onAdFailedToLoad,
    required this.onAdImpression,
  });

  final ChoosePhase phase;
  final VoidCallback onAdFailedToLoad;
  final VoidCallback onAdImpression;

  @override
  Widget build(BuildContext context) {
    return NativeAdSlot(
      placement: phase.placement,
      // Đổi phase -> bỏ ad cũ, lấy ad mới ngay trong đúng chỗ đó
      child: KeyedSubtree(
        key: ValueKey(phase),
        child: phase.hasAd
            ? PlacementNativeAd(
                placement: phase.placement,
                onAdFailedToLoad: onAdFailedToLoad,
                onAdImpression: onAdImpression,
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
