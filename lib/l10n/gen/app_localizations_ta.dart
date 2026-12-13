// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get splashLoading => 'ஏற்றுகிறது ...';

  @override
  String get languageTitle => 'மொழி';

  @override
  String get languageSubtitle => 'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get languageLoading => 'மொழித் தரவு ஏற்றப்படுகிறது…';

  @override
  String get languageApplying => 'மொழி பயன்படுத்தப்படுகிறது…';

  @override
  String get languageApplied => 'மாற்றங்கள் பயன்படுத்தப்பட்டன!';

  @override
  String get onboarding1Title => 'வரவேற்கிறோம்';

  @override
  String get onboarding1Desc =>
      'இந்த ஆப்பில் நீங்கள் என்ன செய்யலாம் என்பதற்கான ஒரு சிறு பார்வை.';

  @override
  String get onboarding2Title => 'அனைத்தும் ஒரே இடத்தில்';

  @override
  String get onboarding2Desc =>
      'தேவையானதை விரைவாகக் கண்டறிந்து, நிறுத்திய இடத்திலிருந்தே தொடருங்கள்.';

  @override
  String get onboardingTitle => 'நீங்கள் என்ன கேம்கள் விளையாடுவீர்கள்?';

  @override
  String get onboardingSubtitle => 'தொடர குறைந்தது ஒன்றைத் தேர்வுசெய்யவும்';

  @override
  String get btnContinue => 'தொடரவும்';

  @override
  String get btnNext => 'அடுத்து';

  @override
  String get btnDone => 'முடிந்தது';

  @override
  String get startTitle => 'எல்லாம் தயார்!';

  @override
  String get startSubtitle => 'தொடங்க விளையாடு என்பதைத் தட்டவும்.';

  @override
  String get btnPlay => 'விளையாடு';

  @override
  String get homeAdTestTitle => 'விளம்பர சோதனை';

  @override
  String get homeAdTestSubtitle =>
      'ஒவ்வொரு விளம்பர வடிவத்தையும் ஏற்றி முன்னோட்டமிடப் பட்டனைத் தட்டவும்';

  @override
  String get homeSectionFullscreen => 'முழுத்திரை விளம்பரங்கள்';

  @override
  String get homeSectionInline => 'இன்லைன் விளம்பரங்கள்';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'இடைச்செருகல்';

  @override
  String get adTypeRewarded => 'வெகுமதி';

  @override
  String get adTypeRewardedInterstitial => 'வெகுமதி இடைச்செருகல்';

  @override
  String get adTypeAppOpen => 'ஆப் ஓபன்';

  @override
  String get adTypeBanner => 'பேனர்';

  @override
  String get adTypeNativeMedium => 'நேட்டிவ் (மீடியம்)';

  @override
  String get adTypeNativeHorizontal => 'நேட்டிவ் (கிடைமட்டம்)';

  @override
  String get adTypeNativeVideo => 'நேட்டிவ் (வீடியோ)';

  @override
  String get btnCancel => 'ரத்துசெய்';

  @override
  String get cdBack => 'பின்';

  @override
  String get cdClose => 'மூடு';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get cdSettings => 'அமைப்புகள்';

  @override
  String get settingsTerms => 'சேவை விதிமுறைகள்';

  @override
  String get settingsPrivacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get settingsRate => 'ஆப்பை மதிப்பிடுங்கள்';

  @override
  String get settingsShare => 'ஆப்பைப் பகிருங்கள்';

  @override
  String get settingsLanguage => 'மொழி';

  @override
  String get settingsFeedback => 'கருத்து';

  @override
  String get settingsPrivacyOptions => 'தனியுரிமை விருப்பங்கள்';

  @override
  String settingsVersion(String arg1) {
    return 'பதிப்பு $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 பாருங்கள்: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'கருத்து - $arg1';
  }

  @override
  String get exitTitle => 'ஆப்பை மூடவா?';

  @override
  String get exitMessage => 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get btnExit => 'வெளியேறு';

  @override
  String get homeSectionConsent => 'ஒப்புதல் (UMP) சோதனை';

  @override
  String get homeSectionFcm => 'புஷ் (FCM) சோதனை';

  @override
  String get consentForceEea => 'EEA பகுதியைக் கட்டாயப்படுத்து (டீபக் மட்டும்)';

  @override
  String get consentReset => 'ஒப்புதலை மீட்டமை';

  @override
  String get consentResetDone =>
      'ஒப்புதல் மீட்டமைக்கப்பட்டது — படிவத்தைப் பார்க்க மீண்டும் பெறவும்';

  @override
  String get consentGather => 'ஒப்புதலைப் பெறு (தேவைப்பட்டால் படிவம் காட்டு)';

  @override
  String consentGatherResult(String arg1) {
    return 'ஒப்புதல் முடிந்தது — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'தனியுரிமை விருப்பப் படிவம்';

  @override
  String get fcmGetToken => 'FCM டோக்கனைப் பெறு';

  @override
  String get fcmTokenCopied =>
      'FCM டோக்கன் கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது (முழு டோக்கன் logcat-இல்)';

  @override
  String get fcmTokenFailed => 'FCM டோக்கனைப் பெற முடியவில்லை';

  @override
  String get fcmNotConfigured =>
      'Firebase கட்டமைக்கப்படவில்லை — app/google-services.json சேர்க்கவும்';

  @override
  String get fcmRequestPermission => 'அறிவிப்பு அனுமதியைக் கோரு';

  @override
  String get notifPermissionGranted => 'அறிவிப்பு அனுமதி வழங்கப்பட்டது';

  @override
  String get notifPermissionDenied => 'அறிவிப்பு அனுமதி மறுக்கப்பட்டது';

  @override
  String get notifPermissionNotNeeded => 'Android 13-க்குக் கீழே தேவையில்லை';

  @override
  String get adAttribution => 'விளம்பரம்';

  @override
  String get testAdLoading => 'விளம்பரம் ஏற்றப்படுகிறது…';

  @override
  String get testAdLoadFailed => 'விளம்பரத்தை ஏற்ற முடியவில்லை';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'வெகுமதி கிடைத்தது: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
