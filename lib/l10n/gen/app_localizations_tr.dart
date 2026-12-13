// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get splashLoading => 'Yükleniyor ...';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageSubtitle => 'Dilinizi seçin';

  @override
  String get languageLoading => 'Dil verileri yükleniyor…';

  @override
  String get languageApplying => 'Dil uygulanıyor…';

  @override
  String get languageApplied => 'Değişiklikler uygulandı!';

  @override
  String get onboarding1Title => 'Hoş geldiniz';

  @override
  String get onboarding1Desc =>
      'Uygulamayla neler yapabileceğinize hızlı bir bakış.';

  @override
  String get onboarding2Title => 'Her şey tek bir yerde';

  @override
  String get onboarding2Desc =>
      'İhtiyacınızı hızla bulun ve kaldığınız yerden devam edin.';

  @override
  String get onboardingTitle => 'Hangi oyunları oynuyorsun?';

  @override
  String get onboardingSubtitle => 'Devam etmek için en az birini seç';

  @override
  String get btnContinue => 'Devam';

  @override
  String get btnNext => 'İleri';

  @override
  String get btnDone => 'Bitti';

  @override
  String get startTitle => 'Her şey hazır!';

  @override
  String get startSubtitle => 'Başlamak için Oyna\'ya dokunun.';

  @override
  String get btnPlay => 'Oyna';

  @override
  String get homeAdTestTitle => 'Reklam Testi';

  @override
  String get homeAdTestSubtitle =>
      'Her reklam biçimini yüklemek ve önizlemek için bir düğmeye dokun';

  @override
  String get homeSectionFullscreen => 'Tam ekran reklamlar';

  @override
  String get homeSectionInline => 'Satır içi reklamlar';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Geçiş';

  @override
  String get adTypeRewarded => 'Ödüllü';

  @override
  String get adTypeRewardedInterstitial => 'Ödüllü geçiş';

  @override
  String get adTypeAppOpen => 'Uygulama Açılış';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Yerel (Orta)';

  @override
  String get adTypeNativeHorizontal => 'Yerel (Yatay)';

  @override
  String get adTypeNativeVideo => 'Yerel (Video)';

  @override
  String get btnCancel => 'İptal';

  @override
  String get cdBack => 'Geri';

  @override
  String get cdClose => 'Kapat';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get cdSettings => 'Ayarlar';

  @override
  String get settingsTerms => 'Hizmet Şartları';

  @override
  String get settingsPrivacyPolicy => 'Gizlilik Politikası';

  @override
  String get settingsRate => 'Uygulamayı Puanla';

  @override
  String get settingsShare => 'Uygulamayı Paylaş';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsFeedback => 'Geri Bildirim';

  @override
  String get settingsPrivacyOptions => 'Gizlilik Seçenekleri';

  @override
  String settingsVersion(String arg1) {
    return 'Sürüm $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return '$arg1 uygulamasına göz at: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Geri bildirim - $arg1';
  }

  @override
  String get exitTitle => 'Uygulamadan çıkılsın mı?';

  @override
  String get exitMessage => 'Çıkmak istediğine emin misin?';

  @override
  String get btnExit => 'Çık';

  @override
  String get homeSectionConsent => 'Rıza (UMP) testi';

  @override
  String get homeSectionFcm => 'Bildirim (FCM) testi';

  @override
  String get consentForceEea => 'AEA bölgesini zorla (yalnızca hata ayıklama)';

  @override
  String get consentReset => 'Rızayı sıfırla';

  @override
  String get consentResetDone =>
      'Rıza sıfırlandı — formu görmek için tekrar topla';

  @override
  String get consentGather => 'Rıza topla (gerekirse formu göster)';

  @override
  String consentGatherResult(String arg1) {
    return 'Rıza tamamlandı — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Gizlilik seçenekleri formu';

  @override
  String get fcmGetToken => 'FCM jetonunu al';

  @override
  String get fcmTokenCopied =>
      'FCM jetonu panoya kopyalandı (tam jeton logcat\'te)';

  @override
  String get fcmTokenFailed => 'FCM jetonu alınamadı';

  @override
  String get fcmNotConfigured =>
      'Firebase yapılandırılmadı — app/google-services.json ekle';

  @override
  String get fcmRequestPermission => 'Bildirim izni iste';

  @override
  String get notifPermissionGranted => 'Bildirim izni verildi';

  @override
  String get notifPermissionDenied => 'Bildirim izni reddedildi';

  @override
  String get notifPermissionNotNeeded => 'Android 13 altında gerekmez';

  @override
  String get adAttribution => 'Reklam';

  @override
  String get testAdLoading => 'Reklam yükleniyor…';

  @override
  String get testAdLoadFailed => 'Reklam yüklenemedi';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Kazanılan ödül: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
