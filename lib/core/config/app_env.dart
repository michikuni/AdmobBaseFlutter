import 'package:flutter/foundation.dart';

/// Môi trường chạy ứng dụng, cấu hình qua `--dart-define=APP_ENV=dev|prod`.
///
/// - [dev]: luôn dùng Google Test Ad IDs (kể cả khi build release cho QA).
/// - [prod]: dùng Ad Unit ID thật khi build release; build debug/profile vẫn ép dùng ID test để
///   tránh invalid traffic theo chính sách AdMob.
enum AppEnv { dev, prod }

class AppEnvConfig {
  AppEnvConfig._();

  static const envKey = 'APP_ENV';
  static const _rawEnv = String.fromEnvironment(envKey);

  @visibleForTesting
  static AppEnv? debugEnvOverride;

  /// Môi trường hiện tại. Nếu không truyền `--dart-define=APP_ENV=...`:
  /// - debug / profile -> [AppEnv.dev]
  /// - release -> [AppEnv.prod]
  static AppEnv get current => debugEnvOverride ?? parse(_rawEnv, isReleaseMode: kReleaseMode);

  static bool get isDev => current == AppEnv.dev;
  static bool get isProd => current == AppEnv.prod;

  /// Luôn dùng ID test ở môi trường [AppEnv.dev] hoặc bản build non-release.
  static bool get useTestAdIds => shouldUseTestAdIds(current, isReleaseMode: kReleaseMode);

  /// Parse giá trị `APP_ENV`. Giá trị lạ fallback về [AppEnv.dev] để không vô tình load ad thật.
  static AppEnv parse(String raw, {required bool isReleaseMode}) {
    final normalized = raw.trim().toLowerCase();
    return switch (normalized) {
      'dev' => AppEnv.dev,
      'prod' => AppEnv.prod,
      '' => isReleaseMode ? AppEnv.prod : AppEnv.dev,
      _ => AppEnv.dev,
    };
  }

  static bool shouldUseTestAdIds(AppEnv env, {required bool isReleaseMode}) =>
      env == AppEnv.dev || !isReleaseMode;
}
