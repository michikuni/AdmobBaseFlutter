import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../app/router.dart';
import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/native_ad_slot.dart';
import '../../core/ads/native/placement_native_ad.dart';
import '../../core/locale/app_language.dart';
import '../../core/locale/locale_cubit.dart';
import '../../shared/l10n_ext.dart';
import '../../shared/widgets/primary_button.dart';
import 'choose_language_cubit.dart';
import 'widgets/language_row.dart';

/// Choose Language của luồng mở app đầu tiên: layout giữ nguyên qua 5 phase, mỗi phase 1 native
/// riêng trong cùng 1 chỗ ở đáy màn (NativeAdSlot).
class ChooseLanguagePage extends StatelessWidget {
  const ChooseLanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChooseLanguageCubit(onApplyLanguage: context.read<LocaleCubit>().select),
      child: BlocListener<ChooseLanguageCubit, ChooseLanguageState>(
        listenWhen: (prev, curr) => !prev.isFinished && curr.isFinished,
        listener: (context, _) => context.go(
          AdConfig.canShowPlacement(AdPlacement.nativeFullLanguage) ? Routes.nativeFullLanguage : Routes.onboarding,
        ),
        child: const _ChooseLanguageView(),
      ),
    );
  }
}

class _ChooseLanguageView extends StatefulWidget {
  const _ChooseLanguageView();

  @override
  State<_ChooseLanguageView> createState() => _ChooseLanguageViewState();
}

