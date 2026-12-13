import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/placement_native_ad.dart';
import '../../shared/l10n_ext.dart';
import '../../shared/widgets/app_logo.dart';
import 'splash_cubit.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashCubit(),
      child: BlocConsumer<SplashCubit, SplashState>(
        listenWhen: (prev, curr) => prev.target == null && curr.target != null,
        listener: (context, state) => context.go(
          state.target == SplashTarget.home ? Routes.home : Routes.chooseLanguage,
        ),
        builder: (context, state) {
          final cubit = context.read<SplashCubit>();
          return Scaffold(
            body: SafeArea(
              child: Column(children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppLogo(),
                        const SizedBox(height: 48),
                        Text(
                          context.l10n.splashLoading,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 12),
                        FractionallySizedBox(
                          widthFactor: 0.65,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: const LinearProgressIndicator(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Native ghim đáy, chỉ vẽ sau khi consent cho phép và placement đang bật
                if (state.showAd)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: PlacementNativeAd(
                      placement: AdPlacement.nativeSplash,
                      onAdLoaded: cubit.onAdLoaded,
                      onAdFailedToLoad: cubit.onAdFailed,
                    ),
                  ),
              ]),
            ),
          );
        },
      ),
    );
  }
}
