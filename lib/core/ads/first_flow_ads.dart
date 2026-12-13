import 'ad_config.dart';
import 'ad_placement.dart';
import 'native/native_ad_request.dart';

/// Toàn bộ native của luồng mở app đầu tiên (Splash -> Choose Language -> Native Full ->
/// Onboarding -> Start). Preload hết 1 lần ngay từ Splash; đổi chiến lược preload chỉ sửa file này.
///
/// Số lượng chỉ là số load trước: thiếu thì màn đó tự request thêm, thừa thì nằm lại trong pool.
class FirstFlowAds {
  FirstFlowAds._();

  static const _perPlacement = 1;

  /// Onboarding: mỗi page 1 native (đổi số page thì sửa cả đây).
  static const _onboardingNatives = 3;

  static bool _hasPreloaded = false;

  /// Gọi từ Splash sau khi có consent, chỉ cho user chưa qua luồng này.
  static void preloadAll() {
    if (_hasPreloaded) return;
    _hasPreloaded = true;

    _preload(AdPlacement.nativeSplash, _perPlacement);
    if (AdConfig.isLanguageLoadingEnabled) _preload(AdPlacement.nativeLanguageLoading, _perPlacement);
    _preload(AdPlacement.nativeLanguage1, _perPlacement);
    _preload(AdPlacement.nativeLanguage2, _perPlacement);
    _preload(AdPlacement.nativeLanguageApplying, _perPlacement);
    _preload(AdPlacement.nativeLanguageApplied, _perPlacement);
    _preload(AdPlacement.nativeFullLanguage, _perPlacement);
    _preload(AdPlacement.nativeOnboarding, _onboardingNatives);
    _preload(AdPlacement.nativeGetStarted, _perPlacement);
  }

  static void _preload(AdPlacement placement, int count) {
    // null khi placement tắt / không có id -> preloader tự bỏ qua
    NativeAdPreloader.preload(AdConfig.adUnitId(placement), AdConfig.nativeLayout(placement), count);
  }
}
