import 'package:flutter/foundation.dart';

/// Bộ ID TEST chính thức của Google, theo nền tảng. Build debug/profile LUÔN dùng các ID này
/// (tự click ad thật khi dev là invalid traffic, có thể bị khóa tài khoản AdMob).
class AdTestIds {
  AdTestIds._();

  static bool get _ios => defaultTargetPlatform == TargetPlatform.iOS;

  static String get banner =>
      _ios ? 'ca-app-pub-3940256099942544/2435281174' : 'ca-app-pub-3940256099942544/9214589741';
  static String get native =>
      _ios ? 'ca-app-pub-3940256099942544/3986624511' : 'ca-app-pub-3940256099942544/2247696110';
  static String get nativeVideo =>
      _ios ? 'ca-app-pub-3940256099942544/2521693316' : 'ca-app-pub-3940256099942544/1044960115';
  static String get interstitial =>
      _ios ? 'ca-app-pub-3940256099942544/4411468910' : 'ca-app-pub-3940256099942544/1033173712';
  static String get appOpen =>
      _ios ? 'ca-app-pub-3940256099942544/5575463023' : 'ca-app-pub-3940256099942544/9257395921';
  static String get rewarded =>
      _ios ? 'ca-app-pub-3940256099942544/1712485313' : 'ca-app-pub-3940256099942544/5224354917';
  static String get rewardedInterstitial =>
      _ios ? 'ca-app-pub-3940256099942544/6978759866' : 'ca-app-pub-3940256099942544/5354046379';
}

/// Format ad của 1 placement -> ID test tương ứng.
enum AdFormat {
  native,
  interstitial,
  appOpen;

  String get testId => switch (this) {
        AdFormat.native => AdTestIds.native,
        AdFormat.interstitial => AdTestIds.interstitial,
        AdFormat.appOpen => AdTestIds.appOpen,
      };
}
