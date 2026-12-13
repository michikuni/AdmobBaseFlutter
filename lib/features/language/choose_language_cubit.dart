import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/ad_wait.dart';
import '../../core/lifecycle/resumed_timer.dart';

/// Các bước của Choose Language (gộp 5 màn của BaseXml, mỗi phase 1 key AD_NATIVE_LANGUAGE_*):
/// - [loading]  : list khóa + progress; hết giờ + xong ad -> [pick].
/// - [pick]     : chưa có Continue; tap 1 ngôn ngữ -> [picked].
/// - [picked]   : có impression (+1s) mới hiện Continue; đổi ngôn ngữ không đổi ad.
/// - [applying] : overlay loading; xong ad + 1.5s -> áp dụng ngôn ngữ -> [applied].
/// - [applied]  : báo đã áp dụng; xong ad + 1.5s -> màn sau (user chạm thì đếm lại).
enum ChoosePhase {
  loading(AdPlacement.nativeLanguageLoading),
  pick(AdPlacement.nativeLanguage1),
  picked(AdPlacement.nativeLanguage2),
  applying(AdPlacement.nativeLanguageApplying),
  applied(AdPlacement.nativeLanguageApplied);

  const ChoosePhase(this.placement);

  final AdPlacement placement;

  bool get hasAd => AdConfig.canShowPlacement(placement);
}

class ChooseLanguageState {
  const ChooseLanguageState({
    required this.phase,
    this.selectedCode,
    this.canContinue = false,
    this.isTapHintVisible = false,
    this.isFinished = false,
  });

  final ChoosePhase phase;
  final String? selectedCode;
  final bool canContinue;
  final bool isTapHintVisible;
  final bool isFinished;

  ChooseLanguageState copyWith({
    ChoosePhase? phase,
    String? selectedCode,
    bool? canContinue,
    bool? isTapHintVisible,
    bool? isFinished,
  }) =>
      ChooseLanguageState(
        phase: phase ?? this.phase,
        selectedCode: selectedCode ?? this.selectedCode,
        canContinue: canContinue ?? this.canContinue,
        isTapHintVisible: isTapHintVisible ?? this.isTapHintVisible,
        isFinished: isFinished ?? this.isFinished,
      );
}

/// Mọi bước chờ ad đều có lối ra (fail / hết giờ - [AdWait]) nên không bao giờ kẹt user; timer
/// chỉ chạy khi app ở foreground (user click ad rồi quay lại thì đếm lại).
class ChooseLanguageCubit extends Cubit<ChooseLanguageState> {
  ChooseLanguageCubit({required this.onApplyLanguage})
      : super(ChooseLanguageState(
          // Không có ad thì Loading chỉ là chờ suông -> bỏ qua
          phase: AdConfig.isLanguageLoadingEnabled && ChoosePhase.loading.hasAd
              ? ChoosePhase.loading
              : ChoosePhase.pick,
        )) {
    _enter(state.phase);
  }

  /// Áp dụng ngôn ngữ đã chọn (lưu + relocalize), gọi ngay trước [ChoosePhase.applied].
  final void Function(String code) onApplyLanguage;

  /// Giữ ad thêm chừng này sau impression: dưới 1s không được tính là viewable.
  static const _adViewable = Duration(seconds: 1);
  static const _autoNextDelay = Duration(milliseconds: 1500);
  static const _tapHintDelay = Duration(seconds: 1);

  /// Phase nào có ad thì giữ chỗ ad ở đáy cho cả màn, đổi phase list không nhảy.
  final bool slotEnabled = ChoosePhase.values.any((p) => p.hasAd);

  /// Lượt chờ impression của phase hiện tại (mỗi phase 1 lượt mới).
  AdWait get adWait => _adWait!;
  AdWait? _adWait;
  StreamSubscription<AdWaitState>? _waitSub;
  ResumedTimer? _phaseTimer;
  Timer? _hintTimer;
  bool _loadingProgressDone = false;
  bool _loadingAdDone = false;

  void _enter(ChoosePhase phase, {String? selectedCode}) {
    _phaseTimer?.cancel();
    _hintTimer?.cancel();
    _waitSub?.cancel();
    _adWait?.close();
    _adWait = AdWait(hasAd: phase.hasAd);
    emit(state.copyWith(phase: phase, selectedCode: selectedCode, canContinue: false));

    if (phase == ChoosePhase.pick) {
      _hintTimer = Timer(_tapHintDelay, () {
        if (!isClosed) emit(state.copyWith(isTapHintVisible: true));
      });
    }
    _waitSub = adWait.stream.listen((_) => _onAdWaitDone());
    if (adWait.isDone) _onAdWaitDone();
  }

  void _onAdWaitDone() {
    if (isClosed) return;
    final hold = adWait.state == AdWaitState.impression ? _adViewable : Duration.zero;
    _phaseTimer?.cancel();
    switch (state.phase) {
      case ChoosePhase.loading:
        _phaseTimer = ResumedTimer(hold, () {
          _loadingAdDone = true;
          _maybeFinishLoading();
        });
      case ChoosePhase.pick:
        break;
      case ChoosePhase.picked:
        _phaseTimer = ResumedTimer(hold, () {
          if (!isClosed) emit(state.copyWith(canContinue: true));
        });
      case ChoosePhase.applying:
        _phaseTimer = ResumedTimer(_autoNextDelay, () {
          final code = state.selectedCode;
          if (code != null) onApplyLanguage(code);
          _enter(ChoosePhase.applied);
        });
      case ChoosePhase.applied:
        _phaseTimer = ResumedTimer(_autoNextDelay, () {
          if (!isClosed) emit(state.copyWith(isFinished: true));
        });
    }
  }

  /// Progress bar của phase Loading chạy hết (page báo về).
  void onLoadingProgressDone() {
    _loadingProgressDone = true;
    _maybeFinishLoading();
  }

  void _maybeFinishLoading() {
    if (!isClosed && state.phase == ChoosePhase.loading && _loadingProgressDone && _loadingAdDone) {
      _enter(ChoosePhase.pick);
    }
  }

  void select(String code) {
    switch (state.phase) {
      case ChoosePhase.pick:
        _enter(ChoosePhase.picked, selectedCode: code);
      case ChoosePhase.picked:
        emit(state.copyWith(selectedCode: code)); // giữ nguyên ad
      default:
        break;
    }
  }

  void onContinue() {
    if (state.phase == ChoosePhase.picked && state.canContinue) _enter(ChoosePhase.applying);
  }

  /// [ChoosePhase.applied] tự sang màn sau (có thể là native full): user chạm thì đếm lại, để ad
  /// màn sau không hiện đúng lúc đang tap.
  void onTouch() {
    if (state.phase == ChoosePhase.applied) _phaseTimer?.restart();
  }

  @override
  Future<void> close() {
    _phaseTimer?.cancel();
    _hintTimer?.cancel();
    _waitSub?.cancel();
    _adWait?.close();
    return super.close();
  }
}
