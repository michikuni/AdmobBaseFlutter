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

  static bool get isShowing => _isShowing;

  static bool hasElapsedSinceLastDismiss(Duration interval) =>
      !_sinceDismiss.isRunning || _sinceDismiss.elapsed >= interval;

  static void onShown() => _isShowing = true;

  static void onDismissed() {
    _isShowing = false;
    _sinceDismiss
      ..reset()
      ..start();
  }
}
