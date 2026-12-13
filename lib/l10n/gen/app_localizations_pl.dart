// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get splashLoading => 'Ładowanie ...';

  @override
  String get languageTitle => 'Język';

  @override
  String get languageSubtitle => 'Wybierz język';

  @override
  String get languageLoading => 'Wczytywanie danych językowych…';

  @override
  String get languageApplying => 'Stosowanie języka…';

  @override
  String get languageApplied => 'Zmiany zastosowane!';

  @override
  String get onboarding1Title => 'Witamy';

  @override
  String get onboarding1Desc =>
      'Krótki przegląd tego, co możesz robić w aplikacji.';

  @override
  String get onboarding2Title => 'Wszystko w jednym miejscu';

  @override
  String get onboarding2Desc =>
      'Szybko znajdź to, czego potrzebujesz, i wróć do miejsca, w którym skończyłeś.';

  @override
  String get onboardingTitle => 'W jakie gry grasz?';

  @override
  String get onboardingSubtitle => 'Wybierz co najmniej jedną, aby kontynuować';

  @override
  String get btnContinue => 'Kontynuuj';

  @override
  String get btnNext => 'Dalej';

  @override
  String get btnDone => 'Gotowe';

  @override
  String get startTitle => 'Wszystko gotowe!';

  @override
  String get startSubtitle => 'Dotknij Graj, aby rozpocząć.';

  @override
  String get btnPlay => 'Graj';

  @override
  String get homeAdTestTitle => 'Testowanie reklam';

  @override
  String get homeAdTestSubtitle =>
      'Dotknij przycisku, aby wczytać i podejrzeć każdy format reklamy';

  @override
  String get homeSectionFullscreen => 'Reklamy pełnoekranowe';

  @override
  String get homeSectionInline => 'Reklamy w treści';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Pełnoekranowa';

  @override
  String get adTypeRewarded => 'Z nagrodą';

  @override
  String get adTypeRewardedInterstitial => 'Pełnoekranowa z nagrodą';

  @override
  String get adTypeAppOpen => 'Przy otwarciu aplikacji';

  @override
  String get adTypeBanner => 'Baner';

  @override
  String get adTypeNativeMedium => 'Natywna (średnia)';

  @override
  String get adTypeNativeHorizontal => 'Natywna (pozioma)';

  @override
  String get adTypeNativeVideo => 'Natywna (wideo)';

  @override
  String get btnCancel => 'Anuluj';

  @override
  String get cdBack => 'Wstecz';

  @override
  String get cdClose => 'Zamknij';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get cdSettings => 'Ustawienia';

  @override
  String get settingsTerms => 'Warunki korzystania';

  @override
  String get settingsPrivacyPolicy => 'Polityka prywatności';

  @override
  String get settingsRate => 'Oceń aplikację';

  @override
  String get settingsShare => 'Udostępnij aplikację';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsFeedback => 'Opinia';

  @override
  String get settingsPrivacyOptions => 'Opcje prywatności';

  @override
  String settingsVersion(String arg1) {
    return 'Wersja $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Sprawdź $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Opinia - $arg1';
  }

  @override
  String get exitTitle => 'Zamknąć aplikację?';

  @override
  String get exitMessage => 'Czy na pewno chcesz wyjść?';

  @override
  String get btnExit => 'Wyjdź';

  @override
  String get homeSectionConsent => 'Test zgody (UMP)';

  @override
  String get homeSectionFcm => 'Test powiadomień (FCM)';

  @override
  String get consentForceEea => 'Wymuś region EOG (tylko debug)';

  @override
  String get consentReset => 'Zresetuj zgodę';

  @override
  String get consentResetDone =>
      'Zgoda zresetowana — zbierz ponownie, aby zobaczyć formularz';

  @override
  String get consentGather => 'Zbierz zgodę (pokaż formularz, jeśli wymagany)';

  @override
  String consentGatherResult(String arg1) {
    return 'Zgoda gotowa — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formularz opcji prywatności';

  @override
  String get fcmGetToken => 'Pobierz token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM skopiowany do schowka (pełny token w logcat)';

  @override
  String get fcmTokenFailed => 'Nie udało się pobrać tokena FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase nieskonfigurowany — dodaj app/google-services.json';

  @override
  String get fcmRequestPermission => 'Poproś o zgodę na powiadomienia';

  @override
  String get notifPermissionGranted => 'Zgoda na powiadomienia udzielona';

  @override
  String get notifPermissionDenied => 'Odmówiono zgody na powiadomienia';

  @override
  String get notifPermissionNotNeeded => 'Niepotrzebne poniżej Android 13';

  @override
  String get adAttribution => 'Reklama';

  @override
  String get testAdLoading => 'Wczytywanie reklamy…';

  @override
  String get testAdLoadFailed => 'Nie udało się wczytać reklamy';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Zdobyta nagroda: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
