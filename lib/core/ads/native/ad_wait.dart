import 'package:flutter_bloc/flutter_bloc.dart';

import '../../lifecycle/resumed_timer.dart';

enum AdWaitState { waiting, impression, noAd }

/// Cho UI chờ impression của 1 native mà không bao giờ kẹt user: kết thúc khi có impression,
/// khi ad fail hoặc khi hết [timeout] (chỉ đếm lúc app ở foreground).
///
/// [hasAd] = false (placement tắt / chưa consent) -> xong ngay, không phải chờ gì.
class AdWait extends Cubit<AdWaitState> {
  AdWait({required bool hasAd}) : super(hasAd ? AdWaitState.waiting : AdWaitState.noAd) {
    if (hasAd) _timer = ResumedTimer(timeout, onFailed);
  }

  /// Chờ impression tối đa chừng này rồi vẫn đi tiếp (mạng chậm, no-fill mà SDK chưa báo fail...).
  static const timeout = Duration(seconds: 4);

  ResumedTimer? _timer;

  bool get isDone => state != AdWaitState.waiting;

  void onImpression() {
    if (state == AdWaitState.waiting && !isClosed) {
      _timer?.cancel();
      emit(AdWaitState.impression);
    }
  }

  void onFailed() {
    if (state == AdWaitState.waiting && !isClosed) {
      _timer?.cancel();
      emit(AdWaitState.noAd);
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
