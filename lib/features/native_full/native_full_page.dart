import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/placement_native_ad.dart';
import '../../shared/l10n_ext.dart';
import 'native_full_cubit.dart';

/// Policy native full-screen ở màn chuyển tiếp: nút đóng rõ ràng, không đè lên phần tử nào của ad
/// -> nằm ở hàng riêng phía trên ad, luôn bên trái vật lý (AdChoices cố định góc phải trên).
class NativeFullPage extends StatelessWidget {
  const NativeFullPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NativeFullCubit(),
      child: BlocConsumer<NativeFullCubit, NativeFullState>(
        listenWhen: (prev, curr) => !prev.isClosed && curr.isClosed,
        listener: (context, _) => context.go(Routes.onboarding),
        builder: (context, state) {
          final cubit = context.read<NativeFullCubit>();
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) => cubit.dismiss(),
            child: Scaffold(
              body: SafeArea(
                child: Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (_) => cubit.onTouch(),
                  child: Column(children: [
                    SizedBox(
                      height: 48,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: state.isCloseVisible
                            ? IconButton(
                                icon: const Icon(Icons.close),
                                tooltip: context.l10n.cdClose,
                                onPressed: cubit.dismiss,
                              )
                            : null,
                      ),
                    ),
                    Expanded(
                      child: PlacementNativeAd(
                        placement: AdPlacement.nativeFullLanguage,
                        onAdFailedToLoad: cubit.adWait.onFailed,
                        onAdImpression: cubit.adWait.onImpression,
                      ),
                    ),
                  ]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
