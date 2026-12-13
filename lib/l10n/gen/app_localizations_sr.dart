// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get splashLoading => 'Учитавање ...';

  @override
  String get languageTitle => 'Језик';

  @override
  String get languageSubtitle => 'Изаберите језик';

  @override
  String get languageLoading => 'Учитавање језичких података…';

  @override
  String get languageApplying => 'Примена језика…';

  @override
  String get languageApplied => 'Промене су примењене!';

  @override
  String get onboarding1Title => 'Добро дошли';

  @override
  String get onboarding1Desc =>
      'Кратак преглед онога што можете да радите у апликацији.';

  @override
  String get onboarding2Title => 'Све на једном месту';

  @override
  String get onboarding2Desc =>
      'Брзо пронађите оно што вам треба и наставите тамо где сте стали.';

  @override
  String get onboardingTitle => 'Које игре играте?';

  @override
  String get onboardingSubtitle => 'Изаберите бар једну да наставите';

  @override
  String get btnContinue => 'Настави';

  @override
  String get btnNext => 'Даље';

  @override
  String get btnDone => 'Готово';

  @override
  String get startTitle => 'Све је спремно!';

  @override
  String get startSubtitle => 'Додирните „Играј“ да бисте почели.';

  @override
  String get btnPlay => 'Играј';

  @override
  String get homeAdTestTitle => 'Тестирање огласа';

  @override
  String get homeAdTestSubtitle =>
      'Додирните дугме да учитате и прегледате сваки формат огласа';

  @override
  String get homeSectionFullscreen => 'Огласи преко целог екрана';

  @override
  String get homeSectionInline => 'Уграђени огласи';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Међустранични';

  @override
  String get adTypeRewarded => 'Са наградом';

  @override
  String get adTypeRewardedInterstitial => 'Међустранични са наградом';

  @override
  String get adTypeAppOpen => 'Отварање апликације';

  @override
  String get adTypeBanner => 'Банер';

  @override
  String get adTypeNativeMedium => 'Нативни (средњи)';

  @override
  String get adTypeNativeHorizontal => 'Нативни (хоризонтални)';

  @override
  String get adTypeNativeVideo => 'Нативни (видео)';

  @override
  String get btnCancel => 'Откажи';

  @override
  String get cdBack => 'Назад';

  @override
  String get cdClose => 'Затвори';

  @override
  String get settingsTitle => 'Подешавања';

  @override
  String get cdSettings => 'Подешавања';

  @override
  String get settingsTerms => 'Услови коришћења';

  @override
  String get settingsPrivacyPolicy => 'Политика приватности';

  @override
  String get settingsRate => 'Оцените апликацију';

  @override
  String get settingsShare => 'Поделите апликацију';

  @override
  String get settingsLanguage => 'Језик';

  @override
  String get settingsFeedback => 'Повратне информације';

  @override
  String get settingsPrivacyOptions => 'Опције приватности';

  @override
  String settingsVersion(String arg1) {
    return 'Верзија $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Погледајте $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Повратне информације - $arg1';
  }

  @override
  String get exitTitle => 'Изаћи из апликације?';

  @override
  String get exitMessage => 'Да ли сигурно желите да изађете?';

  @override
  String get btnExit => 'Изађи';

  @override
  String get homeSectionConsent => 'Тестирање пристанка (UMP)';

  @override
  String get homeSectionFcm => 'Тестирање push порука (FCM)';

  @override
  String get consentForceEea => 'Принудно ЕЕА подручје (само дебаг)';

  @override
  String get consentReset => 'Ресетуј пристанак';

  @override
  String get consentResetDone =>
      'Пристанак је ресетован — прикупите поново да видите образац';

  @override
  String get consentGather => 'Прикупи пристанак (прикажи образац ако треба)';

  @override
  String consentGatherResult(String arg1) {
    return 'Пристанак завршен — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Образац опција приватности';

  @override
  String get fcmGetToken => 'Преузми FCM токен';

  @override
  String get fcmTokenCopied =>
      'FCM токен је копиран у привремену меморију (пун токен у logcat)';

  @override
  String get fcmTokenFailed => 'Преузимање FCM токена није успело';

  @override
  String get fcmNotConfigured =>
      'Firebase није подешен — додајте app/google-services.json';

  @override
  String get fcmRequestPermission => 'Затражи дозволу за обавештења';

  @override
  String get notifPermissionGranted => 'Дозвола за обавештења је одобрена';

  @override
  String get notifPermissionDenied => 'Дозвола за обавештења је одбијена';

  @override
  String get notifPermissionNotNeeded => 'Није потребно испод Android 13';

  @override
  String get adAttribution => 'Оглас';

  @override
  String get testAdLoading => 'Учитавање огласа…';

  @override
  String get testAdLoadFailed => 'Учитавање огласа није успело';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Освојена награда: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
