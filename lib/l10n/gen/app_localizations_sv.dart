// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get splashLoading => 'Läser in ...';

  @override
  String get languageTitle => 'Språk';

  @override
  String get languageSubtitle => 'Välj språk';

  @override
  String get languageLoading => 'Läser in språkdata…';

  @override
  String get languageApplying => 'Tillämpar språk…';

  @override
  String get languageApplied => 'Ändringarna har tillämpats!';

  @override
  String get onboarding1Title => 'Välkommen';

  @override
  String get onboarding1Desc => 'En snabb titt på vad du kan göra med appen.';

  @override
  String get onboarding2Title => 'Allt på ett ställe';

  @override
  String get onboarding2Desc =>
      'Hitta snabbt det du behöver och fortsätt där du slutade.';

  @override
  String get onboardingTitle => 'Vilka spel spelar du?';

  @override
  String get onboardingSubtitle => 'Välj minst ett för att fortsätta';

  @override
  String get btnContinue => 'Fortsätt';

  @override
  String get btnNext => 'Nästa';

  @override
  String get btnDone => 'Klar';

  @override
  String get startTitle => 'Allt är klart!';

  @override
  String get startSubtitle => 'Tryck på Spela för att komma igång.';

  @override
  String get btnPlay => 'Spela';

  @override
  String get homeAdTestTitle => 'Annonstestning';

  @override
  String get homeAdTestSubtitle =>
      'Tryck på en knapp för att läsa in och förhandsgranska varje annonsformat';

  @override
  String get homeSectionFullscreen => 'Helskärmsannonser';

  @override
  String get homeSectionInline => 'Inbäddade annonser';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Belönad';

  @override
  String get adTypeRewardedInterstitial => 'Belönad interstitial';

  @override
  String get adTypeAppOpen => 'Appöppning';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (medium)';

  @override
  String get adTypeNativeHorizontal => 'Native (horisontell)';

  @override
  String get adTypeNativeVideo => 'Native (video)';

  @override
  String get btnCancel => 'Avbryt';

  @override
  String get cdBack => 'Tillbaka';

  @override
  String get cdClose => 'Stäng';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get cdSettings => 'Inställningar';

  @override
  String get settingsTerms => 'Användarvillkor';

  @override
  String get settingsPrivacyPolicy => 'Integritetspolicy';

  @override
  String get settingsRate => 'Betygsätt appen';

  @override
  String get settingsShare => 'Dela appen';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Integritetsalternativ';

  @override
  String settingsVersion(String arg1) {
    return 'Version $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Kolla in $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback – $arg1';
  }

  @override
  String get exitTitle => 'Avsluta appen?';

  @override
  String get exitMessage => 'Är du säker på att du vill avsluta?';

  @override
  String get btnExit => 'Avsluta';

  @override
  String get homeSectionConsent => 'Samtyckestest (UMP)';

  @override
  String get homeSectionFcm => 'Push-test (FCM)';

  @override
  String get consentForceEea => 'Tvinga EES-region (endast felsökning)';

  @override
  String get consentReset => 'Återställ samtycke';

  @override
  String get consentResetDone =>
      'Samtycket återställt – hämta igen för att se formuläret';

  @override
  String get consentGather => 'Hämta samtycke (visa formulär vid behov)';

  @override
  String consentGatherResult(String arg1) {
    return 'Samtycke klart – canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulär för integritetsalternativ';

  @override
  String get fcmGetToken => 'Hämta FCM-token';

  @override
  String get fcmTokenCopied =>
      'FCM-token kopierad till urklipp (fullständig token i logcat)';

  @override
  String get fcmTokenFailed => 'Det gick inte att hämta FCM-token';

  @override
  String get fcmNotConfigured =>
      'Firebase är inte konfigurerat – lägg till app/google-services.json';

  @override
  String get fcmRequestPermission => 'Begär aviseringsbehörighet';

  @override
  String get notifPermissionGranted => 'Aviseringsbehörighet beviljad';

  @override
  String get notifPermissionDenied => 'Aviseringsbehörighet nekad';

  @override
  String get notifPermissionNotNeeded => 'Behövs inte under Android 13';

  @override
  String get adAttribution => 'Annons';

  @override
  String get testAdLoading => 'Läser in annons…';

  @override
  String get testAdLoadFailed => 'Det gick inte att läsa in annonsen';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Belöning: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
