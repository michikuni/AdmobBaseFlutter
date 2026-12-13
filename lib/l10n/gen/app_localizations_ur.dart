// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get splashLoading => 'لوڈ ہو رہا ہے ...';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageSubtitle => 'اپنی زبان منتخب کریں';

  @override
  String get languageLoading => 'زبان کا ڈیٹا لوڈ ہو رہا ہے…';

  @override
  String get languageApplying => 'زبان لاگو کی جا رہی ہے…';

  @override
  String get languageApplied => 'تبدیلیاں لاگو ہو گئیں!';

  @override
  String get onboarding1Title => 'خوش آمدید';

  @override
  String get onboarding1Desc =>
      'ایک نظر میں جانیں کہ آپ ایپ سے کیا کچھ کر سکتے ہیں۔';

  @override
  String get onboarding2Title => 'سب کچھ ایک ہی جگہ';

  @override
  String get onboarding2Desc =>
      'جو چاہیے اسے جلدی تلاش کریں اور جہاں چھوڑا تھا وہیں سے جاری رکھیں۔';

  @override
  String get onboardingTitle => 'آپ کون سے گیمز کھیلتے ہیں؟';

  @override
  String get onboardingSubtitle => 'جاری رکھنے کے لیے کم از کم ایک منتخب کریں';

  @override
  String get btnContinue => 'جاری رکھیں';

  @override
  String get btnNext => 'اگلا';

  @override
  String get btnDone => 'ہو گیا';

  @override
  String get startTitle => 'سب کچھ تیار ہے!';

  @override
  String get startSubtitle => 'شروع کرنے کے لیے کھیلیں پر ٹیپ کریں۔';

  @override
  String get btnPlay => 'کھیلیں';

  @override
  String get homeAdTestTitle => 'اشتہار ٹیسٹنگ';

  @override
  String get homeAdTestSubtitle =>
      'ہر اشتہاری فارمیٹ لوڈ اور دیکھنے کے لیے بٹن دبائیں';

  @override
  String get homeSectionFullscreen => 'فل اسکرین اشتہارات';

  @override
  String get homeSectionInline => 'اِن لائن اشتہارات';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'انٹرسٹیشل';

  @override
  String get adTypeRewarded => 'ریوارڈڈ';

  @override
  String get adTypeRewardedInterstitial => 'ریوارڈڈ انٹرسٹیشل';

  @override
  String get adTypeAppOpen => 'ایپ اوپن';

  @override
  String get adTypeBanner => 'بینر';

  @override
  String get adTypeNativeMedium => 'نیٹو (درمیانہ)';

  @override
  String get adTypeNativeHorizontal => 'نیٹو (افقی)';

  @override
  String get adTypeNativeVideo => 'نیٹو (ویڈیو)';

  @override
  String get btnCancel => 'منسوخ کریں';

  @override
  String get cdBack => 'واپس';

  @override
  String get cdClose => 'بند کریں';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get cdSettings => 'ترتیبات';

  @override
  String get settingsTerms => 'شرائطِ استعمال';

  @override
  String get settingsPrivacyPolicy => 'پرائیویسی پالیسی';

  @override
  String get settingsRate => 'ایپ کو ریٹ کریں';

  @override
  String get settingsShare => 'ایپ شیئر کریں';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsFeedback => 'رائے';

  @override
  String get settingsPrivacyOptions => 'پرائیویسی آپشنز';

  @override
  String settingsVersion(String arg1) {
    return 'ورژن $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 دیکھیں: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'رائے - $arg1';
  }

  @override
  String get exitTitle => 'ایپ بند کریں؟';

  @override
  String get exitMessage => 'کیا آپ واقعی باہر نکلنا چاہتے ہیں؟';

  @override
  String get btnExit => 'باہر نکلیں';

  @override
  String get homeSectionConsent => 'رضامندی (UMP) ٹیسٹنگ';

  @override
  String get homeSectionFcm => 'پش (FCM) ٹیسٹنگ';

  @override
  String get consentForceEea => 'EEA خطہ زبردستی لاگو کریں (صرف ڈیبگ)';

  @override
  String get consentReset => 'رضامندی ری سیٹ کریں';

  @override
  String get consentResetDone =>
      'رضامندی ری سیٹ ہو گئی — فارم دیکھنے کے لیے دوبارہ حاصل کریں';

  @override
  String get consentGather => 'رضامندی حاصل کریں (ضرورت ہو تو فارم دکھائیں)';

  @override
  String consentGatherResult(String arg1) {
    return 'رضامندی مکمل — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'پرائیویسی آپشنز فارم';

  @override
  String get fcmGetToken => 'FCM ٹوکن حاصل کریں';

  @override
  String get fcmTokenCopied =>
      'FCM ٹوکن کلپ بورڈ پر کاپی ہو گیا (مکمل ٹوکن logcat میں)';

  @override
  String get fcmTokenFailed => 'FCM ٹوکن حاصل نہیں ہو سکا';

  @override
  String get fcmNotConfigured =>
      'Firebase کنفیگر نہیں — app/google-services.json شامل کریں';

  @override
  String get fcmRequestPermission => 'نوٹیفکیشن کی اجازت طلب کریں';

  @override
  String get notifPermissionGranted => 'نوٹیفکیشن کی اجازت مل گئی';

  @override
  String get notifPermissionDenied => 'نوٹیفکیشن کی اجازت مسترد ہو گئی';

  @override
  String get notifPermissionNotNeeded => 'Android 13 سے نیچے ضروری نہیں';

  @override
  String get adAttribution => 'اشتہار';

  @override
  String get testAdLoading => 'اشتہار لوڈ ہو رہا ہے…';

  @override
  String get testAdLoadFailed => 'اشتہار لوڈ نہیں ہو سکا';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'انعام ملا: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
