// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get splashLoading => '加载中 ...';

  @override
  String get languageTitle => '语言';

  @override
  String get languageSubtitle => '选择你的语言';

  @override
  String get languageLoading => '正在加载语言数据…';

  @override
  String get languageApplying => '正在应用语言…';

  @override
  String get languageApplied => '更改已应用！';

  @override
  String get onboarding1Title => '欢迎';

  @override
  String get onboarding1Desc => '快速了解这款应用能为你做什么。';

  @override
  String get onboarding2Title => '一切尽在一处';

  @override
  String get onboarding2Desc => '快速找到所需内容，并从上次中断的地方继续。';

  @override
  String get onboardingTitle => '你玩什么游戏？';

  @override
  String get onboardingSubtitle => '至少选择一项以继续';

  @override
  String get btnContinue => '继续';

  @override
  String get btnNext => '下一步';

  @override
  String get btnDone => '完成';

  @override
  String get startTitle => '一切就绪！';

  @override
  String get startSubtitle => '点按“开始”即可开始使用。';

  @override
  String get btnPlay => '开始';

  @override
  String get homeAdTestTitle => '广告测试';

  @override
  String get homeAdTestSubtitle => '点按按钮加载并预览每种广告格式';

  @override
  String get homeSectionFullscreen => '全屏广告';

  @override
  String get homeSectionInline => '内嵌广告';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => '插页式';

  @override
  String get adTypeRewarded => '激励视频';

  @override
  String get adTypeRewardedInterstitial => '激励插页式';

  @override
  String get adTypeAppOpen => '开屏广告';

  @override
  String get adTypeBanner => '横幅';

  @override
  String get adTypeNativeMedium => '原生（中）';

  @override
  String get adTypeNativeHorizontal => '原生（横向）';

  @override
  String get adTypeNativeVideo => '原生（视频）';

  @override
  String get btnCancel => '取消';

  @override
  String get cdBack => '返回';

  @override
  String get cdClose => '关闭';

  @override
  String get settingsTitle => '设置';

  @override
  String get cdSettings => '设置';

  @override
  String get settingsTerms => '服务条款';

  @override
  String get settingsPrivacyPolicy => '隐私政策';

  @override
  String get settingsRate => '评价应用';

  @override
  String get settingsShare => '分享应用';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsFeedback => '意见反馈';

  @override
  String get settingsPrivacyOptions => '隐私选项';

  @override
  String settingsVersion(String arg1) {
    return '版本 $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '看看 $arg1：$arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return '反馈 - $arg1';
  }

  @override
  String get exitTitle => '退出应用？';

  @override
  String get exitMessage => '确定要退出吗？';

  @override
  String get btnExit => '退出';

  @override
  String get homeSectionConsent => '同意声明（UMP）测试';

  @override
  String get homeSectionFcm => '推送（FCM）测试';

  @override
  String get consentForceEea => '强制欧洲经济区（仅调试）';

  @override
  String get consentReset => '重置同意声明';

  @override
  String get consentResetDone => '已重置同意声明 — 再次收集即可看到表单';

  @override
  String get consentGather => '收集同意声明（如需要则显示表单）';

  @override
  String consentGatherResult(String arg1) {
    return '同意声明完成 — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => '隐私选项表单';

  @override
  String get fcmGetToken => '获取 FCM 令牌';

  @override
  String get fcmTokenCopied => 'FCM 令牌已复制到剪贴板（完整令牌见 logcat）';

  @override
  String get fcmTokenFailed => '获取 FCM 令牌失败';

  @override
  String get fcmNotConfigured => '未配置 Firebase — 请添加 app/google-services.json';

  @override
  String get fcmRequestPermission => '请求通知权限';

  @override
  String get notifPermissionGranted => '已授予通知权限';

  @override
  String get notifPermissionDenied => '已拒绝通知权限';

  @override
  String get notifPermissionNotNeeded => 'Android 13 以下无需此权限';

  @override
  String get adAttribution => '广告';

  @override
  String get testAdLoading => '正在加载广告…';

  @override
  String get testAdLoadFailed => '广告加载失败';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return '已获得奖励：$arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get splashLoading => '載入中 ...';

  @override
  String get languageTitle => '語言';

  @override
  String get languageSubtitle => '選擇您的語言';

  @override
  String get languageLoading => '正在載入語言資料…';

  @override
  String get languageApplying => '正在套用語言…';

  @override
  String get languageApplied => '變更已套用！';

  @override
  String get onboarding1Title => '歡迎';

  @override
  String get onboarding1Desc => '快速了解這款應用程式能為你做什麼。';

  @override
  String get onboarding2Title => '一切盡在一處';

  @override
  String get onboarding2Desc => '快速找到所需內容，並從上次中斷的地方繼續。';

  @override
  String get onboardingTitle => '您玩哪些遊戲？';

  @override
  String get onboardingSubtitle => '請至少選擇一項以繼續';

  @override
  String get btnContinue => '繼續';

  @override
  String get btnNext => '下一步';

  @override
  String get btnDone => '完成';

  @override
  String get startTitle => '一切就緒！';

  @override
  String get startSubtitle => '輕觸「開始」即可開始使用。';

  @override
  String get btnPlay => '開始';

  @override
  String get homeAdTestTitle => '廣告測試';

  @override
  String get homeAdTestSubtitle => '輕觸按鈕以載入並預覽各種廣告格式';

  @override
  String get homeSectionFullscreen => '全螢幕廣告';

  @override
  String get homeSectionInline => '內嵌廣告';

  @override
  String get adTypeInterstitial => '插頁式';

  @override
  String get adTypeRewarded => '獎勵式';

  @override
  String get adTypeRewardedInterstitial => '插頁式獎勵';

  @override
  String get adTypeAppOpen => '應用程式開啟';

  @override
  String get adTypeBanner => '橫幅';

  @override
  String get adTypeNativeMedium => '原生（中）';

  @override
  String get adTypeNativeHorizontal => '原生（橫向）';

  @override
  String get adTypeNativeVideo => '原生（影片）';

  @override
  String get btnCancel => '取消';

  @override
  String get cdBack => '返回';

  @override
  String get cdClose => '關閉';

  @override
  String get settingsTitle => '設定';

  @override
  String get cdSettings => '設定';

  @override
  String get settingsTerms => '服務條款';

  @override
  String get settingsPrivacyPolicy => '隱私權政策';

  @override
  String get settingsRate => '為應用程式評分';

  @override
  String get settingsShare => '分享應用程式';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsFeedback => '意見回饋';

  @override
  String get settingsPrivacyOptions => '隱私權選項';

  @override
  String settingsVersion(String arg1) {
    return '版本 $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '來看看 $arg1：$arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return '意見回饋 - $arg1';
  }

  @override
  String get exitTitle => '要結束應用程式嗎？';

  @override
  String get exitMessage => '確定要結束嗎？';

  @override
  String get btnExit => '結束';

  @override
  String get homeSectionConsent => '同意聲明 (UMP) 測試';

  @override
  String get homeSectionFcm => '推播 (FCM) 測試';

  @override
  String get consentForceEea => '強制使用 EEA 地區（僅限偵錯）';

  @override
  String get consentReset => '重設同意聲明';

  @override
  String get consentResetDone => '已重設同意聲明，請重新收集以查看表單';

  @override
  String get consentGather => '收集同意聲明（必要時顯示表單）';

  @override
  String consentGatherResult(String arg1) {
    return '同意聲明已完成：canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => '隱私權選項表單';

  @override
  String get fcmGetToken => '取得 FCM 權杖';

  @override
  String get fcmTokenCopied => '已將 FCM 權杖複製到剪貼簿（完整權杖請見 logcat）';

  @override
  String get fcmTokenFailed => '無法取得 FCM 權杖';

  @override
  String get fcmNotConfigured => '尚未設定 Firebase，請新增 app/google-services.json';

  @override
  String get fcmRequestPermission => '要求通知權限';

  @override
  String get notifPermissionGranted => '已授予通知權限';

  @override
  String get notifPermissionDenied => '已拒絕通知權限';

  @override
  String get notifPermissionNotNeeded => 'Android 13 以下版本不需要';

  @override
  String get adAttribution => '廣告';

  @override
  String get testAdLoading => '正在載入廣告…';

  @override
  String get testAdLoadFailed => '無法載入廣告';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return '已獲得獎勵：$arg1 $arg2';
  }
}
