// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get splashLoading => 'Loading ...';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle => 'Select your language';

  @override
  String get languageLoading => 'Loading language data…';

  @override
  String get languageApplying => 'Applying language…';

  @override
  String get languageApplied => 'Changes applied!';

  @override
  String get onboarding1Title => 'Welcome aboard';

  @override
  String get onboarding1Desc => 'A quick look at what you can do with the app.';

  @override
  String get onboarding2Title => 'Everything in one place';

  @override
  String get onboarding2Desc =>
      'Find what you need fast and pick up right where you left off.';

  @override
  String get onboardingTitle => 'What games do you play?';

  @override
  String get onboardingSubtitle => 'Select at least one to continue';

  @override
  String get btnContinue => 'Continue';

  @override
  String get btnNext => 'Next';

  @override
  String get btnDone => 'Done';

  @override
  String get startTitle => 'You\'re all set!';

  @override
  String get startSubtitle => 'Tap Play to get started.';

  @override
  String get btnPlay => 'Play';

  @override
  String get homeAdTestTitle => 'Ad Testing';

  @override
  String get homeAdTestSubtitle =>
      'Tap a button to load and preview each ad format';

  @override
  String get homeSectionFullscreen => 'Fullscreen ads';

  @override
  String get homeSectionInline => 'Inline ads';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Rewarded';

  @override
  String get adTypeRewardedInterstitial => 'Rewarded Interstitial';

  @override
  String get adTypeAppOpen => 'App Open';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (Medium)';

  @override
  String get adTypeNativeHorizontal => 'Native (Horizontal)';

  @override
  String get adTypeNativeVideo => 'Native (Video)';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get cdBack => 'Back';

  @override
  String get cdClose => 'Close';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get cdSettings => 'Settings';

  @override
  String get settingsTerms => 'Terms of Service';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsRate => 'Rate App';

  @override
  String get settingsShare => 'Share App';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Privacy Options';

  @override
  String settingsVersion(String arg1) {
    return 'Version $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Check out $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'Exit app?';

  @override
  String get exitMessage => 'Are you sure you want to exit?';

  @override
  String get btnExit => 'Exit';

  @override
  String get homeSectionConsent => 'Consent (UMP) testing';

  @override
  String get homeSectionFcm => 'Push (FCM) testing';

  @override
  String get consentForceEea => 'Force EEA geography (debug only)';

  @override
  String get consentReset => 'Reset consent';

  @override
  String get consentResetDone => 'Consent reset — gather again to see the form';

  @override
  String get consentGather => 'Gather consent (show form if required)';

  @override
  String consentGatherResult(String arg1) {
    return 'Consent done — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Privacy options form';

  @override
  String get fcmGetToken => 'Get FCM token';

  @override
  String get fcmTokenCopied =>
      'FCM token copied to clipboard (full token in logcat)';

  @override
  String get fcmTokenFailed => 'Failed to get FCM token';

  @override
  String get fcmNotConfigured =>
      'Firebase not configured — add app/google-services.json';

  @override
  String get fcmRequestPermission => 'Request notification permission';

  @override
  String get notifPermissionGranted => 'Notification permission granted';

  @override
  String get notifPermissionDenied => 'Notification permission denied';

  @override
  String get notifPermissionNotNeeded => 'Not needed below Android 13';

  @override
  String get adAttribution => 'Ad';

  @override
  String get testAdLoading => 'Loading ad…';

  @override
  String get testAdLoadFailed => 'Failed to load ad';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Reward earned: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
