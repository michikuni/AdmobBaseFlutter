// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get splashLoading => 'Đang tải ...';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageSubtitle => 'Chọn ngôn ngữ của bạn';

  @override
  String get languageLoading => 'Đang tải dữ liệu ngôn ngữ…';

  @override
  String get languageApplying => 'Đang áp dụng ngôn ngữ…';

  @override
  String get languageApplied => 'Đã áp dụng thay đổi!';

  @override
  String get onboarding1Title => 'Chào mừng bạn';

  @override
  String get onboarding1Desc =>
      'Xem nhanh những gì bạn có thể làm với ứng dụng.';

  @override
  String get onboarding2Title => 'Mọi thứ ở cùng một nơi';

  @override
  String get onboarding2Desc =>
      'Tìm nhanh thứ bạn cần và tiếp tục ngay từ chỗ đang dở.';

  @override
  String get onboardingTitle => 'Bạn chơi game nào?';

  @override
  String get onboardingSubtitle => 'Chọn ít nhất một để tiếp tục';

  @override
  String get btnContinue => 'Tiếp tục';

  @override
  String get btnNext => 'Tiếp theo';

  @override
  String get btnDone => 'Xong';

  @override
  String get startTitle => 'Mọi thứ đã sẵn sàng!';

  @override
  String get startSubtitle => 'Nhấn Chơi để bắt đầu.';

  @override
  String get btnPlay => 'Chơi';

  @override
  String get homeAdTestTitle => 'Kiểm thử quảng cáo';

  @override
  String get homeAdTestSubtitle =>
      'Chạm một nút để tải và xem trước từng định dạng quảng cáo';

  @override
  String get homeSectionFullscreen => 'Quảng cáo toàn màn hình';

  @override
  String get homeSectionInline => 'Quảng cáo nội tuyến';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Xen kẽ';

  @override
  String get adTypeRewarded => 'Có thưởng';

  @override
  String get adTypeRewardedInterstitial => 'Xen kẽ có thưởng';

  @override
  String get adTypeAppOpen => 'Mở ứng dụng';

  @override
  String get adTypeBanner => 'Biểu ngữ';

  @override
  String get adTypeNativeMedium => 'Native (Trung bình)';

  @override
  String get adTypeNativeHorizontal => 'Native (Ngang)';

  @override
  String get adTypeNativeVideo => 'Native (Video)';

  @override
  String get btnCancel => 'Huỷ';

  @override
  String get cdBack => 'Quay lại';

  @override
  String get cdClose => 'Đóng';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get cdSettings => 'Cài đặt';

  @override
  String get settingsTerms => 'Điều khoản dịch vụ';

  @override
  String get settingsPrivacyPolicy => 'Chính sách bảo mật';

  @override
  String get settingsRate => 'Đánh giá ứng dụng';

  @override
  String get settingsShare => 'Chia sẻ ứng dụng';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsFeedback => 'Phản hồi';

  @override
  String get settingsPrivacyOptions => 'Tuỳ chọn quyền riêng tư';

  @override
  String settingsVersion(String arg1) {
    return 'Phiên bản $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Xem thử $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Phản hồi - $arg1';
  }

  @override
  String get exitTitle => 'Thoát ứng dụng?';

  @override
  String get exitMessage => 'Bạn có chắc muốn thoát không?';

  @override
  String get btnExit => 'Thoát';

  @override
  String get homeSectionConsent => 'Kiểm thử consent (UMP)';

  @override
  String get homeSectionFcm => 'Kiểm thử push (FCM)';

  @override
  String get consentForceEea => 'Ép khu vực EEA (chỉ debug)';

  @override
  String get consentReset => 'Đặt lại consent';

  @override
  String get consentResetDone =>
      'Đã đặt lại consent — thu thập lại để xem biểu mẫu';

  @override
  String get consentGather => 'Thu thập consent (hiện biểu mẫu nếu cần)';

  @override
  String consentGatherResult(String arg1) {
    return 'Xong consent — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Biểu mẫu tuỳ chọn quyền riêng tư';

  @override
  String get fcmGetToken => 'Lấy FCM token';

  @override
  String get fcmTokenCopied =>
      'Đã sao chép FCM token (token đầy đủ trong logcat)';

  @override
  String get fcmTokenFailed => 'Không lấy được FCM token';

  @override
  String get fcmNotConfigured =>
      'Chưa cấu hình Firebase — thêm app/google-services.json';

  @override
  String get fcmRequestPermission => 'Xin quyền thông báo';

  @override
  String get notifPermissionGranted => 'Đã cấp quyền thông báo';

  @override
  String get notifPermissionDenied => 'Đã từ chối quyền thông báo';

  @override
  String get notifPermissionNotNeeded => 'Không cần với Android dưới 13';

  @override
  String get adAttribution => 'Quảng cáo';

  @override
  String get testAdLoading => 'Đang tải quảng cáo…';

  @override
  String get testAdLoadFailed => 'Không tải được quảng cáo';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Đã nhận thưởng: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
