// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get splashLoading => 'جارٍ التحميل ...';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageSubtitle => 'اختر لغتك';

  @override
  String get languageLoading => 'جارٍ تحميل بيانات اللغة…';

  @override
  String get languageApplying => 'جارٍ تطبيق اللغة…';

  @override
  String get languageApplied => 'تم تطبيق التغييرات!';

  @override
  String get onboarding1Title => 'مرحبًا بك';

  @override
  String get onboarding1Desc => 'نظرة سريعة على ما يمكنك فعله في التطبيق.';

  @override
  String get onboarding2Title => 'كل شيء في مكان واحد';

  @override
  String get onboarding2Desc => 'اعثر بسرعة على ما تحتاجه وتابع من حيث توقفت.';

  @override
  String get onboardingTitle => 'ما الألعاب التي تلعبها؟';

  @override
  String get onboardingSubtitle => 'اختر واحدة على الأقل للمتابعة';

  @override
  String get btnContinue => 'متابعة';

  @override
  String get btnNext => 'التالي';

  @override
  String get btnDone => 'تم';

  @override
  String get startTitle => 'كل شيء جاهز!';

  @override
  String get startSubtitle => 'اضغط على «العب» للبدء.';

  @override
  String get btnPlay => 'العب';

  @override
  String get homeAdTestTitle => 'اختبار الإعلانات';

  @override
  String get homeAdTestSubtitle => 'اضغط زرًا لتحميل ومعاينة كل صيغة إعلان';

  @override
  String get homeSectionFullscreen => 'إعلانات بملء الشاشة';

  @override
  String get homeSectionInline => 'إعلانات مضمّنة';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'بيني';

  @override
  String get adTypeRewarded => 'بمكافأة';

  @override
  String get adTypeRewardedInterstitial => 'بيني بمكافأة';

  @override
  String get adTypeAppOpen => 'عند فتح التطبيق';

  @override
  String get adTypeBanner => 'بانر';

  @override
  String get adTypeNativeMedium => 'مدمج (متوسط)';

  @override
  String get adTypeNativeHorizontal => 'مدمج (أفقي)';

  @override
  String get adTypeNativeVideo => 'مدمج (فيديو)';

  @override
  String get btnCancel => 'إلغاء';

  @override
  String get cdBack => 'رجوع';

  @override
  String get cdClose => 'إغلاق';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get cdSettings => 'الإعدادات';

  @override
  String get settingsTerms => 'شروط الخدمة';

  @override
  String get settingsPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get settingsRate => 'قيّم التطبيق';

  @override
  String get settingsShare => 'شارك التطبيق';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsFeedback => 'ملاحظات';

  @override
  String get settingsPrivacyOptions => 'خيارات الخصوصية';

  @override
  String settingsVersion(String arg1) {
    return 'الإصدار $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'جرّب $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'ملاحظات - $arg1';
  }

  @override
  String get exitTitle => 'إغلاق التطبيق؟';

  @override
  String get exitMessage => 'هل تريد بالتأكيد الخروج؟';

  @override
  String get btnExit => 'خروج';

  @override
  String get homeSectionConsent => 'اختبار الموافقة (UMP)';

  @override
  String get homeSectionFcm => 'اختبار الإشعارات (FCM)';

  @override
  String get consentForceEea => 'فرض منطقة EEA (تصحيح فقط)';

  @override
  String get consentReset => 'إعادة تعيين الموافقة';

  @override
  String get consentResetDone =>
      'تمت إعادة تعيين الموافقة — اجمعها مجددًا لعرض النموذج';

  @override
  String get consentGather => 'جمع الموافقة (عرض النموذج إذا لزم)';

  @override
  String consentGatherResult(String arg1) {
    return 'اكتملت الموافقة — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'نموذج خيارات الخصوصية';

  @override
  String get fcmGetToken => 'الحصول على رمز FCM';

  @override
  String get fcmTokenCopied =>
      'تم نسخ رمز FCM إلى الحافظة (الرمز الكامل في logcat)';

  @override
  String get fcmTokenFailed => 'تعذّر الحصول على رمز FCM';

  @override
  String get fcmNotConfigured =>
      'لم يتم إعداد Firebase — أضف app/google-services.json';

  @override
  String get fcmRequestPermission => 'طلب إذن الإشعارات';

  @override
  String get notifPermissionGranted => 'تم منح إذن الإشعارات';

  @override
  String get notifPermissionDenied => 'تم رفض إذن الإشعارات';

  @override
  String get notifPermissionNotNeeded => 'غير مطلوب في ما دون Android 13';

  @override
  String get adAttribution => 'إعلان';

  @override
  String get testAdLoading => 'جارٍ تحميل الإعلان…';

  @override
  String get testAdLoadFailed => 'تعذّر تحميل الإعلان';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'المكافأة المكتسبة: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
