package com.example.admobbase.ads

import androidx.annotation.LayoutRes
import com.example.admobbase.R

/**
 * Tên layout (`type_layout` trong key AD_NATIVE_* trên Remote Config) -> R.layout.
 *
 * Map tường minh (không dùng getIdentifier) để bật resource shrinking không làm mất layout.
 * Tên phải trùng với enum NativeLayout bên Dart (lib/core/ads/native/native_layout.dart) và
 * với bản iOS (ios/Runner/NativeAd/NativeAdLayouts.swift). Thêm layout mới: thêm ở cả 3 nơi.
 */
object NativeLayouts {

    const val DEFAULT = "layout_native_ad_medium_horizontal"

    private val layouts: Map<String, Int> = mapOf(
        "layout_native_ad_medium_horizontal" to R.layout.layout_native_ad_medium_horizontal,
        "layout_native_ad_medium" to R.layout.layout_native_ad_medium,
        "layout_native_ad_full" to R.layout.layout_native_ad_full,
        "layout_native_full_screen_meta_high" to R.layout.layout_native_full_screen_meta_high,
        "layout_native_full_screen_meta_low" to R.layout.layout_native_full_screen_meta_low,
        "layout_native_medium_cta_right_bottom" to R.layout.layout_native_medium_cta_right_bottom,
        "layout_native_medium_cta_right_top" to R.layout.layout_native_medium_cta_right_top,
        "layout_native_medium_cta_top" to R.layout.layout_native_medium_cta_top,
        "layout_native_medium_left_cta_right" to R.layout.layout_native_medium_left_cta_right,
        "layout_native_medium_meta_high_cta_bottom" to R.layout.layout_native_medium_meta_high_cta_bottom,
        "layout_native_medium_meta_high_cta_top" to R.layout.layout_native_medium_meta_high_cta_top,
        "layout_native_medium_meta_high_left_cta_bottom" to R.layout.layout_native_medium_meta_high_left_cta_bottom,
        "layout_native_medium_meta_high_left_cta_right" to R.layout.layout_native_medium_meta_high_left_cta_right,
        "layout_native_medium_meta_low_cta_bottom" to R.layout.layout_native_medium_meta_low_cta_bottom,
        "layout_native_medium_meta_low_cta_top" to R.layout.layout_native_medium_meta_low_cta_top,
        "layout_native_medium_meta_low_left_cta_bottom" to R.layout.layout_native_medium_meta_low_left_cta_bottom,
        "layout_native_medium_meta_low_left_cta_right" to R.layout.layout_native_medium_meta_low_left_cta_right,
        "layout_native_small_cta_bottom" to R.layout.layout_native_small_cta_bottom,
        "layout_native_small_cta_right" to R.layout.layout_native_small_cta_right,
        "layout_native_small_cta_top" to R.layout.layout_native_small_cta_top,
        "layout_native_small_meta_high_cta_bottom" to R.layout.layout_native_small_meta_high_cta_bottom,
        "layout_native_small_meta_high_cta_top" to R.layout.layout_native_small_meta_high_cta_top,
        "layout_native_small_meta_low_cta_bottom" to R.layout.layout_native_small_meta_low_cta_bottom,
        "layout_native_small_meta_low_cta_top" to R.layout.layout_native_small_meta_low_cta_top,
    )

    /** Tên lạ / null -> layout mặc định (Dart đã tự fallback, đây chỉ là lưới an toàn). */
    @LayoutRes
    fun resFor(name: String?): Int = layouts[name?.trim()] ?: layouts.getValue(DEFAULT)
}
