import 'dart:convert';

import 'package:admob_base/core/ads/ad_config.dart';
import 'package:admob_base/core/ads/ad_placement.dart';
import 'package:admob_base/core/ads/ad_test_ids.dart';
import 'package:admob_base/core/ads/ads_master.dart';
import 'package:admob_base/core/ads/consent_manager.dart';
import 'package:admob_base/core/ads/fullscreen/app_open_ad_manager.dart';
import 'package:admob_base/core/ads/fullscreen/interstitial_ad_manager.dart';
import 'package:admob_base/core/ads/native/native_layout.dart';
import 'package:admob_base/core/firebase/remote_config_service.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockFirebaseRemoteConfig extends Mock implements FirebaseRemoteConfig {}

RemoteConfigValue _remote(String raw) => RemoteConfigValue(raw.codeUnits, ValueSource.valueRemote);
RemoteConfigValue _staticEmpty() => RemoteConfigValue(const [], ValueSource.valueStatic);

_MockFirebaseRemoteConfig _stubConfig(Map<String, String> values) {
  final mock = _MockFirebaseRemoteConfig();
  when(() => mock.getValue(any())).thenAnswer((invocation) {
    final key = invocation.positionalArguments.first as String;
    final raw = values[key];
    return raw == null ? _staticEmpty() : _remote(raw);
  });
  return mock;
}

