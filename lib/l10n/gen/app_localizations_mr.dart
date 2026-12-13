// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get splashLoading => 'लोड होत आहे ...';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageSubtitle => 'तुमची भाषा निवडा';

  @override
  String get languageLoading => 'भाषा डेटा लोड होत आहे…';

  @override
  String get languageApplying => 'भाषा लागू केली जात आहे…';

  @override
  String get languageApplied => 'बदल लागू झाले!';

  @override
  String get onboarding1Title => 'स्वागत आहे';

  @override
  String get onboarding1Desc => 'अ‍ॅपमध्ये तुम्ही काय करू शकता याची झटपट ओळख.';

  @override
  String get onboarding2Title => 'सर्व काही एकाच ठिकाणी';

  @override
  String get onboarding2Desc =>
      'हवे ते पटकन शोधा आणि जिथे थांबला होता तिथून पुढे सुरू करा.';

  @override
  String get onboardingTitle => 'तुम्ही कोणते गेम खेळता?';

  @override
  String get onboardingSubtitle => 'पुढे जाण्यासाठी किमान एक निवडा';

  @override
  String get btnContinue => 'पुढे जा';

  @override
  String get btnNext => 'पुढे';

  @override
  String get btnDone => 'पूर्ण';

  @override
  String get startTitle => 'सर्व तयार आहे!';

  @override
  String get startSubtitle => 'सुरू करण्यासाठी खेळा वर टॅप करा.';

  @override
  String get btnPlay => 'खेळा';

  @override
  String get homeAdTestTitle => 'जाहिरात चाचणी';

  @override
  String get homeAdTestSubtitle =>
      'प्रत्येक जाहिरात फॉरमॅट लोड करून पाहण्यासाठी बटण टॅप करा';

  @override
  String get homeSectionFullscreen => 'फुलस्क्रीन जाहिराती';

  @override
  String get homeSectionInline => 'इनलाइन जाहिराती';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'इंटरस्टिशियल';

  @override
  String get adTypeRewarded => 'रिवॉर्डेड';

  @override
  String get adTypeRewardedInterstitial => 'रिवॉर्डेड इंटरस्टिशियल';

  @override
  String get adTypeAppOpen => 'अ‍ॅप ओपन';

  @override
  String get adTypeBanner => 'बॅनर';

  @override
  String get adTypeNativeMedium => 'नेटिव्ह (मध्यम)';

  @override
  String get adTypeNativeHorizontal => 'नेटिव्ह (आडवे)';

  @override
  String get adTypeNativeVideo => 'नेटिव्ह (व्हिडिओ)';

  @override
  String get btnCancel => 'रद्द करा';

  @override
  String get cdBack => 'मागे';

  @override
  String get cdClose => 'बंद करा';

  @override
  String get settingsTitle => 'सेटिंग्ज';

  @override
  String get cdSettings => 'सेटिंग्ज';

  @override
  String get settingsTerms => 'सेवा अटी';

  @override
  String get settingsPrivacyPolicy => 'गोपनीयता धोरण';

  @override
  String get settingsRate => 'अ‍ॅपला रेट करा';

  @override
  String get settingsShare => 'अ‍ॅप शेअर करा';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsFeedback => 'अभिप्राय';

  @override
  String get settingsPrivacyOptions => 'गोपनीयता पर्याय';

  @override
  String settingsVersion(String arg1) {
    return 'आवृत्ती $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 पहा: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'अभिप्राय - $arg1';
  }

  @override
  String get exitTitle => 'अ‍ॅपमधून बाहेर पडायचे?';

  @override
  String get exitMessage => 'तुम्हाला नक्की बाहेर पडायचे आहे?';

  @override
  String get btnExit => 'बाहेर पडा';

  @override
  String get homeSectionConsent => 'संमती (UMP) चाचणी';

  @override
  String get homeSectionFcm => 'पुश (FCM) चाचणी';

  @override
  String get consentForceEea => 'EEA भौगोलिक क्षेत्र सक्तीने लावा (फक्त डीबग)';

  @override
  String get consentReset => 'संमती रीसेट करा';

  @override
  String get consentResetDone =>
      'संमती रीसेट झाली — फॉर्म पाहण्यासाठी पुन्हा घ्या';

  @override
  String get consentGather => 'संमती घ्या (गरज असल्यास फॉर्म दाखवा)';

  @override
  String consentGatherResult(String arg1) {
    return 'संमती पूर्ण — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'गोपनीयता पर्याय फॉर्म';

  @override
  String get fcmGetToken => 'FCM टोकन मिळवा';

  @override
  String get fcmTokenCopied =>
      'FCM टोकन क्लिपबोर्डवर कॉपी झाले (पूर्ण टोकन logcat मध्ये)';

  @override
  String get fcmTokenFailed => 'FCM टोकन मिळवता आले नाही';

  @override
  String get fcmNotConfigured =>
      'Firebase कॉन्फिगर केलेले नाही — app/google-services.json जोडा';

  @override
  String get fcmRequestPermission => 'सूचना परवानगी मागा';

  @override
  String get notifPermissionGranted => 'सूचना परवानगी मिळाली';

  @override
  String get notifPermissionDenied => 'सूचना परवानगी नाकारली';

  @override
  String get notifPermissionNotNeeded => 'Android 13 च्या खाली गरज नाही';

  @override
  String get adAttribution => 'जाहिरात';

  @override
  String get testAdLoading => 'जाहिरात लोड होत आहे…';

  @override
  String get testAdLoadFailed => 'जाहिरात लोड होऊ शकली नाही';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'बक्षीस मिळाले: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
