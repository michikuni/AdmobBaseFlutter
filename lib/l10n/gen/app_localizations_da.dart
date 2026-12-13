// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get splashLoading => 'Indlæser ...';

  @override
  String get languageTitle => 'Sprog';

  @override
  String get languageSubtitle => 'Vælg dit sprog';

  @override
  String get languageLoading => 'Indlæser sprogdata…';

  @override
  String get languageApplying => 'Anvender sprog…';

  @override
  String get languageApplied => 'Ændringerne er anvendt!';

  @override
  String get onboarding1Title => 'Velkommen';

  @override
  String get onboarding1Desc =>
      'Et hurtigt overblik over, hvad du kan med appen.';

  @override
  String get onboarding2Title => 'Alt samlet ét sted';

  @override
  String get onboarding2Desc =>
      'Find hurtigt det, du skal bruge, og fortsæt, hvor du slap.';

  @override
  String get onboardingTitle => 'Hvilke spil spiller du?';

  @override
  String get onboardingSubtitle => 'Vælg mindst ét for at fortsætte';

  @override
  String get btnContinue => 'Fortsæt';

  @override
  String get btnNext => 'Næste';

  @override
  String get btnDone => 'Færdig';

  @override
  String get startTitle => 'Så er du klar!';

  @override
  String get startSubtitle => 'Tryk på Spil for at komme i gang.';

  @override
  String get btnPlay => 'Spil';

  @override
  String get homeAdTestTitle => 'Annoncetest';

  @override
  String get homeAdTestSubtitle =>
      'Tryk på en knap for at indlæse og se hvert annonceformat';

  @override
  String get homeSectionFullscreen => 'Fuldskærmsannoncer';

  @override
  String get homeSectionInline => 'Indlejrede annoncer';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Belønnet';

  @override
  String get adTypeRewardedInterstitial => 'Belønnet interstitial';

  @override
  String get adTypeAppOpen => 'App-åbning';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (mellem)';

  @override
  String get adTypeNativeHorizontal => 'Native (vandret)';

  @override
  String get adTypeNativeVideo => 'Native (video)';

  @override
  String get btnCancel => 'Annuller';

  @override
  String get cdBack => 'Tilbage';

  @override
  String get cdClose => 'Luk';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get cdSettings => 'Indstillinger';

  @override
  String get settingsTerms => 'Servicevilkår';

  @override
  String get settingsPrivacyPolicy => 'Privatlivspolitik';

  @override
  String get settingsRate => 'Bedøm app';

  @override
  String get settingsShare => 'Del app';

  @override
  String get settingsLanguage => 'Sprog';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Privatlivsindstillinger';

  @override
  String settingsVersion(String arg1) {
    return 'Version $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Se $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'Afslut app?';

  @override
  String get exitMessage => 'Er du sikker på, at du vil afslutte?';

  @override
  String get btnExit => 'Afslut';

  @override
  String get homeSectionConsent => 'Samtykke (UMP)-test';

  @override
  String get homeSectionFcm => 'Push (FCM)-test';

  @override
  String get consentForceEea => 'Gennemtving EØS-geografi (kun debug)';

  @override
  String get consentReset => 'Nulstil samtykke';

  @override
  String get consentResetDone =>
      'Samtykke nulstillet — indhent igen for at se formularen';

  @override
  String get consentGather => 'Indhent samtykke (vis formular om nødvendigt)';

  @override
  String consentGatherResult(String arg1) {
    return 'Samtykke færdigt — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formular til privatlivsindstillinger';

  @override
  String get fcmGetToken => 'Hent FCM-token';

  @override
  String get fcmTokenCopied =>
      'FCM-token kopieret til udklipsholder (fuldt token i logcat)';

  @override
  String get fcmTokenFailed => 'Kunne ikke hente FCM-token';

  @override
  String get fcmNotConfigured =>
      'Firebase ikke konfigureret — tilføj app/google-services.json';

  @override
  String get fcmRequestPermission => 'Anmod om notifikationstilladelse';

  @override
  String get notifPermissionGranted => 'Notifikationstilladelse givet';

  @override
  String get notifPermissionDenied => 'Notifikationstilladelse afvist';

  @override
  String get notifPermissionNotNeeded => 'Ikke nødvendigt under Android 13';

  @override
  String get adAttribution => 'Annonce';

  @override
  String get testAdLoading => 'Indlæser annonce…';

  @override
  String get testAdLoadFailed => 'Kunne ikke indlæse annonce';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Belønning optjent: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
