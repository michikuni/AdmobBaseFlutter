// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get splashLoading => 'Betöltés ...';

  @override
  String get languageTitle => 'Nyelv';

  @override
  String get languageSubtitle => 'Válaszd ki a nyelved';

  @override
  String get languageLoading => 'Nyelvi adatok betöltése…';

  @override
  String get languageApplying => 'Nyelv alkalmazása…';

  @override
  String get languageApplied => 'Módosítások alkalmazva!';

  @override
  String get onboarding1Title => 'Üdvözöljük';

  @override
  String get onboarding1Desc =>
      'Gyors áttekintés arról, mire képes az alkalmazás.';

  @override
  String get onboarding2Title => 'Minden egy helyen';

  @override
  String get onboarding2Desc =>
      'Találd meg gyorsan, amire szükséged van, és folytasd ott, ahol abbahagytad.';

  @override
  String get onboardingTitle => 'Milyen játékokkal játszol?';

  @override
  String get onboardingSubtitle => 'Válassz legalább egyet a folytatáshoz';

  @override
  String get btnContinue => 'Folytatás';

  @override
  String get btnNext => 'Tovább';

  @override
  String get btnDone => 'Kész';

  @override
  String get startTitle => 'Minden készen áll!';

  @override
  String get startSubtitle => 'A kezdéshez koppints a Játék gombra.';

  @override
  String get btnPlay => 'Játék';

  @override
  String get homeAdTestTitle => 'Hirdetéstesztelés';

  @override
  String get homeAdTestSubtitle =>
      'Koppints egy gombra az egyes hirdetésformátumok betöltéséhez';

  @override
  String get homeSectionFullscreen => 'Teljes képernyős hirdetések';

  @override
  String get homeSectionInline => 'Beágyazott hirdetések';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Teljes képernyős';

  @override
  String get adTypeRewarded => 'Jutalmazott';

  @override
  String get adTypeRewardedInterstitial => 'Jutalmazott teljes képernyős';

  @override
  String get adTypeAppOpen => 'Alkalmazásindító';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Natív (közepes)';

  @override
  String get adTypeNativeHorizontal => 'Natív (vízszintes)';

  @override
  String get adTypeNativeVideo => 'Natív (videó)';

  @override
  String get btnCancel => 'Mégse';

  @override
  String get cdBack => 'Vissza';

  @override
  String get cdClose => 'Bezárás';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get cdSettings => 'Beállítások';

  @override
  String get settingsTerms => 'Felhasználási feltételek';

  @override
  String get settingsPrivacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get settingsRate => 'Alkalmazás értékelése';

  @override
  String get settingsShare => 'Alkalmazás megosztása';

  @override
  String get settingsLanguage => 'Nyelv';

  @override
  String get settingsFeedback => 'Visszajelzés';

  @override
  String get settingsPrivacyOptions => 'Adatvédelmi beállítások';

  @override
  String settingsVersion(String arg1) {
    return 'Verzió: $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Nézd meg: $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Visszajelzés - $arg1';
  }

  @override
  String get exitTitle => 'Kilépsz az appból?';

  @override
  String get exitMessage => 'Biztosan kilépsz?';

  @override
  String get btnExit => 'Kilépés';

  @override
  String get homeSectionConsent => 'Hozzájárulás (UMP) teszt';

  @override
  String get homeSectionFcm => 'Push (FCM) teszt';

  @override
  String get consentForceEea => 'EGT-régió kényszerítése (csak debug)';

  @override
  String get consentReset => 'Hozzájárulás visszaállítása';

  @override
  String get consentResetDone =>
      'Hozzájárulás visszaállítva — kérd be újra az űrlaphoz';

  @override
  String get consentGather => 'Hozzájárulás bekérése (űrlap, ha szükséges)';

  @override
  String consentGatherResult(String arg1) {
    return 'Hozzájárulás kész — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Adatvédelmi űrlap';

  @override
  String get fcmGetToken => 'FCM token lekérése';

  @override
  String get fcmTokenCopied =>
      'FCM token a vágólapra másolva (teljes token a logcat naplóban)';

  @override
  String get fcmTokenFailed => 'Nem sikerült lekérni az FCM tokent';

  @override
  String get fcmNotConfigured =>
      'A Firebase nincs beállítva — add hozzá: app/google-services.json';

  @override
  String get fcmRequestPermission => 'Értesítési engedély kérése';

  @override
  String get notifPermissionGranted => 'Értesítési engedély megadva';

  @override
  String get notifPermissionDenied => 'Értesítési engedély elutasítva';

  @override
  String get notifPermissionNotNeeded => 'Android 13 alatt nem szükséges';

  @override
  String get adAttribution => 'Hirdetés';

  @override
  String get testAdLoading => 'Hirdetés betöltése…';

  @override
  String get testAdLoadFailed => 'Nem sikerült betölteni a hirdetést';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Szerzett jutalom: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
