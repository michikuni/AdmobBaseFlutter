// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get splashLoading => 'Laden ...';

  @override
  String get languageTitle => 'Taal';

  @override
  String get languageSubtitle => 'Selecteer je taal';

  @override
  String get languageLoading => 'Taalgegevens laden…';

  @override
  String get languageApplying => 'Taal toepassen…';

  @override
  String get languageApplied => 'Wijzigingen toegepast!';

  @override
  String get onboarding1Title => 'Welkom';

  @override
  String get onboarding1Desc =>
      'Een korte blik op wat je met de app kunt doen.';

  @override
  String get onboarding2Title => 'Alles op één plek';

  @override
  String get onboarding2Desc =>
      'Vind snel wat je nodig hebt en ga verder waar je gebleven was.';

  @override
  String get onboardingTitle => 'Welke games speel je?';

  @override
  String get onboardingSubtitle => 'Kies er minstens één om door te gaan';

  @override
  String get btnContinue => 'Doorgaan';

  @override
  String get btnNext => 'Volgende';

  @override
  String get btnDone => 'Klaar';

  @override
  String get startTitle => 'Alles is klaar!';

  @override
  String get startSubtitle => 'Tik op Spelen om te beginnen.';

  @override
  String get btnPlay => 'Spelen';

  @override
  String get homeAdTestTitle => 'Advertentietests';

  @override
  String get homeAdTestSubtitle =>
      'Tik op een knop om elk advertentieformaat te laden en te bekijken';

  @override
  String get homeSectionFullscreen => 'Schermvullende advertenties';

  @override
  String get homeSectionInline => 'Inline advertenties';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Beloond';

  @override
  String get adTypeRewardedInterstitial => 'Beloonde interstitial';

  @override
  String get adTypeAppOpen => 'App-opening';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (medium)';

  @override
  String get adTypeNativeHorizontal => 'Native (horizontaal)';

  @override
  String get adTypeNativeVideo => 'Native (video)';

  @override
  String get btnCancel => 'Annuleren';

  @override
  String get cdBack => 'Terug';

  @override
  String get cdClose => 'Sluiten';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get cdSettings => 'Instellingen';

  @override
  String get settingsTerms => 'Servicevoorwaarden';

  @override
  String get settingsPrivacyPolicy => 'Privacybeleid';

  @override
  String get settingsRate => 'App beoordelen';

  @override
  String get settingsShare => 'App delen';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Privacyopties';

  @override
  String settingsVersion(String arg1) {
    return 'Versie $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Bekijk $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'App afsluiten?';

  @override
  String get exitMessage => 'Weet je zeker dat je wilt afsluiten?';

  @override
  String get btnExit => 'Afsluiten';

  @override
  String get homeSectionConsent => 'Toestemming (UMP) testen';

  @override
  String get homeSectionFcm => 'Push (FCM) testen';

  @override
  String get consentForceEea => 'EER-regio forceren (alleen debug)';

  @override
  String get consentReset => 'Toestemming resetten';

  @override
  String get consentResetDone =>
      'Toestemming gereset — verzamel opnieuw om het formulier te zien';

  @override
  String get consentGather =>
      'Toestemming verzamelen (formulier tonen indien nodig)';

  @override
  String consentGatherResult(String arg1) {
    return 'Toestemming klaar — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulier privacyopties';

  @override
  String get fcmGetToken => 'FCM-token ophalen';

  @override
  String get fcmTokenCopied =>
      'FCM-token gekopieerd naar klembord (volledige token in logcat)';

  @override
  String get fcmTokenFailed => 'Ophalen van FCM-token mislukt';

  @override
  String get fcmNotConfigured =>
      'Firebase niet geconfigureerd — voeg app/google-services.json toe';

  @override
  String get fcmRequestPermission => 'Meldingsrechten aanvragen';

  @override
  String get notifPermissionGranted => 'Meldingsrechten verleend';

  @override
  String get notifPermissionDenied => 'Meldingsrechten geweigerd';

  @override
  String get notifPermissionNotNeeded => 'Niet nodig onder Android 13';

  @override
  String get adAttribution => 'Advertentie';

  @override
  String get testAdLoading => 'Advertentie laden…';

  @override
  String get testAdLoadFailed => 'Advertentie laden mislukt';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Beloning ontvangen: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
