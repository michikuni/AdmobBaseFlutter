// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get splashLoading => 'Se încarcă ...';

  @override
  String get languageTitle => 'Limbă';

  @override
  String get languageSubtitle => 'Alege limba';

  @override
  String get languageLoading => 'Se încarcă datele de limbă…';

  @override
  String get languageApplying => 'Se aplică limba…';

  @override
  String get languageApplied => 'Modificări aplicate!';

  @override
  String get onboarding1Title => 'Bun venit';

  @override
  String get onboarding1Desc =>
      'O privire rapidă asupra a ceea ce poți face cu aplicația.';

  @override
  String get onboarding2Title => 'Totul într-un singur loc';

  @override
  String get onboarding2Desc =>
      'Găsește rapid ce ai nevoie și continuă de unde ai rămas.';

  @override
  String get onboardingTitle => 'Ce jocuri joci?';

  @override
  String get onboardingSubtitle => 'Alege cel puțin unul pentru a continua';

  @override
  String get btnContinue => 'Continuă';

  @override
  String get btnNext => 'Înainte';

  @override
  String get btnDone => 'Gata';

  @override
  String get startTitle => 'Totul este gata!';

  @override
  String get startSubtitle => 'Atinge Joacă pentru a începe.';

  @override
  String get btnPlay => 'Joacă';

  @override
  String get homeAdTestTitle => 'Testare reclame';

  @override
  String get homeAdTestSubtitle =>
      'Atinge un buton pentru a încărca și previzualiza fiecare format de reclamă';

  @override
  String get homeSectionFullscreen => 'Reclame pe ecran complet';

  @override
  String get homeSectionInline => 'Reclame încorporate';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstițial';

  @override
  String get adTypeRewarded => 'Cu recompensă';

  @override
  String get adTypeRewardedInterstitial => 'Interstițial cu recompensă';

  @override
  String get adTypeAppOpen => 'La deschiderea aplicației';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Nativ (mediu)';

  @override
  String get adTypeNativeHorizontal => 'Nativ (orizontal)';

  @override
  String get adTypeNativeVideo => 'Nativ (video)';

  @override
  String get btnCancel => 'Anulează';

  @override
  String get cdBack => 'Înapoi';

  @override
  String get cdClose => 'Închide';

  @override
  String get settingsTitle => 'Setări';

  @override
  String get cdSettings => 'Setări';

  @override
  String get settingsTerms => 'Termeni și condiții';

  @override
  String get settingsPrivacyPolicy => 'Politica de confidențialitate';

  @override
  String get settingsRate => 'Evaluează aplicația';

  @override
  String get settingsShare => 'Distribuie aplicația';

  @override
  String get settingsLanguage => 'Limbă';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Opțiuni de confidențialitate';

  @override
  String settingsVersion(String arg1) {
    return 'Versiunea $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Vezi $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'Închizi aplicația?';

  @override
  String get exitMessage => 'Sigur vrei să ieși?';

  @override
  String get btnExit => 'Ieși';

  @override
  String get homeSectionConsent => 'Testare consimțământ (UMP)';

  @override
  String get homeSectionFcm => 'Testare push (FCM)';

  @override
  String get consentForceEea => 'Forțează regiunea SEE (doar debug)';

  @override
  String get consentReset => 'Resetează consimțământul';

  @override
  String get consentResetDone =>
      'Consimțământ resetat — solicită din nou pentru a vedea formularul';

  @override
  String get consentGather =>
      'Solicită consimțământul (afișează formularul dacă e necesar)';

  @override
  String consentGatherResult(String arg1) {
    return 'Consimțământ finalizat — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formular opțiuni de confidențialitate';

  @override
  String get fcmGetToken => 'Obține token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM copiat în clipboard (tokenul complet în logcat)';

  @override
  String get fcmTokenFailed => 'Nu s-a putut obține tokenul FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase neconfigurat — adaugă app/google-services.json';

  @override
  String get fcmRequestPermission => 'Solicită permisiunea pentru notificări';

  @override
  String get notifPermissionGranted => 'Permisiune pentru notificări acordată';

  @override
  String get notifPermissionDenied => 'Permisiune pentru notificări refuzată';

  @override
  String get notifPermissionNotNeeded => 'Nu e necesar sub Android 13';

  @override
  String get adAttribution => 'Anunț';

  @override
  String get testAdLoading => 'Se încarcă reclama…';

  @override
  String get testAdLoadFailed => 'Reclama nu s-a încărcat';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Recompensă primită: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
