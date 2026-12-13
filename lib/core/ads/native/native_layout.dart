/// Các layout native chọn được qua `type_layout` của key AD_NATIVE_* trên Remote Config.
///
/// Tên trùng với layout Android (android/app/src/main/res/layout/*.xml, map ở NativeLayouts.kt)
/// và bản iOS (ios/Runner/NativeAd/NativeAdLayouts.swift). Thêm layout mới: thêm ở cả 3 nơi.
///
/// Layout full (`*full*`) cao theo cha, chỉ dùng cho placement có chiều cao cố định
/// (Native Full sau Choose Language).
enum NativeLayout {
  mediumHorizontal('layout_native_ad_medium_horizontal', NativeLayoutKind.horizontal),
  medium('layout_native_ad_medium', NativeLayoutKind.medium),
  full('layout_native_ad_full', NativeLayoutKind.full),
  fullScreenMetaHigh('layout_native_full_screen_meta_high', NativeLayoutKind.full),
  fullScreenMetaLow('layout_native_full_screen_meta_low', NativeLayoutKind.full),
  mediumCtaRightBottom('layout_native_medium_cta_right_bottom', NativeLayoutKind.mediumVariant),
  mediumCtaRightTop('layout_native_medium_cta_right_top', NativeLayoutKind.mediumVariant),
  mediumCtaTop('layout_native_medium_cta_top', NativeLayoutKind.mediumVariant),
  mediumLeftCtaRight('layout_native_medium_left_cta_right', NativeLayoutKind.mediumVariant),
  mediumMetaHighCtaBottom('layout_native_medium_meta_high_cta_bottom', NativeLayoutKind.mediumVariant),
  mediumMetaHighCtaTop('layout_native_medium_meta_high_cta_top', NativeLayoutKind.mediumVariant),
  mediumMetaHighLeftCtaBottom('layout_native_medium_meta_high_left_cta_bottom', NativeLayoutKind.mediumVariant),
  mediumMetaHighLeftCtaRight('layout_native_medium_meta_high_left_cta_right', NativeLayoutKind.mediumVariant),
  mediumMetaLowCtaBottom('layout_native_medium_meta_low_cta_bottom', NativeLayoutKind.mediumVariant),
  mediumMetaLowCtaTop('layout_native_medium_meta_low_cta_top', NativeLayoutKind.mediumVariant),
  mediumMetaLowLeftCtaBottom('layout_native_medium_meta_low_left_cta_bottom', NativeLayoutKind.mediumVariant),
  mediumMetaLowLeftCtaRight('layout_native_medium_meta_low_left_cta_right', NativeLayoutKind.mediumVariant),
  smallCtaBottom('layout_native_small_cta_bottom', NativeLayoutKind.small),
  smallCtaRight('layout_native_small_cta_right', NativeLayoutKind.small),
  smallCtaTop('layout_native_small_cta_top', NativeLayoutKind.small),
  smallMetaHighCtaBottom('layout_native_small_meta_high_cta_bottom', NativeLayoutKind.small),
  smallMetaHighCtaTop('layout_native_small_meta_high_cta_top', NativeLayoutKind.small),
  smallMetaLowCtaBottom('layout_native_small_meta_low_cta_bottom', NativeLayoutKind.small),
  smallMetaLowCtaTop('layout_native_small_meta_low_cta_top', NativeLayoutKind.small);

  const NativeLayout(this.layoutName, this.kind);

  final String layoutName;
  final NativeLayoutKind kind;

  bool get fillsParent => kind == NativeLayoutKind.full;

  /// Chiều cao ước lượng trước khi đo được chiều cao thật từ native (NativeAdSizer).
  double get estimatedHeight => switch (kind) {
        NativeLayoutKind.horizontal => 210,
        NativeLayoutKind.medium => 300,
        NativeLayoutKind.mediumVariant => 260,
        NativeLayoutKind.small => 120,
        NativeLayoutKind.full => 0,
      };

  static NativeLayout? fromName(String? name) {
    final trimmed = name?.trim();
    for (final layout in values) {
      if (layout.layoutName == trimmed) return layout;
    }
    return null;
  }
}

enum NativeLayoutKind { horizontal, medium, mediumVariant, small, full }
