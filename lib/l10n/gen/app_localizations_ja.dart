// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get splashLoading => '読み込み中…';

  @override
  String get languageTitle => '言語';

  @override
  String get languageSubtitle => '言語を選択';

  @override
  String get languageLoading => '言語データを読み込んでいます…';

  @override
  String get languageApplying => '言語を適用しています…';

  @override
  String get languageApplied => '変更を適用しました！';

  @override
  String get onboarding1Title => 'ようこそ';

  @override
  String get onboarding1Desc => 'アプリでできることを簡単にご紹介します。';

  @override
  String get onboarding2Title => 'すべてを1か所に';

  @override
  String get onboarding2Desc => '必要なものをすばやく見つけて、前回の続きから始められます。';

  @override
  String get onboardingTitle => 'どんなゲームで遊びますか？';

  @override
  String get onboardingSubtitle => '続けるには1つ以上選択してください';

  @override
  String get btnContinue => '続ける';

  @override
  String get btnNext => '次へ';

  @override
  String get btnDone => '完了';

  @override
  String get startTitle => '準備が整いました！';

  @override
  String get startSubtitle => '「プレイ」をタップして始めましょう。';

  @override
  String get btnPlay => 'プレイ';

  @override
  String get homeAdTestTitle => '広告テスト';

  @override
  String get homeAdTestSubtitle => 'ボタンをタップして各広告フォーマットを読み込み・プレビュー';

  @override
  String get homeSectionFullscreen => '全画面広告';

  @override
  String get homeSectionInline => 'インライン広告';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'インタースティシャル';

  @override
  String get adTypeRewarded => 'リワード';

  @override
  String get adTypeRewardedInterstitial => 'リワードインタースティシャル';

  @override
  String get adTypeAppOpen => 'アプリ起動';

  @override
  String get adTypeBanner => 'バナー';

  @override
  String get adTypeNativeMedium => 'ネイティブ（ミディアム）';

  @override
  String get adTypeNativeHorizontal => 'ネイティブ（横型）';

  @override
  String get adTypeNativeVideo => 'ネイティブ（動画）';

  @override
  String get btnCancel => 'キャンセル';

  @override
  String get cdBack => '戻る';

  @override
  String get cdClose => '閉じる';

  @override
  String get settingsTitle => '設定';

  @override
  String get cdSettings => '設定';

  @override
  String get settingsTerms => '利用規約';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsRate => 'アプリを評価';

  @override
  String get settingsShare => 'アプリを共有';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsFeedback => 'フィードバック';

  @override
  String get settingsPrivacyOptions => 'プライバシー設定';

  @override
  String settingsVersion(String arg1) {
    return 'バージョン $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 をチェック: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'フィードバック - $arg1';
  }

  @override
  String get exitTitle => 'アプリを終了しますか？';

  @override
  String get exitMessage => '本当に終了しますか？';

  @override
  String get btnExit => '終了';

  @override
  String get homeSectionConsent => '同意（UMP）テスト';

  @override
  String get homeSectionFcm => 'プッシュ（FCM）テスト';

  @override
  String get consentForceEea => 'EEA地域を強制（デバッグ専用）';

  @override
  String get consentReset => '同意をリセット';

  @override
  String get consentResetDone => '同意をリセットしました — フォームを見るには再取得';

  @override
  String get consentGather => '同意を取得（必要ならフォームを表示）';

  @override
  String consentGatherResult(String arg1) {
    return '同意完了 — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'プライバシー設定フォーム';

  @override
  String get fcmGetToken => 'FCM トークンを取得';

  @override
  String get fcmTokenCopied => 'FCM トークンをクリップボードにコピー（全文は logcat に表示）';

  @override
  String get fcmTokenFailed => 'FCM トークンの取得に失敗';

  @override
  String get fcmNotConfigured =>
      'Firebase が未設定 — app/google-services.json を追加してください';

  @override
  String get fcmRequestPermission => '通知の権限をリクエスト';

  @override
  String get notifPermissionGranted => '通知の権限が許可されました';

  @override
  String get notifPermissionDenied => '通知の権限が拒否されました';

  @override
  String get notifPermissionNotNeeded => 'Android 13 未満では不要';

  @override
  String get adAttribution => '広告';

  @override
  String get testAdLoading => '広告を読み込み中…';

  @override
  String get testAdLoadFailed => '広告の読み込みに失敗';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return '獲得した報酬: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