class _ChooseLanguageViewState extends State<_ChooseLanguageView> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final _languages = LocaleRepository.languagesForDisplay();
  final _suggestedCode = LocaleRepository.suggestedLanguageCode();

  /// Progress của phase Loading: chỉ chạy khi app ở foreground, quay lại thì chạy lại từ đầu.
  late final AnimationController _progress = AnimationController(vsync: this, duration: AdConfig.languageLoadingTime)
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) context.read<ChooseLanguageCubit>().onLoadingProgressDone();
    });

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (context.read<ChooseLanguageCubit>().state.phase == ChoosePhase.loading) _progress.forward(from: 0);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (context.read<ChooseLanguageCubit>().state.phase != ChoosePhase.loading) return;
    if (state == AppLifecycleState.resumed) {
      _progress.forward(from: 0);
    } else {
      _progress.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ChooseLanguageCubit>();
    final scheme = Theme.of(context).colorScheme;
    return BlocBuilder<ChooseLanguageCubit, ChooseLanguageState>(
      builder: (context, state) {
        final phase = state.phase;
        return Scaffold(
          body: SafeArea(
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: (_) => cubit.onTouch(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                    child: Text(
                      l10n.languageTitle,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (phase != ChoosePhase.applied)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                      child: Text(
                        phase == ChoosePhase.loading ? l10n.languageLoading : l10n.languageSubtitle,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ),
                  // Luôn giữ chỗ cho progress để list không nhảy lên khi hết Loading
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: SizedBox(
                      height: 4,
                      child: phase == ChoosePhase.loading
                          ? AnimatedBuilder(
                              animation: _progress,
                              builder: (_, _) => LinearProgressIndicator(value: _progress.value),
                            )
                          : null,
                    ),
                  ),
                  Expanded(
                    child: phase == ChoosePhase.applied
                        ? _AppliedContent(language: _languages.where((l) => l.code == state.selectedCode).firstOrNull)
                        : _LanguagePicker(
                            languages: _languages,
                            state: state,
                            tapHintCode: phase == ChoosePhase.pick && state.isTapHintVisible ? _suggestedCode : null,
                            onSelect: cubit.select,
                            onContinue: cubit.onContinue,
                          ),
                  ),
                  if (cubit.slotEnabled)
                    NativeAdSlot(
                      placement: phase.placement,
                      // Đổi phase -> bỏ ad cũ, lấy ad mới ngay trong đúng chỗ đó
                      child: KeyedSubtree(
                        key: ValueKey(phase),
                        child: phase.hasAd
                            ? PlacementNativeAd(
                                placement: phase.placement,
                                onAdFailedToLoad: cubit.adWait.onFailed,
                                onAdImpression: cubit.adWait.onImpression,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LanguagePicker extends StatefulWidget {
  const _LanguagePicker({
    required this.languages,
    required this.state,
    required this.tapHintCode,
    required this.onSelect,
    required this.onContinue,
  });

  final List<AppLanguage> languages;
  final ChooseLanguageState state;
  final String? tapHintCode;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;

  @override
  State<_LanguagePicker> createState() => _LanguagePickerState();
}

class _LanguagePickerState extends State<_LanguagePicker> {
  /// Chừa chỗ cuối list cho nút Continue nổi phía trên ad.
  static const _continueAreaHeight = 74.0;
  static const _tapHintSize = 100.0;

  final _stackKey = GlobalKey();
  final _radioKey = GlobalKey();
  Offset? _hintCenter;

  /// Bàn tay gợi ý vẽ ở lớp trên cùng (không bị dòng dưới che), tâm đặt đúng tâm radio.
  void _updateHintPosition() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final radio = _radioKey.currentContext?.findRenderObject() as RenderBox?;
      final stack = _stackKey.currentContext?.findRenderObject() as RenderBox?;
      Offset? center;
      if (radio != null && stack != null && radio.attached) {
        center = radio.localToGlobal(radio.size.center(Offset.zero), ancestor: stack);
      }
      if (center != _hintCenter) setState(() => _hintCenter = center);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final phase = state.phase;
    final showHint = widget.tapHintCode != null;
    if (showHint) _updateHintPosition();
    final isPickable = phase == ChoosePhase.pick || phase == ChoosePhase.picked;

    return Stack(
      key: _stackKey,
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (_) {
            if (showHint) _updateHintPosition();
            return false;
          },
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: _continueAreaHeight),
            itemCount: widget.languages.length,
            itemBuilder: (context, index) {
              final language = widget.languages[index];
              return LanguageRow(
                language: language,
                selected: language.code == state.selectedCode,
                enabled: isPickable,
                grayscaleFlag: phase == ChoosePhase.loading,
                radioKey: language.code == widget.tapHintCode ? _radioKey : null,
                onTap: () => widget.onSelect(language.code),
              );
            },
          ),
        ),
        if (showHint && _hintCenter != null)
          Positioned(
            left: _hintCenter!.dx - _tapHintSize / 2,
            top: _hintCenter!.dy - _tapHintSize / 2,
            child: IgnorePointer(
              child: Lottie.asset('assets/lottie/click_language.json', width: _tapHintSize, height: _tapHintSize),
            ),
          ),
        // Nút nổi trên list, không chiếm chỗ của list hay ad: hiện ra không làm ad xê dịch
        Align(
          alignment: Alignment.bottomCenter,
          child: AnimatedOpacity(
            opacity: phase == ChoosePhase.picked && state.canContinue ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: IgnorePointer(
              ignoring: !(phase == ChoosePhase.picked && state.canContinue),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: PrimaryButton(text: context.l10n.btnContinue, onPressed: widget.onContinue),
              ),
            ),
          ),
        ),
        if (phase == ChoosePhase.applying) const Positioned.fill(child: _ApplyingOverlay()),
      ],
    );
  }
}

class _ApplyingOverlay extends StatelessWidget {
  const _ApplyingOverlay();

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: Colors.black.withValues(alpha: 0.75),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('assets/lottie/loading_basic_light.json', width: 64, height: 64),
            const SizedBox(height: 10),
            Text(context.l10n.languageApplying, style: const TextStyle(color: Colors.white), textAlign: TextAlign.center),
          ],
        ),
      );
}

class _AppliedContent extends StatelessWidget {
  const _AppliedContent({required this.language});

  final AppLanguage? language;

  @override
  Widget build(BuildContext context) => Column(children: [
        if (language != null) ...[
          const SizedBox(height: 8),
          LanguageRow(language: language!, selected: true, enabled: false, onTap: () {}),
        ],
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/images/ic_language_applied.svg', width: 64, height: 64),
              const SizedBox(height: 10),
              Text(context.l10n.languageApplied, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ]);
}