void main() {
  setUp(() {
    RemoteConfigService.resetForTesting();
    AdConfig.debugUseTestIdsOverride = null;
    AdsMaster.instance.set(true);
    ConsentManager.setCanRequestAdsForTesting(false);
  });

  tearDown(() {
    RemoteConfigService.resetForTesting();
    AdConfig.debugUseTestIdsOverride = null;
    AdsMaster.instance.set(true);
    ConsentManager.setCanRequestAdsForTesting(false);
  });

  group('AdConfig defaults when Remote Config is empty', () {
    test('returns expected flow defaults', () {
      expect(AdConfig.isOnboardingFlowEnabled, isTrue);
      expect(AdConfig.isLanguageLoadingEnabled, isTrue);
      expect(AdConfig.languageLoadingTime, const Duration(milliseconds: 2000));
      expect(AdConfig.nativeFullCloseDelay, Duration.zero);
      expect(AdConfig.nativeFullAutoSkip, const Duration(milliseconds: 3000));
    });

    test('returns placement default layout and test ID in debug mode', () {
      AdConfig.debugUseTestIdsOverride = true;
      expect(AdConfig.nativeLayout(AdPlacement.nativeSplash), NativeLayout.mediumHorizontal);
      expect(AdConfig.nativeLayout(AdPlacement.nativeFullLanguage), NativeLayout.full);
      expect(AdConfig.adUnitId(AdPlacement.nativeSplash), AdTestIds.native);
      expect(AdConfig.interstitialOnboarding, AdTestIds.interstitial);
      expect(AdConfig.appOpen, AdTestIds.appOpen);
    });
  });

  group('AdConfig placement JSON parsing', () {
    test('parses valid placement JSON and picks first non-empty ad_unit in release mode', () {
      AdConfig.debugUseTestIdsOverride = false;
      final config = _stubConfig({
        AdPlacement.nativeSplash.key: jsonEncode({
          'enable': true,
          'type_layout': NativeLayout.smallCtaBottom.layoutName,
          'ad_unit': ['', '   ', 'ca-app-pub-111/222', 'ca-app-pub-333/444'],
        }),
      });
      RemoteConfigService.setConfigForTesting(config);

      expect(AdConfig.adUnitId(AdPlacement.nativeSplash), 'ca-app-pub-111/222');
      expect(AdConfig.nativeLayout(AdPlacement.nativeSplash), NativeLayout.smallCtaBottom);
      expect(AdConfig.isPlacementEnabled(AdPlacement.nativeSplash), isTrue);
    });

    test('returns null when placement enable is false even in test mode', () {
      AdConfig.debugUseTestIdsOverride = true;
      final config = _stubConfig({
        AdPlacement.nativeOnboarding.key: jsonEncode({
          'enable': false,
          'ad_unit': ['ca-app-pub-111/222'],
        }),
      });
      RemoteConfigService.setConfigForTesting(config);

      expect(AdConfig.adUnitId(AdPlacement.nativeOnboarding), isNull);
      expect(AdConfig.isPlacementEnabled(AdPlacement.nativeOnboarding), isFalse);
    });

    test('returns null in release mode when all ad_unit entries are empty', () {
      AdConfig.debugUseTestIdsOverride = false;
      final config = _stubConfig({
        AdPlacement.nativeSplash.key: jsonEncode({
          'enable': true,
          'ad_unit': ['', '   '],
        }),
      });
      RemoteConfigService.setConfigForTesting(config);

      expect(AdConfig.adUnitId(AdPlacement.nativeSplash), isNull);
      expect(AdConfig.isPlacementEnabled(AdPlacement.nativeSplash), isFalse);
    });

    test('falls back to placement defaults on invalid JSON or unknown type_layout', () {
      AdConfig.debugUseTestIdsOverride = false;
      final config = _stubConfig({
        AdPlacement.nativeSplash.key: '{not valid json',
        AdPlacement.nativeOnboarding.key: jsonEncode({
          'enable': true,
          'type_layout': 'unknown_layout_name',
          'ad_unit': ['ca-app-pub-999/888'],
        }),
      });
      RemoteConfigService.setConfigForTesting(config);

      expect(AdConfig.adUnitId(AdPlacement.nativeSplash), AdPlacement.nativeSplash.defaultAdUnitsAndroid.first);
      expect(AdConfig.nativeLayout(AdPlacement.nativeSplash), AdPlacement.nativeSplash.defaultLayout);

      expect(AdConfig.adUnitId(AdPlacement.nativeOnboarding), 'ca-app-pub-999/888');
      expect(AdConfig.nativeLayout(AdPlacement.nativeOnboarding), AdPlacement.nativeOnboarding.defaultLayout);
    });
  });

  group('AdConfig AdsMaster, consent, clamping, and manager sync', () {
    test('returns null for all placements and test IDs when AdsMaster is disabled', () {
      AdsMaster.instance.set(false);
      expect(AdConfig.adUnitId(AdPlacement.nativeSplash), isNull);
      expect(AdConfig.testBanner, isNull);
      expect(AdConfig.testNative, isNull);
      expect(AdConfig.testInterstitial, isNull);
    });

    test('canShowPlacement requires both placement enabled and consent granted', () {
      AdConfig.debugUseTestIdsOverride = true;
      ConsentManager.setCanRequestAdsForTesting(false);
      expect(AdConfig.canShowPlacement(AdPlacement.nativeSplash), isFalse);

      ConsentManager.setCanRequestAdsForTesting(true);
      expect(AdConfig.canShowPlacement(AdPlacement.nativeSplash), isTrue);
    });

    test('clamps nativeFullCloseDelay between 0 and 5000ms', () {
      RemoteConfigService.setConfigForTesting(_stubConfig({'native_full_close_delay_ms': '-500'}));
      expect(AdConfig.nativeFullCloseDelay, Duration.zero);

      RemoteConfigService.setConfigForTesting(_stubConfig({'native_full_close_delay_ms': '99999'}));
      expect(AdConfig.nativeFullCloseDelay, const Duration(milliseconds: 5000));

      RemoteConfigService.setConfigForTesting(_stubConfig({'native_full_close_delay_ms': '2500'}));
      expect(AdConfig.nativeFullCloseDelay, const Duration(milliseconds: 2500));
    });

    test('init registers listener that syncs AdsMaster, Interstitial, and AppOpen managers', () {
      AdConfig.init();
      final config = _stubConfig({
        'ads_enabled': 'false',
        'interstitial_min_interval_sec': '120',
        'interstitial_max_per_session': '3',
        'app_open_min_gap_sec': '25',
        AdPlacement.appOpen.key: jsonEncode({'enable': false}),
      });

      RemoteConfigService.setConfigForTesting(config);

      expect(AdsMaster.isEnabled, isFalse);
      expect(InterstitialAdManager.minShowInterval, const Duration(seconds: 120));
      expect(InterstitialAdManager.maxShowsPerSession, 3);
      expect(AppOpenAdManager.isEnabled, isFalse);
      expect(AppOpenAdManager.minGapAfterFullScreen, const Duration(seconds: 25));
    });
  });
}
