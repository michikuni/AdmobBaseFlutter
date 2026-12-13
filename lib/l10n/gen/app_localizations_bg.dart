// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get splashLoading => 'Зареждане ...';

  @override
  String get languageTitle => 'Език';

  @override
  String get languageSubtitle => 'Изберете своя език';

  @override
  String get languageLoading => 'Зареждане на езиковите данни…';

  @override
  String get languageApplying => 'Прилагане на езика…';

  @override
  String get languageApplied => 'Промените са приложени!';

  @override
  String get onboarding1Title => 'Добре дошли';

  @override
  String get onboarding1Desc =>
      'Кратък поглед към възможностите на приложението.';

  @override
  String get onboarding2Title => 'Всичко на едно място';

  @override
  String get onboarding2Desc =>
      'Намирайте бързо нужното и продължете откъдето сте спрели.';

  @override
  String get onboardingTitle => 'Какви игри играете?';

  @override
  String get onboardingSubtitle => 'Изберете поне една, за да продължите';

  @override
  String get btnContinue => 'Продължи';

  @override
  String get btnNext => 'Напред';

  @override
  String get btnDone => 'Готово';

  @override
  String get startTitle => 'Всичко е готово!';

  @override
  String get startSubtitle => 'Докоснете „Играй“, за да започнете.';

  @override
  String get btnPlay => 'Играй';

  @override
  String get homeAdTestTitle => 'Тестване на реклами';

  @override
  String get homeAdTestSubtitle =>
      'Докоснете бутон, за да заредите и прегледате всеки рекламен формат';

  @override
  String get homeSectionFullscreen => 'Реклами на цял екран';

  @override
  String get homeSectionInline => 'Вградени реклами';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Междинна';

  @override
  String get adTypeRewarded => 'С награда';

  @override
  String get adTypeRewardedInterstitial => 'Междинна с награда';

  @override
  String get adTypeAppOpen => 'Отваряне на приложението';

  @override
  String get adTypeBanner => 'Банер';

  @override
  String get adTypeNativeMedium => 'Нативна (средна)';

  @override
  String get adTypeNativeHorizontal => 'Нативна (хоризонтална)';

  @override
  String get adTypeNativeVideo => 'Нативна (видео)';

  @override
  String get btnCancel => 'Отказ';

  @override
  String get cdBack => 'Назад';

  @override
  String get cdClose => 'Затвори';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get cdSettings => 'Настройки';

  @override
  String get settingsTerms => 'Условия за ползване';

  @override
  String get settingsPrivacyPolicy => 'Политика за поверителност';

  @override
  String get settingsRate => 'Оценете приложението';

  @override
  String get settingsShare => 'Споделете приложението';

  @override
  String get settingsLanguage => 'Език';

  @override
  String get settingsFeedback => 'Обратна връзка';

  @override
  String get settingsPrivacyOptions => 'Опции за поверителност';

  @override
  String settingsVersion(String arg1) {
    return 'Версия $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Вижте $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Обратна връзка - $arg1';
  }

  @override
  String get exitTitle => 'Изход от приложението?';

  @override
  String get exitMessage => 'Сигурни ли сте, че искате да излезете?';

  @override
  String get btnExit => 'Изход';

  @override
  String get homeSectionConsent => 'Тестване на съгласие (UMP)';

  @override
  String get homeSectionFcm => 'Тестване на push (FCM)';

  @override
  String get consentForceEea => 'Принудително ЕИП (само за дебъг)';

  @override
  String get consentReset => 'Нулиране на съгласието';

  @override
  String get consentResetDone =>
      'Съгласието е нулирано — съберете отново, за да видите формуляра';

  @override
  String get consentGather =>
      'Събиране на съгласие (показва формуляр при нужда)';

  @override
  String consentGatherResult(String arg1) {
    return 'Съгласието е готово — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Формуляр за опции за поверителност';

  @override
  String get fcmGetToken => 'Вземи FCM токен';

  @override
  String get fcmTokenCopied =>
      'FCM токенът е копиран в клипборда (пълният токен е в logcat)';

  @override
  String get fcmTokenFailed => 'Неуспешно вземане на FCM токен';

  @override
  String get fcmNotConfigured =>
      'Firebase не е конфигуриран — добавете app/google-services.json';

  @override
  String get fcmRequestPermission => 'Заявка за разрешение за известия';

  @override
  String get notifPermissionGranted => 'Разрешението за известия е дадено';

  @override
  String get notifPermissionDenied => 'Разрешението за известия е отказано';

  @override
  String get notifPermissionNotNeeded => 'Не е нужно под Android 13';

  @override
  String get adAttribution => 'Реклама';

  @override
  String get testAdLoading => 'Зареждане на реклама…';

  @override
  String get testAdLoadFailed => 'Неуспешно зареждане на реклама';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Спечелена награда: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
