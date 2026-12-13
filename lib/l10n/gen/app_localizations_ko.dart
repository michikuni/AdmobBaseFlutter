// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get splashLoading => '로딩 중...';

  @override
  String get languageTitle => '언어';

  @override
  String get languageSubtitle => '언어 선택';

  @override
  String get languageLoading => '언어 데이터를 불러오는 중…';

  @override
  String get languageApplying => '언어를 적용하는 중…';

  @override
  String get languageApplied => '변경 사항이 적용되었습니다!';

  @override
  String get onboarding1Title => '환영합니다';

  @override
  String get onboarding1Desc => '앱으로 할 수 있는 일을 간단히 살펴보세요.';

  @override
  String get onboarding2Title => '모든 것을 한곳에서';

  @override
  String get onboarding2Desc => '필요한 것을 빠르게 찾고 중단한 곳부터 바로 이어가세요.';

  @override
  String get onboardingTitle => '어떤 게임을 하시나요?';

  @override
  String get onboardingSubtitle => '계속하려면 하나 이상 선택하세요';

  @override
  String get btnContinue => '계속';

  @override
  String get btnNext => '다음';

  @override
  String get btnDone => '완료';

  @override
  String get startTitle => '모든 준비가 끝났습니다!';

  @override
  String get startSubtitle => '플레이를 탭하여 시작하세요.';

  @override
  String get btnPlay => '플레이';

  @override
  String get homeAdTestTitle => '광고 테스트';

  @override
  String get homeAdTestSubtitle => '버튼을 눌러 각 광고 형식을 불러오고 미리 보세요';

  @override
  String get homeSectionFullscreen => '전체 화면 광고';

  @override
  String get homeSectionInline => '인라인 광고';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => '전면 광고';

  @override
  String get adTypeRewarded => '보상형 광고';

  @override
  String get adTypeRewardedInterstitial => '보상형 전면 광고';

  @override
  String get adTypeAppOpen => '앱 오프닝 광고';

  @override
  String get adTypeBanner => '배너';

  @override
  String get adTypeNativeMedium => '네이티브 (중간)';

  @override
  String get adTypeNativeHorizontal => '네이티브 (가로)';

  @override
  String get adTypeNativeVideo => '네이티브 (동영상)';

  @override
  String get btnCancel => '취소';

  @override
  String get cdBack => '뒤로';

  @override
  String get cdClose => '닫기';

  @override
  String get settingsTitle => '설정';

  @override
  String get cdSettings => '설정';

  @override
  String get settingsTerms => '서비스 약관';

  @override
  String get settingsPrivacyPolicy => '개인정보 처리방침';

  @override
  String get settingsRate => '앱 평가하기';

  @override
  String get settingsShare => '앱 공유하기';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsFeedback => '피드백';

  @override
  String get settingsPrivacyOptions => '개인정보 옵션';

  @override
  String settingsVersion(String arg1) {
    return '버전 $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 확인해 보세요: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return '피드백 - $arg1';
  }

  @override
  String get exitTitle => '앱을 종료할까요?';

  @override
  String get exitMessage => '정말 종료하시겠어요?';

  @override
  String get btnExit => '종료';

  @override
  String get homeSectionConsent => '동의(UMP) 테스트';

  @override
  String get homeSectionFcm => '푸시(FCM) 테스트';

  @override
  String get consentForceEea => 'EEA 지역 강제 적용 (디버그 전용)';

  @override
  String get consentReset => '동의 초기화';

  @override
  String get consentResetDone => '동의 초기화됨 — 양식을 보려면 다시 수집하세요';

  @override
  String get consentGather => '동의 수집 (필요 시 양식 표시)';

  @override
  String consentGatherResult(String arg1) {
    return '동의 완료 — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => '개인정보 옵션 양식';

  @override
  String get fcmGetToken => 'FCM 토큰 가져오기';

  @override
  String get fcmTokenCopied => 'FCM 토큰을 클립보드에 복사했습니다 (전체 토큰은 logcat 참고)';

  @override
  String get fcmTokenFailed => 'FCM 토큰을 가져오지 못했습니다';

  @override
  String get fcmNotConfigured =>
      'Firebase 미설정 — app/google-services.json을 추가하세요';

  @override
  String get fcmRequestPermission => '알림 권한 요청';

  @override
  String get notifPermissionGranted => '알림 권한이 허용되었습니다';

  @override
  String get notifPermissionDenied => '알림 권한이 거부되었습니다';

  @override
  String get notifPermissionNotNeeded => 'Android 13 미만에서는 필요 없음';

  @override
  String get adAttribution => '광고';

  @override
  String get testAdLoading => '광고 로딩 중…';

  @override
  String get testAdLoadFailed => '광고를 불러오지 못했습니다';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return '획득한 보상: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
