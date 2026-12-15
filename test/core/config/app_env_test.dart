import 'package:admob_base/core/config/app_env.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => AppEnvConfig.debugEnvOverride = null);

  group('AppEnvConfig', () {
    test('parses explicit dev and prod values case-insensitively', () {
      expect(AppEnvConfig.parse('dev', isReleaseMode: true), AppEnv.dev);
      expect(AppEnvConfig.parse('DEV', isReleaseMode: true), AppEnv.dev);
      expect(AppEnvConfig.parse(' prod ', isReleaseMode: false), AppEnv.prod);
      expect(AppEnvConfig.parse('PROD', isReleaseMode: true), AppEnv.prod);
    });

    test('defaults to dev in non-release and prod in release when APP_ENV is omitted', () {
      expect(AppEnvConfig.parse('', isReleaseMode: false), AppEnv.dev);
      expect(AppEnvConfig.parse('', isReleaseMode: true), AppEnv.prod);
    });

    test('falls back safely to dev on unknown APP_ENV values', () {
      expect(AppEnvConfig.parse('staging', isReleaseMode: true), AppEnv.dev);
      expect(AppEnvConfig.parse('unknown', isReleaseMode: false), AppEnv.dev);
    });

    test('shouldUseTestAdIds always forces test IDs in dev or non-release builds', () {
      expect(AppEnvConfig.shouldUseTestAdIds(AppEnv.dev, isReleaseMode: false), isTrue);
      expect(AppEnvConfig.shouldUseTestAdIds(AppEnv.dev, isReleaseMode: true), isTrue);
      expect(AppEnvConfig.shouldUseTestAdIds(AppEnv.prod, isReleaseMode: false), isTrue);
      expect(AppEnvConfig.shouldUseTestAdIds(AppEnv.prod, isReleaseMode: true), isFalse);
    });

    test('debugEnvOverride controls isDev and isProd getters', () {
      AppEnvConfig.debugEnvOverride = AppEnv.dev;
      expect(AppEnvConfig.isDev, isTrue);
      expect(AppEnvConfig.isProd, isFalse);

      AppEnvConfig.debugEnvOverride = AppEnv.prod;
      expect(AppEnvConfig.isDev, isFalse);
      expect(AppEnvConfig.isProd, isTrue);
    });
  });
}
