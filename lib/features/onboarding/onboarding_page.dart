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

/// Sample data - thay bằng data thật của app.
const _sampleGames = ['Arena Of Valor', 'League Of Legends', 'PUBG', 'Free Fire', 'Clash Of Clans', 'Wild Rift'];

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
            child: Column(children: [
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
                      _InfoPage(icon: Icons.star, title: l10n.onboarding1Title, description: l10n.onboarding1Desc),
                      _InfoPage(icon: Icons.thumb_up, title: l10n.onboarding2Title, description: l10n.onboarding2Desc),
                      _GamesPage(selected: state.selectedGames, onToggle: cubit.toggleGame),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: SizedBox(
                  height: 50,
                  child: Row(children: [
                    Expanded(child: _PagerIndicator(current: state.page)),
                    if (state.isFinishing)
                      const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                    else if (state.page == OnboardingCubit.lastPage)
                      _OnboardingButton(
                        text: l10n.btnDone,
                        // Chỉ bấm được khi đã chọn ít nhất 1 item
                        onPressed: state.selectedGames.isEmpty ? null : cubit.finish,
                      )
                    else
                      _OnboardingButton(text: l10n.btnNext, onPressed: () => _goTo(state.page + 1)),
                  ]),
                ),
              ),
              if (_adEnabled)
                NativeAdSlot(
                  placement: AdPlacement.nativeOnboarding,
                  child: KeyedSubtree(
                    key: ValueKey(state.settledPage),
                    child: const PlacementNativeAd(placement: AdPlacement.nativeOnboarding),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _OnboardingButton extends StatelessWidget {
  const _OnboardingButton({required this.text, required this.onPressed});

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      );
}

class _PagerIndicator extends StatelessWidget {
  const _PagerIndicator({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(children: [
      for (var i = 0; i < OnboardingCubit.pageCount; i++)
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsetsDirectional.only(end: 6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: i == current ? scheme.primary : scheme.outlineVariant,
          ),
        ),
    ]);
  }
}

/// Page giới thiệu - thay icon + text theo từng app.
class _InfoPage extends StatelessWidget {
  const _InfoPage({required this.icon, required this.title, required this.description});

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(shape: BoxShape.circle, color: scheme.primaryContainer),
          child: Icon(icon, size: 56, color: scheme.primary),
        ),
        const SizedBox(height: 24),
        Text(title, textAlign: TextAlign.center, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(description,
            textAlign: TextAlign.center, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
      ]),
    );
  }
}

class _GamesPage extends StatelessWidget {
  const _GamesPage({required this.selected, required this.onToggle});

  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
        child: Text(context.l10n.onboardingTitle, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
        child: Text(context.l10n.onboardingSubtitle, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
      ),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            for (final game in _sampleGames)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                child: Material(
                  color: selected.contains(game)
                      ? scheme.primary.withValues(alpha: 0.08)
                      : scheme.surfaceContainerHighest.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: selected.contains(game) ? BorderSide(color: scheme.primary, width: 1.5) : BorderSide.none,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: CheckboxListTile(
                    value: selected.contains(game),
                    onChanged: (_) => onToggle(game),
                    title: Text(game,
                        style: TextStyle(fontWeight: selected.contains(game) ? FontWeight.w600 : FontWeight.normal)),
                  ),
                ),
              ),
          ],
        ),
      ),
    ]);
  }
}
