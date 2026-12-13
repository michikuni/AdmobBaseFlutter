// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get splashLoading => 'Ladataan ...';

  @override
  String get languageTitle => 'Kieli';

  @override
  String get languageSubtitle => 'Valitse kielesi';

  @override
  String get languageLoading => 'Ladataan kielitietoja…';

  @override
  String get languageApplying => 'Otetaan kieli käyttöön…';

  @override
  String get languageApplied => 'Muutokset otettu käyttöön!';

  @override
  String get onboarding1Title => 'Tervetuloa';

  @override
  String get onboarding1Desc =>
      'Nopea katsaus siihen, mitä sovelluksella voi tehdä.';

  @override
  String get onboarding2Title => 'Kaikki yhdessä paikassa';

  @override
  String get onboarding2Desc =>
      'Löydä tarvitsemasi nopeasti ja jatka siitä, mihin jäit.';

  @override
  String get onboardingTitle => 'Mitä pelejä pelaat?';

  @override
  String get onboardingSubtitle => 'Valitse vähintään yksi jatkaaksesi';

  @override
  String get btnContinue => 'Jatka';

  @override
  String get btnNext => 'Seuraava';

  @override
  String get btnDone => 'Valmis';

  @override
  String get startTitle => 'Kaikki valmista!';

  @override
  String get startSubtitle => 'Aloita napauttamalla Pelaa.';

  @override
  String get btnPlay => 'Pelaa';

  @override
  String get homeAdTestTitle => 'Mainostestaus';

  @override
  String get homeAdTestSubtitle =>
      'Lataa ja esikatsele kutakin mainosmuotoa painikkeella';

  @override
  String get homeSectionFullscreen => 'Koko näytön mainokset';

  @override
  String get homeSectionInline => 'Upotetut mainokset';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Välimainos';

  @override
  String get adTypeRewarded => 'Palkitseva';

  @override
  String get adTypeRewardedInterstitial => 'Palkitseva välimainos';

  @override
  String get adTypeAppOpen => 'Sovelluksen avaus';

  @override
  String get adTypeBanner => 'Banneri';

  @override
  String get adTypeNativeMedium => 'Natiivi (keskikoko)';

  @override
  String get adTypeNativeHorizontal => 'Natiivi (vaaka)';

  @override
  String get adTypeNativeVideo => 'Natiivi (video)';

  @override
  String get btnCancel => 'Peruuta';

  @override
  String get cdBack => 'Takaisin';

  @override
  String get cdClose => 'Sulje';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get cdSettings => 'Asetukset';

  @override
  String get settingsTerms => 'Käyttöehdot';

  @override
  String get settingsPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get settingsRate => 'Arvioi sovellus';

  @override
  String get settingsShare => 'Jaa sovellus';

  @override
  String get settingsLanguage => 'Kieli';

  @override
  String get settingsFeedback => 'Palaute';

  @override
  String get settingsPrivacyOptions => 'Tietosuoja-asetukset';

  @override
  String settingsVersion(String arg1) {
    return 'Versio $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Katso $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Palaute - $arg1';
  }

  @override
  String get exitTitle => 'Suljetaanko sovellus?';

  @override
  String get exitMessage => 'Haluatko varmasti poistua?';

  @override
  String get btnExit => 'Poistu';

  @override
  String get homeSectionConsent => 'Suostumuksen (UMP) testaus';

  @override
  String get homeSectionFcm => 'Push-viestien (FCM) testaus';

  @override
  String get consentForceEea => 'Pakota ETA-alue (vain debug)';

  @override
  String get consentReset => 'Nollaa suostumus';

  @override
  String get consentResetDone =>
      'Suostumus nollattu — kerää uudelleen nähdäksesi lomakkeen';

  @override
  String get consentGather => 'Kerää suostumus (näytä lomake tarvittaessa)';

  @override
  String consentGatherResult(String arg1) {
    return 'Suostumus valmis — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Tietosuoja-asetusten lomake';

  @override
  String get fcmGetToken => 'Hae FCM-token';

  @override
  String get fcmTokenCopied =>
      'FCM-token kopioitu leikepöydälle (koko token logcatissa)';

  @override
  String get fcmTokenFailed => 'FCM-tokenin haku epäonnistui';

  @override
  String get fcmNotConfigured =>
      'Firebasea ei ole määritetty — lisää app/google-services.json';

  @override
  String get fcmRequestPermission => 'Pyydä ilmoituslupa';

  @override
  String get notifPermissionGranted => 'Ilmoituslupa myönnetty';

  @override
  String get notifPermissionDenied => 'Ilmoituslupa evätty';

  @override
  String get notifPermissionNotNeeded => 'Ei tarpeen ennen Android 13:a';

  @override
  String get adAttribution => 'Mainos';

  @override
  String get testAdLoading => 'Ladataan mainosta…';

  @override
  String get testAdLoadFailed => 'Mainoksen lataus epäonnistui';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Palkinto ansaittu: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
