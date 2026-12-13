import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../core/ads/fullscreen/app_open_ad_manager.dart';
import '../features/home/home_page.dart';
import '../features/language/choose_language_page.dart';
import '../features/language/language_settings_page.dart';
import '../features/native_full/native_full_page.dart';
import '../features/onboarding/onboarding_page.dart';
import '../features/settings/settings_page.dart';
import '../features/splash/splash_page.dart';
import '../features/start/start_page.dart';

class Routes {
  Routes._();

  static const splash = '/splash';
  static const chooseLanguage = '/choose-language';
  static const nativeFullLanguage = '/native-full-language';
  static const onboarding = '/onboarding';
  static const start = '/start';
  static const home = '/home';
  static const settings = '/settings';
  static const languageSettings = '/settings/language';

  /// Luồng mở app đầu tiên (Splash dùng cho cả user cũ): App Open không show đè (Google khuyến
  /// nghị user dùng app vài lần rồi mới show).
  static const firstFlow = {splash, chooseLanguage, nativeFullLanguage, onboarding, start};
}

/// Màn của luồng mở app chuyển TỨC THÌ, không transition - trên cả Android lẫn iOS: gần như màn
/// nào cũng có native, chồng 2 màn lúc chuyển thì ad màn cũ vẫn nhận touch, dễ click nhầm.
/// Mọi bước đi tiếp dùng `context.go` (thay cả stack): không back / vuốt-back về màn trước được.
Page<void> _instant(Widget child, GoRouterState state) => NoTransitionPage(key: state.pageKey, child: child);

final appRouter = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(path: Routes.splash, pageBuilder: (_, s) => _instant(const SplashPage(), s)),
    GoRoute(path: Routes.chooseLanguage, pageBuilder: (_, s) => _instant(const ChooseLanguagePage(), s)),
    GoRoute(path: Routes.nativeFullLanguage, pageBuilder: (_, s) => _instant(const NativeFullPage(), s)),
    GoRoute(path: Routes.onboarding, pageBuilder: (_, s) => _instant(const OnboardingPage(), s)),
    GoRoute(path: Routes.start, pageBuilder: (_, s) => _instant(const StartPage(), s)),
    GoRoute(path: Routes.home, pageBuilder: (_, s) => _instant(const HomePage(), s)),
    GoRoute(
      path: Routes.settings,
      builder: (_, _) => const SettingsPage(),
      routes: [GoRoute(path: 'language', builder: (_, _) => const LanguageSettingsPage())],
    ),
  ],
);

/// Chặn App Open theo màn đang hiển thị. Gọi 1 lần sau khi tạo router.
void bindAppOpenBlockingToRouter(GoRouter router) {
  void update() {
    final path = router.routerDelegate.currentConfiguration.uri.path;
    AppOpenAdManager.isBlocked = path.isEmpty || Routes.firstFlow.contains(path);
  }

  router.routerDelegate.addListener(update);
  update();
}
