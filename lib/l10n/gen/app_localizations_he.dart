// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get splashLoading => 'טוען ...';

  @override
  String get languageTitle => 'שפה';

  @override
  String get languageSubtitle => 'בחר את השפה שלך';

  @override
  String get languageLoading => 'טוען נתוני שפה…';

  @override
  String get languageApplying => 'מחיל את השפה…';

  @override
  String get languageApplied => 'השינויים הוחלו!';

  @override
  String get onboarding1Title => 'ברוכים הבאים';

  @override
  String get onboarding1Desc => 'מבט מהיר על מה שאפשר לעשות באפליקציה.';

  @override
  String get onboarding2Title => 'הכול במקום אחד';

  @override
  String get onboarding2Desc =>
      'מצאו מהר את מה שאתם צריכים והמשיכו מהמקום שבו עצרתם.';

  @override
  String get onboardingTitle => 'באילו משחקים אתה משחק?';

  @override
  String get onboardingSubtitle => 'בחר לפחות אחד כדי להמשיך';

  @override
  String get btnContinue => 'המשך';

  @override
  String get btnNext => 'הבא';

  @override
  String get btnDone => 'סיום';

  @override
  String get startTitle => 'הכול מוכן!';

  @override
  String get startSubtitle => 'הקישו על \"שחק\" כדי להתחיל.';

  @override
  String get btnPlay => 'שחק';

  @override
  String get homeAdTestTitle => 'בדיקת מודעות';

  @override
  String get homeAdTestSubtitle =>
      'הקש על כפתור לטעינה ותצוגה של כל פורמט מודעה';

  @override
  String get homeSectionFullscreen => 'מודעות מסך מלא';

  @override
  String get homeSectionInline => 'מודעות מוטמעות';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'ביניים';

  @override
  String get adTypeRewarded => 'מתגמלת';

  @override
  String get adTypeRewardedInterstitial => 'ביניים מתגמלת';

  @override
  String get adTypeAppOpen => 'פתיחת אפליקציה';

  @override
  String get adTypeBanner => 'באנר';

  @override
  String get adTypeNativeMedium => 'מותאמת (בינונית)';

  @override
  String get adTypeNativeHorizontal => 'מותאמת (אופקית)';

  @override
  String get adTypeNativeVideo => 'מותאמת (וידאו)';

  @override
  String get btnCancel => 'ביטול';

  @override
  String get cdBack => 'חזרה';

  @override
  String get cdClose => 'סגירה';

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String get cdSettings => 'הגדרות';

  @override
  String get settingsTerms => 'תנאי שימוש';

  @override
  String get settingsPrivacyPolicy => 'מדיניות פרטיות';

  @override
  String get settingsRate => 'דרג את האפליקציה';

  @override
  String get settingsShare => 'שתף את האפליקציה';

  @override
  String get settingsLanguage => 'שפה';

  @override
  String get settingsFeedback => 'משוב';

  @override
  String get settingsPrivacyOptions => 'אפשרויות פרטיות';

  @override
  String settingsVersion(String arg1) {
    return 'גרסה $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'כדאי לנסות את $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'משוב - $arg1';
  }

  @override
  String get exitTitle => 'לצאת מהאפליקציה?';

  @override
  String get exitMessage => 'בטוח שברצונך לצאת?';

  @override
  String get btnExit => 'יציאה';

  @override
  String get homeSectionConsent => 'בדיקת הסכמה (UMP)';

  @override
  String get homeSectionFcm => 'בדיקת התראות (FCM)';

  @override
  String get consentForceEea => 'אילוץ אזור EEA (דיבאג בלבד)';

  @override
  String get consentReset => 'איפוס הסכמה';

  @override
  String get consentResetDone => 'ההסכמה אופסה — אסוף שוב כדי לראות את הטופס';

  @override
  String get consentGather => 'איסוף הסכמה (הצגת טופס במידת הצורך)';

  @override
  String consentGatherResult(String arg1) {
    return 'ההסכמה הושלמה — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'טופס אפשרויות פרטיות';

  @override
  String get fcmGetToken => 'קבל אסימון FCM';

  @override
  String get fcmTokenCopied => 'אסימון FCM הועתק ללוח (האסימון המלא ב-logcat)';

  @override
  String get fcmTokenFailed => 'קבלת אסימון FCM נכשלה';

  @override
  String get fcmNotConfigured =>
      'Firebase לא מוגדר — הוסף את app/google-services.json';

  @override
  String get fcmRequestPermission => 'בקש הרשאת התראות';

  @override
  String get notifPermissionGranted => 'הרשאת ההתראות אושרה';

  @override
  String get notifPermissionDenied => 'הרשאת ההתראות נדחתה';

  @override
  String get notifPermissionNotNeeded => 'לא נדרש מתחת ל-Android 13';

  @override
  String get adAttribution => 'מודעה';

  @override
  String get testAdLoading => 'טוען מודעה…';

  @override
  String get testAdLoadFailed => 'טעינת המודעה נכשלה';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'התקבל תגמול: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
