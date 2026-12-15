import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/native_ad_slot.dart';
import '../../core/ads/native/placement_native_ad.dart';
import '../../shared/l10n_ext.dart';
import 'onboarding_cubit.dart';
import 'widgets/onboarding_bottom_bar.dart';
import 'widgets/onboarding_games_slide.dart';
import 'widgets/onboarding_info_slide.dart';

/// Indicator + nút và native giữ nguyên vị trí trên cả 3 page, swipe chỉ đổi phần nội dung phía
/// trên; lướt xong page mới đổi ad.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => OnboardingCubit(),
        child: BlocListener<OnboardingCubit, OnboardingState>(
          listenWhen: (prev, curr) => !prev.isFinished && curr.isFinished,
          listener: (context, _) => context.go(Routes.start),
          child: const _OnboardingView(),
        ),
      );
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final _controller = PageController();
  final _adEnabled = AdConfig.canShowPlacement(AdPlacement.nativeOnboarding);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) =>
      _controller.animateToPage(page, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<OnboardingCubit>();
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) => PopScope(
        // Android back: về page trước; ở page đầu thì thoát app như bình thường
        canPop: state.page == 0 || state.isFinishing,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _goTo(state.page - 1);
        },
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: NotificationListener<ScrollEndNotification>(
                    onNotification: (_) {
                      final page = _controller.page?.round();
                      if (page != null) cubit.onPageSettled(page);
                      return false;
                    },
                    child: PageView(
                      controller: _controller,
                      physics: state.isFinishing ? const NeverScrollableScrollPhysics() : null,
                      onPageChanged: cubit.onPageChanged,
                      children: [
                        OnboardingInfoSlide(
                          icon: Icons.star,
                          title: l10n.onboarding1Title,
                          description: l10n.onboarding1Desc,
                        ),
                        OnboardingInfoSlide(
                          icon: Icons.thumb_up,
                          title: l10n.onboarding2Title,
                          description: l10n.onboarding2Desc,
                        ),
                        OnboardingGamesSlide(selected: state.selectedGames, onToggle: cubit.toggleGame),
                      ],
                    ),
                  ),
                ),
                OnboardingBottomBar(
                  page: state.page,
                  isFinishing: state.isFinishing,
                  canFinish: state.selectedGames.isNotEmpty,
                  onNext: () => _goTo(state.page + 1),
                  onFinish: cubit.finish,
                ),
                if (_adEnabled)
                  NativeAdSlot(
                    placement: AdPlacement.nativeOnboarding,
                    child: KeyedSubtree(
                      key: ValueKey(state.settledPage),
                      child: const PlacementNativeAd(placement: AdPlacement.nativeOnboarding),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
