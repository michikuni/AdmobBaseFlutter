// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get splashLoading => 'Wird geladen ...';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageSubtitle => 'Wähle deine Sprache';

  @override
  String get languageLoading => 'Sprachdaten werden geladen…';

  @override
  String get languageApplying => 'Sprache wird angewendet…';

  @override
  String get languageApplied => 'Änderungen übernommen!';

  @override
  String get onboarding1Title => 'Willkommen';

  @override
  String get onboarding1Desc =>
      'Ein kurzer Überblick über das, was die App kann.';

  @override
  String get onboarding2Title => 'Alles an einem Ort';

  @override
  String get onboarding2Desc =>
      'Finde schnell, was du brauchst, und mach dort weiter, wo du aufgehört hast.';

  @override
  String get onboardingTitle => 'Welche Spiele spielst du?';

  @override
  String get onboardingSubtitle => 'Wähle mindestens eins aus, um fortzufahren';

  @override
  String get btnContinue => 'Weiter';

  @override
  String get btnNext => 'Weiter';

  @override
  String get btnDone => 'Fertig';

  @override
  String get startTitle => 'Alles bereit!';

  @override
  String get startSubtitle => 'Tippe auf „Spielen“, um loszulegen.';

  @override
  String get btnPlay => 'Spielen';

  @override
  String get homeAdTestTitle => 'Anzeigen-Test';

  @override
  String get homeAdTestSubtitle =>
      'Tippe auf eine Taste, um jedes Anzeigenformat zu laden und anzusehen';

  @override
  String get homeSectionFullscreen => 'Vollbildanzeigen';

  @override
  String get homeSectionInline => 'Inline-Anzeigen';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Rewarded';

  @override
  String get adTypeRewardedInterstitial => 'Rewarded Interstitial';

  @override
  String get adTypeAppOpen => 'App-Start';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (Mittel)';

  @override
  String get adTypeNativeHorizontal => 'Native (Horizontal)';

  @override
  String get adTypeNativeVideo => 'Native (Video)';

  @override
  String get btnCancel => 'Abbrechen';

  @override
  String get cdBack => 'Zurück';

  @override
  String get cdClose => 'Schließen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get cdSettings => 'Einstellungen';

  @override
  String get settingsTerms => 'Nutzungsbedingungen';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get settingsRate => 'App bewerten';

  @override
  String get settingsShare => 'App teilen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Datenschutzoptionen';

  @override
  String settingsVersion(String arg1) {
    return 'Version $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Schau dir $arg1 an: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'App beenden?';

  @override
  String get exitMessage => 'Möchtest du die App wirklich beenden?';

  @override
  String get btnExit => 'Beenden';

  @override
  String get homeSectionConsent => 'Einwilligung (UMP) testen';

  @override
  String get homeSectionFcm => 'Push (FCM) testen';

  @override
  String get consentForceEea => 'EWR-Region erzwingen (nur Debug)';

  @override
  String get consentReset => 'Einwilligung zurücksetzen';

  @override
  String get consentResetDone =>
      'Einwilligung zurückgesetzt — erneut abfragen, um das Formular zu sehen';

  @override
  String get consentGather =>
      'Einwilligung abfragen (Formular bei Bedarf anzeigen)';

  @override
  String consentGatherResult(String arg1) {
    return 'Einwilligung erteilt — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Datenschutzoptionen-Formular';

  @override
  String get fcmGetToken => 'FCM-Token abrufen';

  @override
  String get fcmTokenCopied =>
      'FCM-Token in die Zwischenablage kopiert (vollständiges Token in logcat)';

  @override
  String get fcmTokenFailed => 'FCM-Token konnte nicht abgerufen werden';

  @override
  String get fcmNotConfigured =>
      'Firebase nicht konfiguriert — app/google-services.json hinzufügen';

  @override
  String get fcmRequestPermission => 'Benachrichtigungsberechtigung anfordern';

  @override
  String get notifPermissionGranted => 'Benachrichtigungsberechtigung erteilt';

  @override
  String get notifPermissionDenied =>
      'Benachrichtigungsberechtigung verweigert';

  @override
  String get notifPermissionNotNeeded => 'Unter Android 13 nicht nötig';

  @override
  String get adAttribution => 'Anzeige';

  @override
  String get testAdLoading => 'Anzeige wird geladen…';

  @override
  String get testAdLoadFailed => 'Anzeige konnte nicht geladen werden';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Belohnung erhalten: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
