import 'dart:async';

import 'package:flutter/widgets.dart';

/// Timer chỉ đếm khi app đang ở foreground (resumed) - bản Dart của
/// `lifecycle.repeatOnLifecycle(RESUMED) { delay(x); ... }` bên AdmobBase:
/// - App rời foreground (user click ad, mở app khác, fullscreen ad Android che) -> hủy lượt đang đếm.
/// - Quay lại foreground -> đếm LẠI TỪ ĐẦU đủ [duration].
/// - [restart] (VD user chạm màn hình) -> đếm lại từ đầu.
///
/// Gọi [cancel] khi không cần nữa (dispose của màn / cubit).
class ResumedTimer with WidgetsBindingObserver {
  ResumedTimer(this.duration, this.onFire) {
    WidgetsBinding.instance.addObserver(this);
    _startIfResumed();
  }

  final Duration duration;
  final VoidCallback onFire;
  Timer? _timer;
  bool _done = false;

  static bool get isAppResumed {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null || state == AppLifecycleState.resumed;
  }

  void _startIfResumed() {
    _timer?.cancel();
    if (_done || !isAppResumed) return;
    _timer = Timer(duration, () {
      if (_done) return;
      _done = true;
      WidgetsBinding.instance.removeObserver(this);
      onFire();
    });
  }

  void restart() => _startIfResumed();

  void cancel() {
    _done = true;
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _startIfResumed();
    } else {
      _timer?.cancel();
    }
  }
}

/// Chạy [action] đúng 1 lần ngay khi app ở foreground (bản Dart của `lifecycle.withResumed {}`).
Future<void> runWhenResumed(VoidCallback action) async {
  if (ResumedTimer.isAppResumed) {
    action();
    return;
  }
  final completer = Completer<void>();
  late final AppLifecycleListener listener;
  listener = AppLifecycleListener(onResume: () {
    listener.dispose();
    if (!completer.isCompleted) completer.complete();
  });
  await completer.future;
  action();
}
