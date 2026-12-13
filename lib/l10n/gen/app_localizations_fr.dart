// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get splashLoading => 'Chargement ...';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSubtitle => 'Choisissez votre langue';

  @override
  String get languageLoading => 'Chargement des données de langue…';

  @override
  String get languageApplying => 'Application de la langue…';

  @override
  String get languageApplied => 'Modifications appliquées !';

  @override
  String get onboarding1Title => 'Bienvenue';

  @override
  String get onboarding1Desc =>
      'Un aperçu rapide de ce que vous pouvez faire avec l\'application.';

  @override
  String get onboarding2Title => 'Tout au même endroit';

  @override
  String get onboarding2Desc =>
      'Trouvez rapidement ce qu\'il vous faut et reprenez là où vous vous étiez arrêté.';

  @override
  String get onboardingTitle => 'À quels jeux jouez-vous ?';

  @override
  String get onboardingSubtitle => 'Sélectionnez-en au moins un pour continuer';

  @override
  String get btnContinue => 'Continuer';

  @override
  String get btnNext => 'Suivant';

  @override
  String get btnDone => 'Terminé';

  @override
  String get startTitle => 'Tout est prêt !';

  @override
  String get startSubtitle => 'Appuyez sur Jouer pour commencer.';

  @override
  String get btnPlay => 'Jouer';

  @override
  String get homeAdTestTitle => 'Test des annonces';

  @override
  String get homeAdTestSubtitle =>
      'Appuyez sur un bouton pour charger et prévisualiser chaque format';

  @override
  String get homeSectionFullscreen => 'Annonces plein écran';

  @override
  String get homeSectionInline => 'Annonces intégrées';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitiel';

  @override
  String get adTypeRewarded => 'Avec récompense';

  @override
  String get adTypeRewardedInterstitial => 'Interstitiel avec récompense';

  @override
  String get adTypeAppOpen => 'Ouverture d\'application';

  @override
  String get adTypeBanner => 'Bannière';

  @override
  String get adTypeNativeMedium => 'Native (moyenne)';

  @override
  String get adTypeNativeHorizontal => 'Native (horizontale)';

  @override
  String get adTypeNativeVideo => 'Native (vidéo)';

  @override
  String get btnCancel => 'Annuler';

  @override
  String get cdBack => 'Retour';

  @override
  String get cdClose => 'Fermer';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get cdSettings => 'Paramètres';

  @override
  String get settingsTerms => 'Conditions d\'utilisation';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsRate => 'Noter l\'appli';

  @override
  String get settingsShare => 'Partager l\'appli';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsFeedback => 'Commentaires';

  @override
  String get settingsPrivacyOptions => 'Options de confidentialité';

  @override
  String settingsVersion(String arg1) {
    return 'Version $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Découvrez $arg1 : $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Commentaires - $arg1';
  }

  @override
  String get exitTitle => 'Quitter l\'appli ?';

  @override
  String get exitMessage => 'Voulez-vous vraiment quitter ?';

  @override
  String get btnExit => 'Quitter';

  @override
  String get homeSectionConsent => 'Test du consentement (UMP)';

  @override
  String get homeSectionFcm => 'Test des push (FCM)';

  @override
  String get consentForceEea => 'Forcer la zone EEE (débogage)';

  @override
  String get consentReset => 'Réinitialiser le consentement';

  @override
  String get consentResetDone =>
      'Consentement réinitialisé — relancez la collecte pour voir le formulaire';

  @override
  String get consentGather =>
      'Collecter le consentement (afficher le formulaire si nécessaire)';

  @override
  String consentGatherResult(String arg1) {
    return 'Consentement terminé — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulaire des options de confidentialité';

  @override
  String get fcmGetToken => 'Obtenir le token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM copié dans le presse-papiers (token complet dans logcat)';

  @override
  String get fcmTokenFailed => 'Échec de l\'obtention du token FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase non configuré — ajoutez app/google-services.json';

  @override
  String get fcmRequestPermission => 'Demander l\'autorisation de notification';

  @override
  String get notifPermissionGranted => 'Autorisation de notification accordée';

  @override
  String get notifPermissionDenied => 'Autorisation de notification refusée';

  @override
  String get notifPermissionNotNeeded => 'Inutile avant Android 13';

  @override
  String get adAttribution => 'Annonce';

  @override
  String get testAdLoading => 'Chargement de l\'annonce…';

  @override
  String get testAdLoadFailed => 'Échec du chargement de l\'annonce';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Récompense obtenue : $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
