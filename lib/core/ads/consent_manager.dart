import 'dart:async';
import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../storage/prefs.dart';
import 'ads_master.dart';

/// Consent GDPR/EEA qua Google UMP (cả Android lẫn iOS) + App Tracking Transparency (iOS) + init
/// Google Mobile Ads SDK.
///
/// Flow (gọi [gatherConsent] từ Splash mỗi lần mở app):
/// 1. Đã có consent từ phiên trước -> init MobileAds ngay (song song bước 2).
/// 2. requestConsentInfoUpdate -> hiện form UMP nếu khu vực bắt buộc (EEA/UK).
/// 3. iOS: được phép request ad thì xin ATT (chỉ hỏi 1 lần khi `notDetermined`). Apple yêu cầu
///    hỏi ATT trước khi dùng IDFA; Google khuyến nghị UMP trước rồi mới ATT.
/// 4. Init MobileAds nếu được phép. Kết quả LUÔN trả về (kể cả lỗi) để flow không bao giờ kẹt.
///
/// User EEA đổi ý sau này: [isPrivacyOptionsRequired] thì Settings có mục gọi [showPrivacyOptionsForm].
class ConsentManager {
  ConsentManager._();

  static const _keyForceEea = 'consent_debug_force_eea';

  static bool _mobileAdsInitCalled = false;
  static bool _canRequestAds = false;

  /// Đã đủ điều kiện request ad chưa (cache đồng bộ, cập nhật sau mỗi lần consent đổi).
  static bool get canRequestAds => _canRequestAds;

  @visibleForTesting
  static void setCanRequestAdsForTesting(bool canRequestAds) => _canRequestAds = canRequestAds;

  /// Đọc trạng thái consent đã lưu - gọi trong main() trước runApp.
  static Future<void> loadCachedState() async {
    _canRequestAds = await ConsentInformation.instance.canRequestAds();
  }

  static Future<bool> isPrivacyOptionsRequired() async =>
      await ConsentInformation.instance.getPrivacyOptionsRequirementStatus() ==
      PrivacyOptionsRequirementStatus.required;

  /// @return `canRequestAds` - true là bắt đầu load ad được.
  static Future<bool> gatherConsent() async {
    // Công tắc tổng tắt: không hỏi consent, không ATT, không init SDK
    if (!AdsMaster.isEnabled) {
      debugPrint('ConsentManager: ads_enabled=false - bỏ qua consent, không init MobileAds');
      return false;
    }

    final info = ConsentInformation.instance;
    if (await info.canRequestAds()) _initMobileAdsOnce();

    final completer = Completer<void>();
    info.requestConsentInfoUpdate(
      ConsentRequestParameters(
        consentDebugSettings: isDebugEeaForced
            ? ConsentDebugSettings(debugGeography: DebugGeography.debugGeographyEea)
            : null,
      ),
      () async {
        // Hiện form nếu status = REQUIRED; không thì callback trả về ngay
        await ConsentForm.loadAndShowConsentFormIfRequired((error) {
          if (error != null) debugPrint('ConsentManager: form error ${error.errorCode} - ${error.message}');
        });
        if (!completer.isCompleted) completer.complete();
      },
      (error) {
        // Lỗi mạng / cấu hình -> không chặn app; consent phiên trước còn hiệu lực thì vẫn có ad
        debugPrint('ConsentManager: update error ${error.errorCode} - ${error.message}');
        if (!completer.isCompleted) completer.complete();
      },
    );
    await completer.future;

    _canRequestAds = await info.canRequestAds();
    if (_canRequestAds) {
      await _requestTrackingAuthorizationIfNeeded();
      _initMobileAdsOnce();
    }
    return _canRequestAds;
  }

  /// iOS 14+: popup ATT (1 lần duy nhất). User từ chối vẫn có ad (không cá nhân hóa).
  static Future<void> _requestTrackingAuthorizationIfNeeded() async {
    if (!Platform.isIOS) return;
    try {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (status != TrackingStatus.notDetermined) return;
      // ATT chỉ hiện khi app đang active: chờ chút sau form UMP vừa đóng
      await Future<void>.delayed(const Duration(milliseconds: 300));
      await AppTrackingTransparency.requestTrackingAuthorization();
    } catch (e) {
      debugPrint('ConsentManager: ATT lỗi - $e');
    }
  }

  static Future<void> showPrivacyOptionsForm() async {
    final completer = Completer<void>();
    await ConsentForm.showPrivacyOptionsForm((error) {
      if (error != null) debugPrint('ConsentManager: privacy form error ${error.message}');
      if (!completer.isCompleted) completer.complete();
    });
    await completer.future;
    _canRequestAds = await ConsentInformation.instance.canRequestAds();
  }

  // ---- Công cụ test consent (khu test ở Home) ----

  /// Giả lập thiết bị ở EEA để UMP bắt buộc hiện form. CHỈ tác dụng ở build debug/profile.
  /// Emulator / simulator tự là test device; máy thật cần thêm hashed device id vào
  /// `ConsentDebugSettings.testIdentifiers` (xem log của UMP).
  static bool get isDebugEeaForced => !kReleaseMode && (Prefs.instance.getBool(_keyForceEea) ?? false);

  static Future<void> setDebugEeaForced(bool forced) => Prefs.instance.setBool(_keyForceEea, forced);

  /// Xóa trạng thái consent đã lưu (API test của UMP).
  static Future<void> reset() async {
    await ConsentInformation.instance.reset();
    _canRequestAds = await ConsentInformation.instance.canRequestAds();
  }

  static Future<String> statusDebugString() async {
    final info = ConsentInformation.instance;
    final status = await info.getConsentStatus();
    final privacy = await info.getPrivacyOptionsRequirementStatus();
    final att = Platform.isIOS ? ' • ATT=${(await AppTrackingTransparency.trackingAuthorizationStatus).name}' : '';
    return 'status=${status.name} • canRequestAds=${await info.canRequestAds()} • '
        'privacyOptions=${privacy.name} • forceEEA=$isDebugEeaForced$att';
  }

  static void _initMobileAdsOnce() {
    if (_mobileAdsInitCalled) return;
    _mobileAdsInitCalled = true;
    unawaited(MobileAds.instance.initialize().then((_) => debugPrint('ConsentManager: MobileAds initialized')));
  }
}
