// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get splashLoading => 'Naglo-load ...';

  @override
  String get languageTitle => 'Wika';

  @override
  String get languageSubtitle => 'Piliin ang iyong wika';

  @override
  String get languageLoading => 'Nilo-load ang data ng wika…';

  @override
  String get languageApplying => 'Inilalapat ang wika…';

  @override
  String get languageApplied => 'Nailapat na ang mga pagbabago!';

  @override
  String get onboarding1Title => 'Maligayang pagdating';

  @override
  String get onboarding1Desc => 'Mabilis na silip sa mga magagawa mo sa app.';

  @override
  String get onboarding2Title => 'Lahat sa iisang lugar';

  @override
  String get onboarding2Desc =>
      'Mabilis na hanapin ang kailangan mo at ituloy kung saan ka huminto.';

  @override
  String get onboardingTitle => 'Anong mga laro ang nilalaro mo?';

  @override
  String get onboardingSubtitle => 'Pumili ng kahit isa para magpatuloy';

  @override
  String get btnContinue => 'Magpatuloy';

  @override
  String get btnNext => 'Susunod';

  @override
  String get btnDone => 'Tapos na';

  @override
  String get startTitle => 'Handa ka na!';

  @override
  String get startSubtitle => 'I-tap ang Maglaro para magsimula.';

  @override
  String get btnPlay => 'Maglaro';

  @override
  String get homeAdTestTitle => 'Pagsubok ng Ad';

  @override
  String get homeAdTestSubtitle =>
      'I-tap ang isang button para i-load at i-preview ang bawat format ng ad';

  @override
  String get homeSectionFullscreen => 'Mga fullscreen na ad';

  @override
  String get homeSectionInline => 'Mga inline na ad';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Rewarded';

  @override
  String get adTypeRewardedInterstitial => 'Rewarded Interstitial';

  @override
  String get adTypeAppOpen => 'App Open';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (Medium)';

  @override
  String get adTypeNativeHorizontal => 'Native (Horizontal)';

  @override
  String get adTypeNativeVideo => 'Native (Video)';

  @override
  String get btnCancel => 'Kanselahin';

  @override
  String get cdBack => 'Bumalik';

  @override
  String get cdClose => 'Isara';

  @override
  String get settingsTitle => 'Mga Setting';

  @override
  String get cdSettings => 'Mga Setting';

  @override
  String get settingsTerms => 'Mga Tuntunin ng Serbisyo';

  @override
  String get settingsPrivacyPolicy => 'Patakaran sa Privacy';

  @override
  String get settingsRate => 'I-rate ang App';

  @override
  String get settingsShare => 'Ibahagi ang App';

  @override
  String get settingsLanguage => 'Wika';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Mga Opsyon sa Privacy';

  @override
  String settingsVersion(String arg1) {
    return 'Bersyon $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Tingnan ang $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'Lumabas sa app?';

  @override
  String get exitMessage => 'Sigurado kang gusto mong lumabas?';

  @override
  String get btnExit => 'Lumabas';

  @override
  String get homeSectionConsent => 'Pagsubok ng consent (UMP)';

  @override
  String get homeSectionFcm => 'Pagsubok ng push (FCM)';

  @override
  String get consentForceEea => 'Piliting EEA na heograpiya (debug lang)';

  @override
  String get consentReset => 'I-reset ang consent';

  @override
  String get consentResetDone =>
      'Na-reset ang consent — kunin ulit para makita ang form';

  @override
  String get consentGather =>
      'Kunin ang consent (ipakita ang form kung kailangan)';

  @override
  String consentGatherResult(String arg1) {
    return 'Tapos na ang consent — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Form ng mga opsyon sa privacy';

  @override
  String get fcmGetToken => 'Kunin ang FCM token';

  @override
  String get fcmTokenCopied =>
      'Nakopya ang FCM token sa clipboard (buong token nasa logcat)';

  @override
  String get fcmTokenFailed => 'Hindi makuha ang FCM token';

  @override
  String get fcmNotConfigured =>
      'Hindi naka-configure ang Firebase — idagdag ang app/google-services.json';

  @override
  String get fcmRequestPermission => 'Humiling ng pahintulot sa notification';

  @override
  String get notifPermissionGranted =>
      'Ibinigay ang pahintulot sa notification';

  @override
  String get notifPermissionDenied =>
      'Tinanggihan ang pahintulot sa notification';

  @override
  String get notifPermissionNotNeeded =>
      'Hindi kailangan sa mas mababa sa Android 13';

  @override
  String get adAttribution => 'Ad';

  @override
  String get testAdLoading => 'Naglo-load ng ad…';

  @override
  String get testAdLoadFailed => 'Hindi ma-load ang ad';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Nakuha ang reward: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
