import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/ads/ad_config.dart';
import '../../core/ads/native/ad_wait.dart';
import '../../core/lifecycle/resumed_timer.dart';

class NativeFullState {
  const NativeFullState({this.isCloseVisible = false, this.isClosed = false});

  final bool isCloseVisible;
  final bool isClosed;
}

/// Native full giữa Choose Language và Onboarding. Ad fail / không load kịp -> đi tiếp luôn; đã có
/// impression -> tự đi tiếp sau `native_full_auto_skip_ms` (mỗi lần chạm đếm lại để màn sau không
/// hiện đúng lúc user đang tap). Nút đóng hiện sau `native_full_close_delay_ms` (trần 5s).
class NativeFullCubit extends Cubit<NativeFullState> {
  NativeFullCubit() : super(const NativeFullState()) {
    _closeDelayTimer = Timer(AdConfig.nativeFullCloseDelay, () {
      if (!isClosed) emit(NativeFullState(isCloseVisible: true, isClosed: state.isClosed));
    });
    _waitSub = adWait.stream.listen(_onWait);
  }

  final adWait = AdWait(hasAd: true);
  late final StreamSubscription<AdWaitState> _waitSub;
  late final Timer _closeDelayTimer;
  ResumedTimer? _autoSkip;

  void _onWait(AdWaitState wait) {
    switch (wait) {
      case AdWaitState.waiting:
        break;
      case AdWaitState.noAd:
        dismiss();
      case AdWaitState.impression:
        final autoSkip = AdConfig.nativeFullAutoSkip;
        if (autoSkip > Duration.zero) _autoSkip = ResumedTimer(autoSkip, dismiss);
    }
  }

  void onTouch() => _autoSkip?.restart();

  /// Đóng màn (đúng 1 lần): nút X, back, auto skip, ad fail.
  void dismiss() {
    if (isClosed || state.isClosed) return;
    emit(NativeFullState(isCloseVisible: state.isCloseVisible, isClosed: true));
  }

  @override
  Future<void> close() {
    _closeDelayTimer.cancel();
    _autoSkip?.cancel();
    _waitSub.cancel();
    adWait.close();
    return super.close();
  }
}
