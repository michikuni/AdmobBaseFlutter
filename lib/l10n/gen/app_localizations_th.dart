// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get splashLoading => 'กำลังโหลด...';

  @override
  String get languageTitle => 'ภาษา';

  @override
  String get languageSubtitle => 'เลือกภาษาของคุณ';

  @override
  String get languageLoading => 'กำลังโหลดข้อมูลภาษา…';

  @override
  String get languageApplying => 'กำลังใช้ภาษา…';

  @override
  String get languageApplied => 'ใช้การเปลี่ยนแปลงแล้ว!';

  @override
  String get onboarding1Title => 'ยินดีต้อนรับ';

  @override
  String get onboarding1Desc => 'ดูคร่าว ๆ ว่าคุณทำอะไรกับแอปนี้ได้บ้าง';

  @override
  String get onboarding2Title => 'ทุกอย่างในที่เดียว';

  @override
  String get onboarding2Desc =>
      'ค้นหาสิ่งที่ต้องการได้รวดเร็วและทำต่อจากจุดเดิมได้ทันที';

  @override
  String get onboardingTitle => 'คุณเล่นเกมอะไรบ้าง';

  @override
  String get onboardingSubtitle => 'เลือกอย่างน้อยหนึ่งรายการเพื่อไปต่อ';

  @override
  String get btnContinue => 'ไปต่อ';

  @override
  String get btnNext => 'ถัดไป';

  @override
  String get btnDone => 'เสร็จสิ้น';

  @override
  String get startTitle => 'พร้อมแล้ว!';

  @override
  String get startSubtitle => 'แตะ เล่น เพื่อเริ่มต้น';

  @override
  String get btnPlay => 'เล่น';

  @override
  String get homeAdTestTitle => 'ทดสอบโฆษณา';

  @override
  String get homeAdTestSubtitle =>
      'แตะปุ่มเพื่อโหลดและดูตัวอย่างโฆษณาแต่ละรูปแบบ';

  @override
  String get homeSectionFullscreen => 'โฆษณาเต็มหน้าจอ';

  @override
  String get homeSectionInline => 'โฆษณาในหน้า';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'อินเตอร์สติเชียล';

  @override
  String get adTypeRewarded => 'โฆษณาที่มีการให้รางวัล';

  @override
  String get adTypeRewardedInterstitial => 'อินเตอร์สติเชียลที่มีการให้รางวัล';

  @override
  String get adTypeAppOpen => 'โฆษณาเปิดแอป';

  @override
  String get adTypeBanner => 'แบนเนอร์';

  @override
  String get adTypeNativeMedium => 'เนทีฟ (ขนาดกลาง)';

  @override
  String get adTypeNativeHorizontal => 'เนทีฟ (แนวนอน)';

  @override
  String get adTypeNativeVideo => 'เนทีฟ (วิดีโอ)';

  @override
  String get btnCancel => 'ยกเลิก';

  @override
  String get cdBack => 'กลับ';

  @override
  String get cdClose => 'ปิด';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get cdSettings => 'การตั้งค่า';

  @override
  String get settingsTerms => 'ข้อกำหนดในการให้บริการ';

  @override
  String get settingsPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get settingsRate => 'ให้คะแนนแอป';

  @override
  String get settingsShare => 'แชร์แอป';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsFeedback => 'ความคิดเห็น';

  @override
  String get settingsPrivacyOptions => 'ตัวเลือกความเป็นส่วนตัว';

  @override
  String settingsVersion(String arg1) {
    return 'เวอร์ชัน $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'ลองดู $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'ความคิดเห็น - $arg1';
  }

  @override
  String get exitTitle => 'ออกจากแอป';

  @override
  String get exitMessage => 'ต้องการออกจากแอปใช่ไหม';

  @override
  String get btnExit => 'ออก';

  @override
  String get homeSectionConsent => 'ทดสอบความยินยอม (UMP)';

  @override
  String get homeSectionFcm => 'ทดสอบพุช (FCM)';

  @override
  String get consentForceEea => 'บังคับพื้นที่ EEA (สำหรับดีบักเท่านั้น)';

  @override
  String get consentReset => 'รีเซ็ตความยินยอม';

  @override
  String get consentResetDone =>
      'รีเซ็ตความยินยอมแล้ว — ขอความยินยอมอีกครั้งเพื่อดูแบบฟอร์ม';

  @override
  String get consentGather => 'ขอความยินยอม (แสดงแบบฟอร์มหากจำเป็น)';

  @override
  String consentGatherResult(String arg1) {
    return 'ความยินยอมเสร็จสิ้น — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'แบบฟอร์มตัวเลือกความเป็นส่วนตัว';

  @override
  String get fcmGetToken => 'รับโทเค็น FCM';

  @override
  String get fcmTokenCopied =>
      'คัดลอกโทเค็น FCM ไปยังคลิปบอร์ดแล้ว (โทเค็นเต็มอยู่ใน logcat)';

  @override
  String get fcmTokenFailed => 'รับโทเค็น FCM ไม่สำเร็จ';

  @override
  String get fcmNotConfigured =>
      'ยังไม่ได้ตั้งค่า Firebase — เพิ่ม app/google-services.json';

  @override
  String get fcmRequestPermission => 'ขอสิทธิ์การแจ้งเตือน';

  @override
  String get notifPermissionGranted => 'อนุญาตสิทธิ์การแจ้งเตือนแล้ว';

  @override
  String get notifPermissionDenied => 'ปฏิเสธสิทธิ์การแจ้งเตือน';

  @override
  String get notifPermissionNotNeeded => 'ไม่จำเป็นสำหรับ Android ต่ำกว่า 13';

  @override
  String get adAttribution => 'โฆษณา';

  @override
  String get testAdLoading => 'กำลังโหลดโฆษณา…';

  @override
  String get testAdLoadFailed => 'โหลดโฆษณาไม่สำเร็จ';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'ได้รับรางวัล: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
