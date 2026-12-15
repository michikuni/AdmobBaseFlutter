import 'package:flutter/foundation.dart';

/// Điều phối chung giữa các fullscreen ad (interstitial / app open / rewarded...).
///
/// - [isShowing]: đang có fullscreen ad -> ad khác KHÔNG được show đè.
/// - [hasElapsedSinceLastDismiss]: luật khoảng cách tối thiểu (interstitial interval, app open gap).
///
/// Mọi manager show fullscreen ad phải gọi [onShown] ngay trước khi show và [onDismissed] khi đóng / fail.
class FullScreenAdGate {
  FullScreenAdGate._();

  static bool _isShowing = false;
  static final Stopwatch _sinceDismiss = Stopwatch();

  @visibleForTesting
  static Duration? debugElapsedOverride;

  static bool get isShowing => _isShowing;

  static bool hasElapsedSinceLastDismiss(Duration interval) {
    if (!_sinceDismiss.isRunning) return true;
    final elapsed = debugElapsedOverride ?? _sinceDismiss.elapsed;
    return elapsed >= interval;
  }

  static void onShown() => _isShowing = true;

  static void onDismissed() {
    _isShowing = false;
    _sinceDismiss
      ..reset()
      ..start();
  }

  @visibleForTesting
  static void resetForTesting() {
    _isShowing = false;
    _sinceDismiss
      ..stop()
      ..reset();
    debugElapsedOverride = null;
  }
}
