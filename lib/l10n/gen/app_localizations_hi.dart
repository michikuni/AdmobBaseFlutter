// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get splashLoading => 'लोड हो रहा है ...';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageSubtitle => 'अपनी भाषा चुनें';

  @override
  String get languageLoading => 'भाषा डेटा लोड हो रहा है…';

  @override
  String get languageApplying => 'भाषा लागू की जा रही है…';

  @override
  String get languageApplied => 'बदलाव लागू हो गए!';

  @override
  String get onboarding1Title => 'आपका स्वागत है';

  @override
  String get onboarding1Desc =>
      'एक नज़र में जानें कि आप ऐप से क्या-क्या कर सकते हैं।';

  @override
  String get onboarding2Title => 'सब कुछ एक ही जगह';

  @override
  String get onboarding2Desc =>
      'जो चाहिए उसे जल्दी ढूँढें और जहाँ छोड़ा था वहीं से शुरू करें।';

  @override
  String get onboardingTitle => 'आप कौन-से गेम खेलते हैं?';

  @override
  String get onboardingSubtitle => 'जारी रखने के लिए कम से कम एक चुनें';

  @override
  String get btnContinue => 'जारी रखें';

  @override
  String get btnNext => 'आगे';

  @override
  String get btnDone => 'हो गया';

  @override
  String get startTitle => 'सब तैयार है!';

  @override
  String get startSubtitle => 'शुरू करने के लिए खेलें पर टैप करें।';

  @override
  String get btnPlay => 'खेलें';

  @override
  String get homeAdTestTitle => 'विज्ञापन टेस्टिंग';

  @override
  String get homeAdTestSubtitle =>
      'हर विज्ञापन फ़ॉर्मैट लोड और प्रीव्यू करने के लिए बटन दबाएँ';

  @override
  String get homeSectionFullscreen => 'फ़ुलस्क्रीन विज्ञापन';

  @override
  String get homeSectionInline => 'इनलाइन विज्ञापन';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'इंटरस्टीशियल';

  @override
  String get adTypeRewarded => 'रिवॉर्डेड';

  @override
  String get adTypeRewardedInterstitial => 'रिवॉर्डेड इंटरस्टीशियल';

  @override
  String get adTypeAppOpen => 'ऐप ओपन';

  @override
  String get adTypeBanner => 'बैनर';

  @override
  String get adTypeNativeMedium => 'नेटिव (मीडियम)';

  @override
  String get adTypeNativeHorizontal => 'नेटिव (हॉरिज़ॉन्टल)';

  @override
  String get adTypeNativeVideo => 'नेटिव (वीडियो)';

  @override
  String get btnCancel => 'रद्द करें';

  @override
  String get cdBack => 'वापस';

  @override
  String get cdClose => 'बंद करें';

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String get cdSettings => 'सेटिंग';

  @override
  String get settingsTerms => 'सेवा की शर्तें';

  @override
  String get settingsPrivacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get settingsRate => 'ऐप को रेट करें';

  @override
  String get settingsShare => 'ऐप शेयर करें';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsFeedback => 'फ़ीडबैक';

  @override
  String get settingsPrivacyOptions => 'प्राइवेसी विकल्प';

  @override
  String settingsVersion(String arg1) {
    return 'वर्शन $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 देखें: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'फ़ीडबैक - $arg1';
  }

  @override
  String get exitTitle => 'ऐप बंद करें?';

  @override
  String get exitMessage => 'क्या आप वाकई बाहर निकलना चाहते हैं?';

  @override
  String get btnExit => 'बाहर निकलें';

  @override
  String get homeSectionConsent => 'सहमति (UMP) टेस्टिंग';

  @override
  String get homeSectionFcm => 'पुश (FCM) टेस्टिंग';

  @override
  String get consentForceEea => 'EEA क्षेत्र फ़ोर्स करें (सिर्फ़ डीबग)';

  @override
  String get consentReset => 'सहमति रीसेट करें';

  @override
  String get consentResetDone =>
      'सहमति रीसेट — फ़ॉर्म देखने के लिए दोबारा माँगें';

  @override
  String get consentGather => 'सहमति लें (ज़रूरत हो तो फ़ॉर्म दिखाएँ)';

  @override
  String consentGatherResult(String arg1) {
    return 'सहमति पूरी — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'प्राइवेसी विकल्प फ़ॉर्म';

  @override
  String get fcmGetToken => 'FCM टोकन लें';

  @override
  String get fcmTokenCopied =>
      'FCM टोकन क्लिपबोर्ड में कॉपी हुआ (पूरा टोकन logcat में)';

  @override
  String get fcmTokenFailed => 'FCM टोकन नहीं मिला';

  @override
  String get fcmNotConfigured =>
      'Firebase सेट नहीं है — app/google-services.json जोड़ें';

  @override
  String get fcmRequestPermission => 'नोटिफ़िकेशन अनुमति माँगें';

  @override
  String get notifPermissionGranted => 'नोटिफ़िकेशन अनुमति मिली';

  @override
  String get notifPermissionDenied => 'नोटिफ़िकेशन अनुमति नहीं मिली';

  @override
  String get notifPermissionNotNeeded => 'Android 13 से नीचे ज़रूरी नहीं';

  @override
  String get adAttribution => 'विज्ञापन';

  @override
  String get testAdLoading => 'विज्ञापन लोड हो रहा है…';

  @override
  String get testAdLoadFailed => 'विज्ञापन लोड नहीं हुआ';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'इनाम मिला: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
