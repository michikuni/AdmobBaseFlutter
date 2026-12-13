// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get splashLoading => 'Загрузка ...';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageSubtitle => 'Выберите язык';

  @override
  String get languageLoading => 'Загрузка языковых данных…';

  @override
  String get languageApplying => 'Применение языка…';

  @override
  String get languageApplied => 'Изменения применены!';

  @override
  String get onboarding1Title => 'Добро пожаловать';

  @override
  String get onboarding1Desc => 'Кратко о том, что умеет приложение.';

  @override
  String get onboarding2Title => 'Всё в одном месте';

  @override
  String get onboarding2Desc =>
      'Быстро находите нужное и продолжайте с того места, где остановились.';

  @override
  String get onboardingTitle => 'В какие игры вы играете?';

  @override
  String get onboardingSubtitle => 'Выберите хотя бы одну, чтобы продолжить';

  @override
  String get btnContinue => 'Продолжить';

  @override
  String get btnNext => 'Далее';

  @override
  String get btnDone => 'Готово';

  @override
  String get startTitle => 'Всё готово!';

  @override
  String get startSubtitle => 'Нажмите «Играть», чтобы начать.';

  @override
  String get btnPlay => 'Играть';

  @override
  String get homeAdTestTitle => 'Тест рекламы';

  @override
  String get homeAdTestSubtitle =>
      'Нажмите кнопку, чтобы загрузить и посмотреть каждый формат рекламы';

  @override
  String get homeSectionFullscreen => 'Полноэкранная реклама';

  @override
  String get homeSectionInline => 'Встроенная реклама';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Межстраничная';

  @override
  String get adTypeRewarded => 'С вознаграждением';

  @override
  String get adTypeRewardedInterstitial => 'Межстраничная с вознаграждением';

  @override
  String get adTypeAppOpen => 'При открытии приложения';

  @override
  String get adTypeBanner => 'Баннер';

  @override
  String get adTypeNativeMedium => 'Нативная (средняя)';

  @override
  String get adTypeNativeHorizontal => 'Нативная (горизонтальная)';

  @override
  String get adTypeNativeVideo => 'Нативная (видео)';

  @override
  String get btnCancel => 'Отмена';

  @override
  String get cdBack => 'Назад';

  @override
  String get cdClose => 'Закрыть';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get cdSettings => 'Настройки';

  @override
  String get settingsTerms => 'Условия использования';

  @override
  String get settingsPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get settingsRate => 'Оценить приложение';

  @override
  String get settingsShare => 'Поделиться приложением';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsFeedback => 'Отзыв';

  @override
  String get settingsPrivacyOptions => 'Параметры конфиденциальности';

  @override
  String settingsVersion(String arg1) {
    return 'Версия $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Попробуйте $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Отзыв - $arg1';
  }

  @override
  String get exitTitle => 'Выйти из приложения?';

  @override
  String get exitMessage => 'Вы уверены, что хотите выйти?';

  @override
  String get btnExit => 'Выйти';

  @override
  String get homeSectionConsent => 'Тест согласия (UMP)';

  @override
  String get homeSectionFcm => 'Тест push (FCM)';

  @override
  String get consentForceEea => 'Принудительно ЕЭЗ (только отладка)';

  @override
  String get consentReset => 'Сбросить согласие';

  @override
  String get consentResetDone =>
      'Согласие сброшено — запросите снова, чтобы увидеть форму';

  @override
  String get consentGather =>
      'Запросить согласие (показать форму при необходимости)';

  @override
  String consentGatherResult(String arg1) {
    return 'Согласие получено — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Форма настроек конфиденциальности';

  @override
  String get fcmGetToken => 'Получить токен FCM';

  @override
  String get fcmTokenCopied =>
      'Токен FCM скопирован в буфер обмена (полный токен в logcat)';

  @override
  String get fcmTokenFailed => 'Не удалось получить токен FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase не настроен — добавьте app/google-services.json';

  @override
  String get fcmRequestPermission => 'Запросить разрешение на уведомления';

  @override
  String get notifPermissionGranted =>
      'Разрешение на уведомления предоставлено';

  @override
  String get notifPermissionDenied => 'Разрешение на уведомления отклонено';

  @override
  String get notifPermissionNotNeeded => 'Не требуется ниже Android 13';

  @override
  String get adAttribution => 'Реклама';

  @override
  String get testAdLoading => 'Загрузка рекламы…';

  @override
  String get testAdLoadFailed => 'Не удалось загрузить рекламу';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Награда получена: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
