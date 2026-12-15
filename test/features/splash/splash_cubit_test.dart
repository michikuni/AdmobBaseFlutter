import 'dart:convert';

import 'package:admob_base/core/ads/ad_config.dart';
import 'package:admob_base/core/ads/ad_placement.dart';
import 'package:admob_base/core/ads/ads_master.dart';
import 'package:admob_base/core/firebase/remote_config_service.dart';
import 'package:admob_base/core/storage/prefs.dart';
import 'package:admob_base/features/splash/splash_cubit.dart';
import 'package:fake_async/fake_async.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockFirebaseRemoteConfig extends Mock implements FirebaseRemoteConfig {}

_MockFirebaseRemoteConfig _stubConfig(Map<String, String> values) {
  final mock = _MockFirebaseRemoteConfig();
  when(() => mock.getValue(any())).thenAnswer((invocation) {
    final key = invocation.positionalArguments.first as String;
    final raw = values[key];
    return raw == null
        ? RemoteConfigValue(const [], ValueSource.valueStatic)
        : RemoteConfigValue(raw.codeUnits, ValueSource.valueRemote);
  });
  return mock;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Prefs.init();
    RemoteConfigService.resetForTesting();
    AdConfig.debugUseTestIdsOverride = true;
    AdsMaster.instance.set(true);
  });

  tearDown(() {
    RemoteConfigService.resetForTesting();
    AdConfig.debugUseTestIdsOverride = null;
    AdsMaster.instance.set(true);
  });

  group('SplashCubit', () {
    test('new user with consent and splash ad preloads ads and navigates after onAdLoaded delay', () {
      fakeAsync((async) {
        var preloadAppOpenCalled = 0;
        var preloadFirstFlowCalled = 0;
        String? preloadedInterstitialId;

        final cubit = SplashCubit(
          waitForRemoteConfig: () async {},
          gatherConsent: () async => true,
          preloadAppOpen: () => preloadAppOpenCalled++,
          preloadFirstFlow: () => preloadFirstFlowCalled++,
          preloadInterstitial: (id) => preloadedInterstitialId = id,
        );

        async.flushMicrotasks();

        expect(preloadAppOpenCalled, 1);
        expect(preloadFirstFlowCalled, 1);
        expect(preloadedInterstitialId, isNotNull);
        expect(cubit.state.showAd, isTrue);
        expect(cubit.state.target, isNull);

        cubit.onAdLoaded();
        async.elapse(const Duration(milliseconds: 999));
        expect(cubit.state.target, isNull);

        async.elapse(const Duration(milliseconds: 1));
        expect(cubit.state.target, SplashTarget.chooseLanguage);

        cubit.close();
      });
    });

    test('navigates immediately on onAdFailed', () {
      fakeAsync((async) {
        final cubit = SplashCubit(
          waitForRemoteConfig: () async {},
          gatherConsent: () async => true,
          preloadAppOpen: () {},
          preloadFirstFlow: () {},
          preloadInterstitial: (_) {},
        );

        async.flushMicrotasks();
        expect(cubit.state.showAd, isTrue);

        cubit.onAdFailed();
        expect(cubit.state.target, SplashTarget.chooseLanguage);

        cubit.close();
      });
    });

    test('navigates automatically when splash ad load times out after 10 seconds', () {
      fakeAsync((async) {
        final cubit = SplashCubit(
          waitForRemoteConfig: () async {},
          gatherConsent: () async => true,
          preloadAppOpen: () {},
          preloadFirstFlow: () {},
          preloadInterstitial: (_) {},
        );

        async.flushMicrotasks();
        async.elapse(const Duration(seconds: 9));
        expect(cubit.state.target, isNull);

        async.elapse(const Duration(seconds: 1));
        expect(cubit.state.target, SplashTarget.chooseLanguage);

        cubit.close();
      });
    });

    test('returning user skips first-flow preload and navigates to home', () async {
      SharedPreferences.setMockInitialValues({'onboarding_completed': true});
      await Prefs.init();

      fakeAsync((async) {
        var preloadFirstFlowCalled = 0;
        var preloadInterstitialCalled = 0;

        final cubit = SplashCubit(
          waitForRemoteConfig: () async {},
          gatherConsent: () async => true,
          preloadAppOpen: () {},
          preloadFirstFlow: () => preloadFirstFlowCalled++,
          preloadInterstitial: (_) => preloadInterstitialCalled++,
        );

        async.flushMicrotasks();
        expect(preloadFirstFlowCalled, 0);
        expect(preloadInterstitialCalled, 0);

        cubit.onAdFailed();
        expect(cubit.state.target, SplashTarget.home);

        cubit.close();
      });
    });

    test('onboarding_flow_enable=false routes new user directly to home', () {
      RemoteConfigService.setConfigForTesting(_stubConfig({
        AdConfig.keyOnboardingFlowEnable: 'false',
        AdPlacement.nativeSplash.key: jsonEncode({'enable': false}),
      }));

      fakeAsync((async) {
        final cubit = SplashCubit(
          waitForRemoteConfig: () async {},
          gatherConsent: () async => true,
          preloadAppOpen: () {},
          preloadFirstFlow: () {},
          preloadInterstitial: (_) {},
        );

        async.flushMicrotasks();
        expect(cubit.state.showAd, isFalse);
        expect(cubit.state.target, SplashTarget.home);

        cubit.close();
      });
    });

    test('consent denied skips preloads and navigates immediately without splash ad', () {
      fakeAsync((async) {
        var preloadCalled = 0;
        final cubit = SplashCubit(
          waitForRemoteConfig: () async {},
          gatherConsent: () async => false,
          preloadAppOpen: () => preloadCalled++,
          preloadFirstFlow: () => preloadCalled++,
          preloadInterstitial: (_) => preloadCalled++,
        );

        async.flushMicrotasks();
        expect(preloadCalled, 0);
        expect(cubit.state.showAd, isFalse);
        expect(cubit.state.target, SplashTarget.chooseLanguage);

        cubit.close();
      });
    });
  });
}
