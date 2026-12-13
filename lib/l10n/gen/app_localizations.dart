import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kn'),
    Locale('ko'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('nl'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sr'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @splashLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading ...'**
  String get splashLoading;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your language'**
  String get languageSubtitle;

  /// No description provided for @languageLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading language data…'**
  String get languageLoading;

  /// No description provided for @languageApplying.
  ///
  /// In en, this message translates to:
  /// **'Applying language…'**
  String get languageApplying;

  /// No description provided for @languageApplied.
  ///
  /// In en, this message translates to:
  /// **'Changes applied!'**
  String get languageApplied;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Welcome aboard'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Desc.
  ///
  /// In en, this message translates to:
  /// **'A quick look at what you can do with the app.'**
  String get onboarding1Desc;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Everything in one place'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Desc.
  ///
  /// In en, this message translates to:
  /// **'Find what you need fast and pick up right where you left off.'**
  String get onboarding2Desc;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'What games do you play?'**
  String get onboardingTitle;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select at least one to continue'**
  String get onboardingSubtitle;

  /// No description provided for @btnContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get btnContinue;

  /// No description provided for @btnNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get btnNext;

  /// No description provided for @btnDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get btnDone;

  /// No description provided for @startTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set!'**
  String get startTitle;

  /// No description provided for @startSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap Play to get started.'**
  String get startSubtitle;

  /// No description provided for @btnPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get btnPlay;

  /// No description provided for @homeAdTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Ad Testing'**
  String get homeAdTestTitle;

  /// No description provided for @homeAdTestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a button to load and preview each ad format'**
  String get homeAdTestSubtitle;

  /// No description provided for @homeSectionFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen ads'**
  String get homeSectionFullscreen;

  /// No description provided for @homeSectionInline.
  ///
  /// In en, this message translates to:
  /// **'Inline ads'**
  String get homeSectionInline;

  /// No description provided for @homeSectionNativeLayouts.
  ///
  /// In en, this message translates to:
  /// **'Native layouts'**
  String get homeSectionNativeLayouts;

  /// No description provided for @adTypeInterstitial.
  ///
  /// In en, this message translates to:
  /// **'Interstitial'**
  String get adTypeInterstitial;

  /// No description provided for @adTypeRewarded.
  ///
  /// In en, this message translates to:
  /// **'Rewarded'**
  String get adTypeRewarded;

  /// No description provided for @adTypeRewardedInterstitial.
  ///
  /// In en, this message translates to:
  /// **'Rewarded Interstitial'**
  String get adTypeRewardedInterstitial;

  /// No description provided for @adTypeAppOpen.
  ///
  /// In en, this message translates to:
  /// **'App Open'**
  String get adTypeAppOpen;

  /// No description provided for @adTypeBanner.
  ///
  /// In en, this message translates to:
  /// **'Banner'**
  String get adTypeBanner;

  /// No description provided for @adTypeNativeMedium.
  ///
  /// In en, this message translates to:
  /// **'Native (Medium)'**
  String get adTypeNativeMedium;

  /// No description provided for @adTypeNativeHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Native (Horizontal)'**
  String get adTypeNativeHorizontal;

  /// No description provided for @adTypeNativeVideo.
  ///
  /// In en, this message translates to:
  /// **'Native (Video)'**
  String get adTypeNativeVideo;

  /// No description provided for @btnCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get btnCancel;

  /// No description provided for @cdBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get cdBack;

  /// No description provided for @cdClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get cdClose;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @cdSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get cdSettings;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get settingsTerms;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsRate.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get settingsRate;

  /// No description provided for @settingsShare.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get settingsShare;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get settingsFeedback;

  /// No description provided for @settingsPrivacyOptions.
  ///
  /// In en, this message translates to:
  /// **'Privacy Options'**
  String get settingsPrivacyOptions;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {arg1}'**
  String settingsVersion(String arg1);

  /// No description provided for @shareAppText.
  ///
  /// In en, this message translates to:
  /// **'Check out {arg1}: {arg2}'**
  String shareAppText(String arg1, String arg2);

  /// No description provided for @feedbackEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Feedback - {arg1}'**
  String feedbackEmailSubject(String arg1);

  /// No description provided for @exitTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit app?'**
  String get exitTitle;

  /// No description provided for @exitMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit?'**
  String get exitMessage;

  /// No description provided for @btnExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get btnExit;

  /// No description provided for @homeSectionConsent.
  ///
  /// In en, this message translates to:
  /// **'Consent (UMP) testing'**
  String get homeSectionConsent;

  /// No description provided for @homeSectionFcm.
  ///
  /// In en, this message translates to:
  /// **'Push (FCM) testing'**
  String get homeSectionFcm;

  /// No description provided for @consentForceEea.
  ///
  /// In en, this message translates to:
  /// **'Force EEA geography (debug only)'**
  String get consentForceEea;

  /// No description provided for @consentReset.
  ///
  /// In en, this message translates to:
  /// **'Reset consent'**
  String get consentReset;

  /// No description provided for @consentResetDone.
  ///
  /// In en, this message translates to:
  /// **'Consent reset — gather again to see the form'**
  String get consentResetDone;

  /// No description provided for @consentGather.
  ///
  /// In en, this message translates to:
  /// **'Gather consent (show form if required)'**
  String get consentGather;

  /// No description provided for @consentGatherResult.
  ///
  /// In en, this message translates to:
  /// **'Consent done — canRequestAds={arg1}'**
  String consentGatherResult(String arg1);

  /// No description provided for @consentPrivacyForm.
  ///
  /// In en, this message translates to:
  /// **'Privacy options form'**
  String get consentPrivacyForm;

  /// No description provided for @fcmGetToken.
  ///
  /// In en, this message translates to:
  /// **'Get FCM token'**
  String get fcmGetToken;

  /// No description provided for @fcmTokenCopied.
  ///
  /// In en, this message translates to:
  /// **'FCM token copied to clipboard (full token in logcat)'**
  String get fcmTokenCopied;

  /// No description provided for @fcmTokenFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to get FCM token'**
  String get fcmTokenFailed;

  /// No description provided for @fcmNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Firebase not configured — add app/google-services.json'**
  String get fcmNotConfigured;

  /// No description provided for @fcmRequestPermission.
  ///
  /// In en, this message translates to:
  /// **'Request notification permission'**
  String get fcmRequestPermission;

  /// No description provided for @notifPermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Notification permission granted'**
  String get notifPermissionGranted;

  /// No description provided for @notifPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission denied'**
  String get notifPermissionDenied;

  /// No description provided for @notifPermissionNotNeeded.
  ///
  /// In en, this message translates to:
  /// **'Not needed below Android 13'**
  String get notifPermissionNotNeeded;

  /// No description provided for @adAttribution.
  ///
  /// In en, this message translates to:
  /// **'Ad'**
  String get adAttribution;

  /// No description provided for @testAdLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading ad…'**
  String get testAdLoading;

  /// No description provided for @testAdLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load ad'**
  String get testAdLoadFailed;

  /// No description provided for @testAdRewardEarned.
  ///
  /// In en, this message translates to:
  /// **'Reward earned: {arg1} {arg2}'**
  String testAdRewardEarned(int arg1, String arg2);

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fa',
    'fi',
    'fil',
    'fr',
    'gu',
    'he',
    'hi',
    'hu',
    'id',
    'it',
    'ja',
    'kn',
    'ko',
    'ml',
    'mr',
    'ms',
    'nl',
    'pa',
    'pl',
    'pt',
    'ro',
    'ru',
    'sr',
    'sv',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
