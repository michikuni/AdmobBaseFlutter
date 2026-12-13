// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get splashLoading => 'Завантаження ...';

  @override
  String get languageTitle => 'Мова';

  @override
  String get languageSubtitle => 'Виберіть мову';

  @override
  String get languageLoading => 'Завантаження мовних даних…';

  @override
  String get languageApplying => 'Застосування мови…';

  @override
  String get languageApplied => 'Зміни застосовано!';

  @override
  String get onboarding1Title => 'Ласкаво просимо';

  @override
  String get onboarding1Desc => 'Короткий огляд того, що вміє застосунок.';

  @override
  String get onboarding2Title => 'Усе в одному місці';

  @override
  String get onboarding2Desc =>
      'Швидко знаходьте потрібне й продовжуйте з того місця, де зупинилися.';

  @override
  String get onboardingTitle => 'У які ігри ви граєте?';

  @override
  String get onboardingSubtitle => 'Виберіть щонайменше одну, щоб продовжити';

  @override
  String get btnContinue => 'Продовжити';

  @override
  String get btnNext => 'Далі';

  @override
  String get btnDone => 'Готово';

  @override
  String get startTitle => 'Усе готово!';

  @override
  String get startSubtitle => 'Натисніть «Грати», щоб почати.';

  @override
  String get btnPlay => 'Грати';

  @override
  String get homeAdTestTitle => 'Тестування реклами';

  @override
  String get homeAdTestSubtitle =>
      'Натисніть кнопку, щоб завантажити й переглянути кожен формат реклами';

  @override
  String get homeSectionFullscreen => 'Повноекранна реклама';

  @override
  String get homeSectionInline => 'Вбудована реклама';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Міжсторінкова';

  @override
  String get adTypeRewarded => 'З винагородою';

  @override
  String get adTypeRewardedInterstitial => 'Міжсторінкова з винагородою';

  @override
  String get adTypeAppOpen => 'Відкриття додатка';

  @override
  String get adTypeBanner => 'Банер';

  @override
  String get adTypeNativeMedium => 'Нативна (середня)';

  @override
  String get adTypeNativeHorizontal => 'Нативна (горизонтальна)';

  @override
  String get adTypeNativeVideo => 'Нативна (відео)';

  @override
  String get btnCancel => 'Скасувати';

  @override
  String get cdBack => 'Назад';

  @override
  String get cdClose => 'Закрити';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get cdSettings => 'Налаштування';

  @override
  String get settingsTerms => 'Умови використання';

  @override
  String get settingsPrivacyPolicy => 'Політика конфіденційності';

  @override
  String get settingsRate => 'Оцінити додаток';

  @override
  String get settingsShare => 'Поділитися додатком';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsFeedback => 'Відгук';

  @override
  String get settingsPrivacyOptions => 'Параметри конфіденційності';

  @override
  String settingsVersion(String arg1) {
    return 'Версія $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Дивіться $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Відгук - $arg1';
  }

  @override
  String get exitTitle => 'Вийти з додатка?';

  @override
  String get exitMessage => 'Ви впевнені, що хочете вийти?';

  @override
  String get btnExit => 'Вийти';

  @override
  String get homeSectionConsent => 'Тестування згоди (UMP)';

  @override
  String get homeSectionFcm => 'Тестування push (FCM)';

  @override
  String get consentForceEea => 'Примусово ЄЕЗ (лише для дебагу)';

  @override
  String get consentReset => 'Скинути згоду';

  @override
  String get consentResetDone =>
      'Згоду скинуто — зберіть знову, щоб побачити форму';

  @override
  String get consentGather => 'Зібрати згоду (показати форму за потреби)';

  @override
  String consentGatherResult(String arg1) {
    return 'Згоду отримано — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Форма параметрів конфіденційності';

  @override
  String get fcmGetToken => 'Отримати токен FCM';

  @override
  String get fcmTokenCopied =>
      'Токен FCM скопійовано в буфер обміну (повний токен у logcat)';

  @override
  String get fcmTokenFailed => 'Не вдалося отримати токен FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase не налаштовано — додайте app/google-services.json';

  @override
  String get fcmRequestPermission => 'Запит дозволу на сповіщення';

  @override
  String get notifPermissionGranted => 'Дозвіл на сповіщення надано';

  @override
  String get notifPermissionDenied => 'Дозвіл на сповіщення відхилено';

  @override
  String get notifPermissionNotNeeded => 'Не потрібно нижче Android 13';

  @override
  String get adAttribution => 'Реклама';

  @override
  String get testAdLoading => 'Завантаження реклами…';

  @override
  String get testAdLoadFailed => 'Не вдалося завантажити рекламу';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Отримано винагороду: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
