import 'package:flutter/widgets.dart';

import '../ad_config.dart';
import '../ad_placement.dart';
import 'native_ad_sizer.dart';

/// Giữ CỐ ĐỊNH chỗ cho native ở đáy màn, kể cả lúc đang load hoặc ad fail (không collapse): những
/// màn đổi ad liên tục không được để ad tự chiếm thêm chỗ. Policy Play cấm ad "suddenly appear in
/// areas of the app where the user usually taps", AdMob yêu cầu "prepare fixed space for ads".
class NativeAdSlot extends StatelessWidget {
  const NativeAdSlot({super.key, required this.placement, required this.child});

  /// Placement quyết định chiều cao giữ chỗ (theo layout của nó).
  final AdPlacementSpec placement;
  final Widget child;

  static const _padding = 12.0;

  @override
  Widget build(BuildContext context) {
    final layout = AdConfig.nativeLayout(placement);
    return Padding(
      padding: const EdgeInsets.all(_padding),
      child: LayoutBuilder(builder: (context, constraints) {
        final width = constraints.maxWidth;
        return FutureBuilder<double>(
          future: NativeAdSizer.measure(layout, width),
          initialData: NativeAdSizer.cached(layout, width),
          builder: (context, snapshot) => ConstrainedBox(
            constraints: BoxConstraints(minHeight: snapshot.data ?? layout.estimatedHeight),
            child: Align(alignment: Alignment.bottomCenter, child: child),
          ),
        );
      }),
    );
  }
}
