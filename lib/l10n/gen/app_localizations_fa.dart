// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get splashLoading => 'در حال بارگذاری ...';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageSubtitle => 'زبان خود را انتخاب کنید';

  @override
  String get languageLoading => 'در حال بارگیری داده‌های زبان…';

  @override
  String get languageApplying => 'در حال اعمال زبان…';

  @override
  String get languageApplied => 'تغییرات اعمال شد!';

  @override
  String get onboarding1Title => 'خوش آمدید';

  @override
  String get onboarding1Desc =>
      'نگاهی سریع به کارهایی که با این برنامه می‌توانید انجام دهید.';

  @override
  String get onboarding2Title => 'همه‌چیز در یک جا';

  @override
  String get onboarding2Desc =>
      'آنچه را نیاز دارید سریع پیدا کنید و از همان جایی که بودید ادامه دهید.';

  @override
  String get onboardingTitle => 'چه بازی‌هایی انجام می‌دهید؟';

  @override
  String get onboardingSubtitle => 'برای ادامه حداقل یکی را انتخاب کنید';

  @override
  String get btnContinue => 'ادامه';

  @override
  String get btnNext => 'بعدی';

  @override
  String get btnDone => 'انجام شد';

  @override
  String get startTitle => 'همه‌چیز آماده است!';

  @override
  String get startSubtitle => 'برای شروع روی «بازی» ضربه بزنید.';

  @override
  String get btnPlay => 'بازی';

  @override
  String get homeAdTestTitle => 'آزمایش تبلیغات';

  @override
  String get homeAdTestSubtitle =>
      'برای بارگذاری و پیش‌نمایش هر قالب تبلیغ، یک دکمه را بزنید';

  @override
  String get homeSectionFullscreen => 'تبلیغات تمام‌صفحه';

  @override
  String get homeSectionInline => 'تبلیغات درون‌صفحه';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'بینابینی';

  @override
  String get adTypeRewarded => 'جایزه‌دار';

  @override
  String get adTypeRewardedInterstitial => 'بینابینی جایزه‌دار';

  @override
  String get adTypeAppOpen => 'بازکردن برنامه';

  @override
  String get adTypeBanner => 'بنری';

  @override
  String get adTypeNativeMedium => 'همسان (متوسط)';

  @override
  String get adTypeNativeHorizontal => 'همسان (افقی)';

  @override
  String get adTypeNativeVideo => 'همسان (ویدیویی)';

  @override
  String get btnCancel => 'لغو';

  @override
  String get cdBack => 'بازگشت';

  @override
  String get cdClose => 'بستن';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get cdSettings => 'تنظیمات';

  @override
  String get settingsTerms => 'شرایط استفاده';

  @override
  String get settingsPrivacyPolicy => 'سیاست حریم خصوصی';

  @override
  String get settingsRate => 'امتیاز به برنامه';

  @override
  String get settingsShare => 'اشتراک‌گذاری برنامه';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsFeedback => 'بازخورد';

  @override
  String get settingsPrivacyOptions => 'گزینه‌های حریم خصوصی';

  @override
  String settingsVersion(String arg1) {
    return 'نسخه $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 را ببینید: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'بازخورد - $arg1';
  }

  @override
  String get exitTitle => 'از برنامه خارج می‌شوید؟';

  @override
  String get exitMessage => 'مطمئنید می‌خواهید خارج شوید؟';

  @override
  String get btnExit => 'خروج';

  @override
  String get homeSectionConsent => 'آزمایش رضایت (UMP)';

  @override
  String get homeSectionFcm => 'آزمایش اعلان (FCM)';

  @override
  String get consentForceEea => 'اعمال اجباری منطقه EEA (فقط اشکال‌زدایی)';

  @override
  String get consentReset => 'بازنشانی رضایت';

  @override
  String get consentResetDone =>
      'رضایت بازنشانی شد — برای دیدن فرم دوباره دریافت کنید';

  @override
  String get consentGather => 'دریافت رضایت (نمایش فرم در صورت نیاز)';

  @override
  String consentGatherResult(String arg1) {
    return 'رضایت انجام شد — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'فرم گزینه‌های حریم خصوصی';

  @override
  String get fcmGetToken => 'دریافت توکن FCM';

  @override
  String get fcmTokenCopied =>
      'توکن FCM در کلیپ‌بورد کپی شد (توکن کامل در logcat)';

  @override
  String get fcmTokenFailed => 'دریافت توکن FCM ناموفق بود';

  @override
  String get fcmNotConfigured =>
      'Firebase پیکربندی نشده — app/google-services.json را اضافه کنید';

  @override
  String get fcmRequestPermission => 'درخواست مجوز اعلان';

  @override
  String get notifPermissionGranted => 'مجوز اعلان داده شد';

  @override
  String get notifPermissionDenied => 'مجوز اعلان رد شد';

  @override
  String get notifPermissionNotNeeded =>
      'برای پایین‌تر از Android 13 لازم نیست';

  @override
  String get adAttribution => 'تبلیغ';

  @override
  String get testAdLoading => 'در حال بارگذاری تبلیغ…';

  @override
  String get testAdLoadFailed => 'بارگذاری تبلیغ ناموفق بود';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'جایزه دریافت شد: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
