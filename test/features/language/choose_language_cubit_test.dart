import 'package:admob_base/core/ads/ad_config.dart';
import 'package:admob_base/core/ads/ads_master.dart';
import 'package:admob_base/core/ads/consent_manager.dart';
import 'package:admob_base/core/firebase/remote_config_service.dart';
import 'package:admob_base/features/language/choose_language_cubit.dart';
import 'package:fake_async/fake_async.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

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

  setUp(() {
    RemoteConfigService.resetForTesting();
    AdConfig.debugUseTestIdsOverride = true;
    AdsMaster.instance.set(true);
    ConsentManager.setCanRequestAdsForTesting(true);
  });

  tearDown(() {
    RemoteConfigService.resetForTesting();
    AdConfig.debugUseTestIdsOverride = null;
    AdsMaster.instance.set(true);
    ConsentManager.setCanRequestAdsForTesting(false);
  });

  group('ChooseLanguageCubit', () {
    test('skips loading phase when ads are disabled and walks pick -> picked -> applying -> applied -> finished', () {
      ConsentManager.setCanRequestAdsForTesting(false);

      fakeAsync((async) {
        String? appliedCode;
        final cubit = ChooseLanguageCubit(onApplyLanguage: (code) => appliedCode = code);

        expect(cubit.state.phase, ChoosePhase.pick);
        expect(cubit.slotEnabled, isFalse);
        expect(cubit.state.isTapHintVisible, isFalse);

        // Tap hint appears after 1s in pick phase
        async.elapse(const Duration(seconds: 1));
        expect(cubit.state.isTapHintVisible, isTrue);

        // Select language -> enters picked; with no ad, canContinue becomes true immediately on timer fire
        cubit.select('vi');
        expect(cubit.state.phase, ChoosePhase.picked);
        expect(cubit.state.selectedCode, 'vi');
        async.elapse(Duration.zero);
        expect(cubit.state.canContinue, isTrue);

        // Changing language in picked keeps phase and updates code
        cubit.select('en');
        expect(cubit.state.phase, ChoosePhase.picked);
        expect(cubit.state.selectedCode, 'en');

        // Continue -> applying -> applies language after 1500ms -> applied
        cubit.onContinue();
        expect(cubit.state.phase, ChoosePhase.applying);
        expect(appliedCode, isNull);

        async.elapse(const Duration(milliseconds: 1500));
        expect(appliedCode, 'en');
        expect(cubit.state.phase, ChoosePhase.applied);
        expect(cubit.state.isFinished, isFalse);

        // Touch restarts applied auto-next timer
        async.elapse(const Duration(milliseconds: 1000));
        cubit.onTouch();
        async.elapse(const Duration(milliseconds: 1000));
        expect(cubit.state.isFinished, isFalse);

        async.elapse(const Duration(milliseconds: 500));
        expect(cubit.state.isFinished, isTrue);

        cubit.close();
      });
    });

    test('starts in loading phase when enabled with ad and waits for both progress and viewable impression', () {
      fakeAsync((async) {
        final cubit = ChooseLanguageCubit(onApplyLanguage: (_) {});

        expect(cubit.state.phase, ChoosePhase.loading);
        expect(cubit.slotEnabled, isTrue);

        // Progress done alone does not advance until ad impression + 1s viewable hold
        cubit.onLoadingProgressDone();
        expect(cubit.state.phase, ChoosePhase.loading);

        cubit.adWait.onImpression();
        async.elapse(const Duration(milliseconds: 999));
        expect(cubit.state.phase, ChoosePhase.loading);

        async.elapse(const Duration(milliseconds: 1));
        expect(cubit.state.phase, ChoosePhase.pick);

        // Select language in pick -> enters picked, canContinue stays false until impression + 1s
        cubit.select('ja');
        expect(cubit.state.phase, ChoosePhase.picked);
        expect(cubit.state.canContinue, isFalse);

        // Pressing continue early is ignored
        cubit.onContinue();
        expect(cubit.state.phase, ChoosePhase.picked);

        cubit.adWait.onImpression();
        async.elapse(const Duration(seconds: 1));
        expect(cubit.state.canContinue, isTrue);

        cubit.close();
      });
    });

    test('skips loading phase when language_loading_enabled is false in Remote Config', () {
      RemoteConfigService.setConfigForTesting(_stubConfig({'language_loading_enabled': 'false'}));

      fakeAsync((async) {
        final cubit = ChooseLanguageCubit(onApplyLanguage: (_) {});
        expect(cubit.state.phase, ChoosePhase.pick);
        cubit.close();
      });
    });
  });
}
