import 'package:admob_base/core/firebase/remote_config_service.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockFirebaseRemoteConfig extends Mock implements FirebaseRemoteConfig {}

RemoteConfigValue _rcValue(String raw, ValueSource source) => RemoteConfigValue(raw.codeUnits, source);

void main() {
  setUp(RemoteConfigService.resetForTesting);
  tearDown(RemoteConfigService.resetForTesting);

  group('RemoteConfigService', () {
    test('returns defaults when unconfigured', () {
      expect(RemoteConfigService.getString('missing_str', 'fallback'), 'fallback');
      expect(RemoteConfigService.getBool('missing_bool', true), isTrue);
      expect(RemoteConfigService.getInt('missing_int', 42), 42);
    });

    test('init completes firstFetch and falls back to defaults when Firebase is unavailable', () async {
      await RemoteConfigService.init();
      await expectLater(RemoteConfigService.firstFetch, completes);
      expect(RemoteConfigService.getString('any_key', 'default'), 'default');
    });

    test('returns defaultValue when RemoteConfigValue source is static', () {
      final mockConfig = _MockFirebaseRemoteConfig();
      when(() => mockConfig.getValue('k_str')).thenReturn(_rcValue('', ValueSource.valueStatic));
      when(() => mockConfig.getValue('k_bool')).thenReturn(_rcValue('false', ValueSource.valueStatic));
      when(() => mockConfig.getValue('k_int')).thenReturn(_rcValue('0', ValueSource.valueStatic));

      RemoteConfigService.setConfigForTesting(mockConfig);

      expect(RemoteConfigService.getString('k_str', 'def'), 'def');
      expect(RemoteConfigService.getBool('k_bool', true), isTrue);
      expect(RemoteConfigService.getInt('k_int', 99), 99);
    });

    test('returns remote values when source is valueRemote', () {
      final mockConfig = _MockFirebaseRemoteConfig();
      when(() => mockConfig.getValue('k_str')).thenReturn(_rcValue('hello', ValueSource.valueRemote));
      when(() => mockConfig.getValue('k_bool')).thenReturn(_rcValue('false', ValueSource.valueRemote));
      when(() => mockConfig.getValue('k_int')).thenReturn(_rcValue('123', ValueSource.valueRemote));

      RemoteConfigService.setConfigForTesting(mockConfig);

      expect(RemoteConfigService.getString('k_str', 'def'), 'hello');
      expect(RemoteConfigService.getBool('k_bool', true), isFalse);
      expect(RemoteConfigService.getInt('k_int', 99), 123);
    });

    test('notifies registered activation listeners', () {
      final mockConfig = _MockFirebaseRemoteConfig();
      var notifyCount = 0;
      RemoteConfigService.addOnActivatedListener(() => notifyCount++);

      RemoteConfigService.setConfigForTesting(mockConfig);

      expect(notifyCount, 1);
    });
  });
}
