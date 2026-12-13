import 'package:flutter/foundation.dart';

import 'ad_test_ids.dart';
import 'native/native_layout.dart';

/// 1 vị trí ad = 1 key Remote Config, giá trị là JSON:
/// `{"enable":true,"type_layout":"layout_native_ad_medium_horizontal","ad_unit":["","ca-app-pub-.../..."]}`
/// - `enable`      : false = tắt placement.
/// - `ad_unit`     : dùng id KHÁC RỖNG đầu tiên trong list; không có id nào = không có ad (release).
/// - `type_layout` : chỉ cho native, tên layout ([NativeLayout]); thiếu / tên lạ -> [defaultLayout].
///
/// Ad unit Android và iOS khác nhau nhưng KEY giữ nguyên 1 tên cho cả 2: trên Firebase console tạo
/// Condition theo App/Platform để trả JSON riêng cho iOS. Default trong code tách theo nền tảng
/// ([defaultAdUnitsAndroid] / [defaultAdUnitsIos]).
///
/// App thêm placement riêng: tạo enum của app implement [AdPlacementSpec] (không sửa [AdPlacement]).
abstract interface class AdPlacementSpec {
  /// Tên key trên Firebase Remote Config.
  String get key;

  AdFormat get format;

  List<String> get defaultAdUnitsAndroid;

  List<String> get defaultAdUnitsIos;

  NativeLayout get defaultLayout;

  bool get defaultEnable;
}

extension AdPlacementSpecX on AdPlacementSpec {
  /// ID test của Google cho đúng format (debug/profile luôn dùng).
  String get testId => format.testId;

  List<String> get defaultAdUnits =>
      defaultTargetPlatform == TargetPlatform.iOS ? defaultAdUnitsIos : defaultAdUnitsAndroid;
}

/// Placement của luồng mở app + App Open.
enum AdPlacement implements AdPlacementSpec {
  /// Native ở đáy màn Splash.
  nativeSplash(
    'AD_NATIVE_SPLASH',
    AdFormat.native,
    android: ['ca-app-pub-8164347892343683/7670040098', 'ca-app-pub-8164347892343683/7670040098'],
  ),

  // Choose Language: cùng 1 chỗ ở đáy màn, mỗi phase 1 key

  /// Phase Loading: list khóa + progress (chỉ có khi `language_loading_enabled`).
  nativeLanguageLoading(
    'AD_NATIVE_LANGUAGE_LOADING',
    AdFormat.native,
    android: ['ca-app-pub-8164347892343683/6175453031', 'ca-app-pub-8164347892343683/7670040098'],
  ),

  /// Language 1: chưa chọn ngôn ngữ, chưa có nút Continue.
  nativeLanguage1('AD_NATIVE_LANGUAGE_1', AdFormat.native,
      android: ['', 'ca-app-pub-8164347892343683/4365733251']),

  /// Language 2: đã chọn ngôn ngữ, chờ impression rồi hiện Continue.
  nativeLanguage2('AD_NATIVE_LANGUAGE_2', AdFormat.native,
      android: ['', 'ca-app-pub-8164347892343683/1611898203']),

  /// Language Applying: overlay đang áp dụng ngôn ngữ sau khi bấm Continue.
  nativeLanguageApplying('AD_NATIVE_LANGUAGE_APPLYING', AdFormat.native,
      android: ['', 'ca-app-pub-8164347892343683/7850003490']),

  /// Language Applied: báo đã áp dụng, tự sang màn sau.
  nativeLanguageApplied('AD_NATIVE_LANGUAGE_APPLIED', AdFormat.native,
      android: ['', 'ca-app-pub-8164347892343683/6484950936']),

  /// Màn Native Full giữa Choose Language và Onboarding (tắt / không có id = bỏ hẳn màn này).
  nativeFullLanguage(
    'AD_NATIVE_FULL_LANGUAGE',
    AdFormat.native,
    android: ['', 'ca-app-pub-8164347892343683/5983881341'],
    layout: NativeLayout.full,
  ),

  /// Native ở đáy Onboarding, mỗi page 1 ad.
  nativeOnboarding('AD_NATIVE_ONBOARDING', AdFormat.native,
      android: ['', 'ca-app-pub-8164347892343683/8610044682']),

  /// Interstitial khi bấm Done ở page cuối Onboarding, trước màn Start.
  interOnboarding('AD_INTER_ONBOARDING', AdFormat.interstitial,
      android: ['', 'ca-app-pub-8164347892343683/1284595145']),

  /// Native ở đáy màn Start (nút Play).
  nativeGetStarted('AD_NATIVE_GET_STARTED', AdFormat.native,
      android: ['', 'ca-app-pub-8164347892343683/5983881341']),

  /// Sheet xác nhận thoát app ở Home (chỉ Android - iOS không có nút back / không được tự thoát app).
  nativeExit('AD_NATIVE_EXIT', AdFormat.native, android: ['', 'ca-app-pub-8164347892343683/5983881341']),

  /// App Open: khi app quay lại foreground (không show trong luồng mở app đầu tiên).
  appOpen('AD_APP_OPEN', AdFormat.appOpen, android: ['', 'ca-app-pub-8164347892343683/4479227984']);

  const AdPlacement(
    this.key,
    this.format, {
    required List<String> android,
    // TODO(ios): điền ad unit iOS thật (hoặc chỉ cấu hình trên Remote Config bằng Condition iOS)
    List<String> ios = const [],
    NativeLayout layout = NativeLayout.mediumHorizontal,
    bool enable = true,
  })  : defaultAdUnitsAndroid = android,
        defaultAdUnitsIos = ios,
        defaultLayout = layout,
        defaultEnable = enable;

  @override
  final String key;
  @override
  final AdFormat format;
  @override
  final List<String> defaultAdUnitsAndroid;
  @override
  final List<String> defaultAdUnitsIos;
  @override
  final NativeLayout defaultLayout;
  @override
  final bool defaultEnable;
}
