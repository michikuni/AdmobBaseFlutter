import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/ads/ad_config.dart';
import '../../core/ads/fullscreen/interstitial_ad_manager.dart';
import '../../core/lifecycle/resumed_timer.dart';

class OnboardingState {
  const OnboardingState({
    this.page = 0,
    this.settledPage = 0,
    this.selectedGames = const {},
    this.isFinishing = false,
    this.isFinished = false,
  });

  final int page;

  /// Page đã lướt xong - native chỉ đổi theo page này (ad không nhảy giữa lúc đang kéo).
  final int settledPage;
  final Set<String> selectedGames;
  final bool isFinishing;
  final bool isFinished;

  OnboardingState copyWith({
    int? page,
    int? settledPage,
    Set<String>? selectedGames,
    bool? isFinishing,
    bool? isFinished,
  }) =>
      OnboardingState(
        page: page ?? this.page,
        settledPage: settledPage ?? this.settledPage,
        selectedGames: selectedGames ?? this.selectedGames,
        isFinishing: isFinishing ?? this.isFinishing,
        isFinished: isFinished ?? this.isFinished,
      );
}

typedef ShowInterstitialFn = void Function(
  String? adUnitId, {
  bool reloadAfter,
  required VoidCallback onDismiss,
});

/// Onboarding 3 page. Page cuối dùng Done (không phải Next/Continue): AdMob khuyến nghị
/// interstitial sau khi xong 1 chặng và TRƯỚC break page có nút đi tiếp (màn Start).
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({ShowInterstitialFn? showInterstitial})
      : _showInterstitial = showInterstitial ?? InterstitialAdManager.show,
        super(const OnboardingState());

  /// 2 page giới thiệu + 1 page chọn sở thích. Đổi số page thì sửa cả FirstFlowAds._onboardingNatives.
  static const pageCount = 3;
  static const lastPage = pageCount - 1;

  /// Bấm Done xong chờ chừng này mới show interstitial: có khoảng dừng cho user ngừng tap thay vì
  /// click nhầm vào ad (khuyến nghị AdMob).
  static const _interstitialDelay = Duration(milliseconds: 800);

  final ShowInterstitialFn _showInterstitial;
  Timer? _timer;

  void onPageChanged(int page) => emit(state.copyWith(page: page));

  void onPageSettled(int page) {
    if (page != state.settledPage) emit(state.copyWith(settledPage: page, page: page));
  }

  void toggleGame(String game) {
    final games = {...state.selectedGames};
    if (!games.remove(game)) games.add(game);
    emit(state.copyWith(selectedGames: games));
  }

  void finish() {
    if (state.isFinishing || state.selectedGames.isEmpty) return;
    emit(state.copyWith(isFinishing: true));
    _timer = Timer(_interstitialDelay, () {
      // Chỉ show khi app ở foreground; chưa load kịp / bị cap -> onDismiss gọi ngay, không kẹt
      runWhenResumed(() {
        _showInterstitial(
          AdConfig.interstitialOnboarding,
          reloadAfter: false,
          onDismiss: () {
            if (!isClosed) emit(state.copyWith(isFinished: true));
          },
        );
      });
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
