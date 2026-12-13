// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get splashLoading => 'Caricamento ...';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageSubtitle => 'Seleziona la tua lingua';

  @override
  String get languageLoading => 'Caricamento dei dati della lingua…';

  @override
  String get languageApplying => 'Applicazione della lingua…';

  @override
  String get languageApplied => 'Modifiche applicate!';

  @override
  String get onboarding1Title => 'Benvenuto';

  @override
  String get onboarding1Desc =>
      'Una rapida panoramica di ciò che puoi fare con l\'app.';

  @override
  String get onboarding2Title => 'Tutto in un unico posto';

  @override
  String get onboarding2Desc =>
      'Trova subito ciò che ti serve e riprendi da dove avevi interrotto.';

  @override
  String get onboardingTitle => 'A quali giochi giochi?';

  @override
  String get onboardingSubtitle => 'Selezionane almeno uno per continuare';

  @override
  String get btnContinue => 'Continua';

  @override
  String get btnNext => 'Avanti';

  @override
  String get btnDone => 'Fine';

  @override
  String get startTitle => 'È tutto pronto!';

  @override
  String get startSubtitle => 'Tocca Gioca per iniziare.';

  @override
  String get btnPlay => 'Gioca';

  @override
  String get homeAdTestTitle => 'Test annunci';

  @override
  String get homeAdTestSubtitle =>
      'Tocca un pulsante per caricare e vedere ogni formato di annuncio';

  @override
  String get homeSectionFullscreen => 'Annunci a schermo intero';

  @override
  String get homeSectionInline => 'Annunci inline';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Con premio';

  @override
  String get adTypeRewardedInterstitial => 'Interstitial con premio';

  @override
  String get adTypeAppOpen => 'Apertura app';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (media)';

  @override
  String get adTypeNativeHorizontal => 'Native (orizzontale)';

  @override
  String get adTypeNativeVideo => 'Native (video)';

  @override
  String get btnCancel => 'Annulla';

  @override
  String get cdBack => 'Indietro';

  @override
  String get cdClose => 'Chiudi';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get cdSettings => 'Impostazioni';

  @override
  String get settingsTerms => 'Termini di servizio';

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsRate => 'Valuta l\'app';

  @override
  String get settingsShare => 'Condividi l\'app';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Opzioni privacy';

  @override
  String settingsVersion(String arg1) {
    return 'Versione $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Dai un\'occhiata a $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'Uscire dall\'app?';

  @override
  String get exitMessage => 'Vuoi davvero uscire?';

  @override
  String get btnExit => 'Esci';

  @override
  String get homeSectionConsent => 'Test consenso (UMP)';

  @override
  String get homeSectionFcm => 'Test push (FCM)';

  @override
  String get consentForceEea => 'Forza area SEE (solo debug)';

  @override
  String get consentReset => 'Reimposta consenso';

  @override
  String get consentResetDone =>
      'Consenso reimpostato — richiedilo di nuovo per vedere il modulo';

  @override
  String get consentGather =>
      'Richiedi il consenso (mostra il modulo se necessario)';

  @override
  String consentGatherResult(String arg1) {
    return 'Consenso completato — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Modulo opzioni privacy';

  @override
  String get fcmGetToken => 'Ottieni token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM copiato negli appunti (token completo in logcat)';

  @override
  String get fcmTokenFailed => 'Impossibile ottenere il token FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase non configurato — aggiungi app/google-services.json';

  @override
  String get fcmRequestPermission =>
      'Richiedi l\'autorizzazione per le notifiche';

  @override
  String get notifPermissionGranted => 'Autorizzazione notifiche concessa';

  @override
  String get notifPermissionDenied => 'Autorizzazione notifiche negata';

  @override
  String get notifPermissionNotNeeded => 'Non necessaria sotto Android 13';

  @override
  String get adAttribution => 'Ann.';

  @override
  String get testAdLoading => 'Caricamento annuncio…';

  @override
  String get testAdLoadFailed => 'Impossibile caricare l\'annuncio';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Premio ottenuto: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
