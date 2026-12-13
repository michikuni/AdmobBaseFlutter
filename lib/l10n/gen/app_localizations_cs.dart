// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get splashLoading => 'Načítání ...';

  @override
  String get languageTitle => 'Jazyk';

  @override
  String get languageSubtitle => 'Vyberte jazyk';

  @override
  String get languageLoading => 'Načítání jazykových dat…';

  @override
  String get languageApplying => 'Použití jazyka…';

  @override
  String get languageApplied => 'Změny byly použity!';

  @override
  String get onboarding1Title => 'Vítejte';

  @override
  String get onboarding1Desc => 'Rychlý přehled toho, co aplikace umí.';

  @override
  String get onboarding2Title => 'Všechno na jednom místě';

  @override
  String get onboarding2Desc =>
      'Rychle najděte, co potřebujete, a pokračujte tam, kde jste skončili.';

  @override
  String get onboardingTitle => 'Jaké hry hrajete?';

  @override
  String get onboardingSubtitle => 'Vyberte alespoň jednu a pokračujte';

  @override
  String get btnContinue => 'Pokračovat';

  @override
  String get btnNext => 'Další';

  @override
  String get btnDone => 'Hotovo';

  @override
  String get startTitle => 'Všechno je připraveno!';

  @override
  String get startSubtitle => 'Začněte klepnutím na Hrát.';

  @override
  String get btnPlay => 'Hrát';

  @override
  String get homeAdTestTitle => 'Testování reklam';

  @override
  String get homeAdTestSubtitle =>
      'Klepnutím na tlačítko načtete a zobrazíte každý formát reklamy';

  @override
  String get homeSectionFullscreen => 'Celoobrazovkové reklamy';

  @override
  String get homeSectionInline => 'Vložené reklamy';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Meziobrazovková';

  @override
  String get adTypeRewarded => 'S odměnou';

  @override
  String get adTypeRewardedInterstitial => 'Meziobrazovková s odměnou';

  @override
  String get adTypeAppOpen => 'Při otevření aplikace';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Nativní (střední)';

  @override
  String get adTypeNativeHorizontal => 'Nativní (vodorovná)';

  @override
  String get adTypeNativeVideo => 'Nativní (video)';

  @override
  String get btnCancel => 'Zrušit';

  @override
  String get cdBack => 'Zpět';

  @override
  String get cdClose => 'Zavřít';

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get cdSettings => 'Nastavení';

  @override
  String get settingsTerms => 'Podmínky služby';

  @override
  String get settingsPrivacyPolicy => 'Zásady ochrany soukromí';

  @override
  String get settingsRate => 'Ohodnotit aplikaci';

  @override
  String get settingsShare => 'Sdílet aplikaci';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsFeedback => 'Zpětná vazba';

  @override
  String get settingsPrivacyOptions => 'Možnosti soukromí';

  @override
  String settingsVersion(String arg1) {
    return 'Verze $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Mrkni na $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Zpětná vazba - $arg1';
  }

  @override
  String get exitTitle => 'Ukončit aplikaci?';

  @override
  String get exitMessage => 'Opravdu chcete ukončit?';

  @override
  String get btnExit => 'Ukončit';

  @override
  String get homeSectionConsent => 'Test souhlasu (UMP)';

  @override
  String get homeSectionFcm => 'Test push (FCM)';

  @override
  String get consentForceEea => 'Vynutit oblast EHP (jen debug)';

  @override
  String get consentReset => 'Resetovat souhlas';

  @override
  String get consentResetDone =>
      'Souhlas resetován — vyžádejte znovu pro zobrazení formuláře';

  @override
  String get consentGather =>
      'Vyžádat souhlas (zobrazit formulář, je-li třeba)';

  @override
  String consentGatherResult(String arg1) {
    return 'Souhlas hotov — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulář možností soukromí';

  @override
  String get fcmGetToken => 'Získat token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM zkopírován do schránky (celý token v logcat)';

  @override
  String get fcmTokenFailed => 'Nepodařilo se získat token FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase není nastaven — přidejte app/google-services.json';

  @override
  String get fcmRequestPermission => 'Vyžádat oprávnění k oznámením';

  @override
  String get notifPermissionGranted => 'Oprávnění k oznámením uděleno';

  @override
  String get notifPermissionDenied => 'Oprávnění k oznámením zamítnuto';

  @override
  String get notifPermissionNotNeeded => 'Není potřeba pod Android 13';

  @override
  String get adAttribution => 'Reklama';

  @override
  String get testAdLoading => 'Načítání reklamy…';

  @override
  String get testAdLoadFailed => 'Reklamu se nepodařilo načíst';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Získaná odměna: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
