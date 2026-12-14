import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/locale/locale_cubit.dart';
import 'choose_language_cubit.dart';
import 'widgets/choose_language_header.dart';
import 'widgets/language_applied_content.dart';
import 'widgets/language_native_ad_slot.dart';
import 'widgets/language_picker.dart';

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

class _ChooseLanguageViewState extends State<_ChooseLanguageView>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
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
    final cubit = context.read<ChooseLanguageCubit>();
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
                  ChooseLanguageHeader(phase: phase, progress: _progress),
                  Expanded(
                    child: phase == ChoosePhase.applied
                        ? LanguageAppliedContent(
                            language: _languages.where((l) => l.code == state.selectedCode).firstOrNull,
                          )
                        : LanguagePicker(
                            languages: _languages,
                            state: state,
                            tapHintCode: phase == ChoosePhase.pick && state.isTapHintVisible ? _suggestedCode : null,
                            onSelect: cubit.select,
                            onContinue: cubit.onContinue,
                          ),
                  ),
                  if (cubit.slotEnabled)
                    LanguageNativeAdSlot(
                      phase: phase,
                      onAdFailedToLoad: cubit.adWait.onFailed,
                      onAdImpression: cubit.adWait.onImpression,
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
