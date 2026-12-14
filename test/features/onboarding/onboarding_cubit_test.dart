import 'package:admob_base/core/ads/ad_config.dart';
import 'package:admob_base/core/ads/ads_master.dart';
import 'package:admob_base/features/onboarding/onboarding_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    AdConfig.debugUseTestIdsOverride = true;
    AdsMaster.instance.set(true);
  });

  tearDown(() {
    AdConfig.debugUseTestIdsOverride = null;
    AdsMaster.instance.set(true);
  });

  group('OnboardingCubit', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'updates page, settledPage, and toggled games',
      build: OnboardingCubit.new,
      act: (cubit) {
        cubit.onPageChanged(1);
        cubit.onPageSettled(1);
        cubit.onPageSettled(1); // duplicate ignored
        cubit.toggleGame('PUBG');
        cubit.toggleGame('Free Fire');
        cubit.toggleGame('PUBG');
      },
      expect: () => [
        isA<OnboardingState>().having((s) => s.page, 'page', 1).having((s) => s.settledPage, 'settledPage', 0),
        isA<OnboardingState>().having((s) => s.page, 'page', 1).having((s) => s.settledPage, 'settledPage', 1),
        isA<OnboardingState>().having((s) => s.selectedGames, 'selectedGames', {'PUBG'}),
        isA<OnboardingState>().having((s) => s.selectedGames, 'selectedGames', {'PUBG', 'Free Fire'}),
        isA<OnboardingState>().having((s) => s.selectedGames, 'selectedGames', {'Free Fire'}),
      ],
    );

    test('finish is ignored when no games are selected', () {
      var showCalled = false;
      final cubit = OnboardingCubit(
        showInterstitial: (_, {bool reloadAfter = true, required VoidCallback onDismiss}) {
          showCalled = true;
          onDismiss();
        },
      );

      cubit.finish();
      expect(cubit.state.isFinishing, isFalse);
      expect(showCalled, isFalse);
      cubit.close();
    });

    test('finish waits 800ms, shows interstitial without reload, and finishes on dismiss', () {
      fakeAsync((async) {
        var showCalls = 0;
        bool? capturedReloadAfter;
        VoidCallback? capturedOnDismiss;

        final cubit = OnboardingCubit(
          showInterstitial: (adUnitId, {bool reloadAfter = true, required VoidCallback onDismiss}) {
            showCalls++;
            capturedReloadAfter = reloadAfter;
            capturedOnDismiss = onDismiss;
          },
        );

        cubit.toggleGame('PUBG');
        cubit.finish();
        cubit.finish(); // second call ignored while finishing

        expect(cubit.state.isFinishing, isTrue);
        expect(cubit.state.isFinished, isFalse);
        expect(showCalls, 0);

        async.elapse(const Duration(milliseconds: 799));
        expect(showCalls, 0);

        async.elapse(const Duration(milliseconds: 1));
        expect(showCalls, 1);
        expect(capturedReloadAfter, isFalse);
        expect(cubit.state.isFinished, isFalse);

        capturedOnDismiss!.call();
        expect(cubit.state.isFinished, isTrue);

        cubit.close();
      });
    });
  });
}
