// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get splashLoading => 'Memuatkan ...';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageSubtitle => 'Pilih bahasa anda';

  @override
  String get languageLoading => 'Memuatkan data bahasa…';

  @override
  String get languageApplying => 'Menggunakan bahasa…';

  @override
  String get languageApplied => 'Perubahan digunakan!';

  @override
  String get onboarding1Title => 'Selamat datang';

  @override
  String get onboarding1Desc =>
      'Imbasan pantas tentang perkara yang boleh anda lakukan dengan apl ini.';

  @override
  String get onboarding2Title => 'Semua di satu tempat';

  @override
  String get onboarding2Desc =>
      'Cari perkara yang anda perlukan dengan pantas dan sambung semula dari tempat terakhir.';

  @override
  String get onboardingTitle => 'Permainan apa yang anda main?';

  @override
  String get onboardingSubtitle =>
      'Pilih sekurang-kurangnya satu untuk teruskan';

  @override
  String get btnContinue => 'Teruskan';

  @override
  String get btnNext => 'Seterusnya';

  @override
  String get btnDone => 'Selesai';

  @override
  String get startTitle => 'Semua sudah sedia!';

  @override
  String get startSubtitle => 'Ketik Main untuk bermula.';

  @override
  String get btnPlay => 'Main';

  @override
  String get homeAdTestTitle => 'Ujian Iklan';

  @override
  String get homeAdTestSubtitle =>
      'Ketik butang untuk memuatkan dan pratonton setiap format iklan';

  @override
  String get homeSectionFullscreen => 'Iklan skrin penuh';

  @override
  String get homeSectionInline => 'Iklan dalam baris';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstisial';

  @override
  String get adTypeRewarded => 'Berganjaran';

  @override
  String get adTypeRewardedInterstitial => 'Interstisial Berganjaran';

  @override
  String get adTypeAppOpen => 'Buka Apl';

  @override
  String get adTypeBanner => 'Sepanduk';

  @override
  String get adTypeNativeMedium => 'Asli (Sederhana)';

  @override
  String get adTypeNativeHorizontal => 'Asli (Mendatar)';

  @override
  String get adTypeNativeVideo => 'Asli (Video)';

  @override
  String get btnCancel => 'Batal';

  @override
  String get cdBack => 'Kembali';

  @override
  String get cdClose => 'Tutup';

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get cdSettings => 'Tetapan';

  @override
  String get settingsTerms => 'Terma Perkhidmatan';

  @override
  String get settingsPrivacyPolicy => 'Dasar Privasi';

  @override
  String get settingsRate => 'Nilai Apl';

  @override
  String get settingsShare => 'Kongsi Apl';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsFeedback => 'Maklum Balas';

  @override
  String get settingsPrivacyOptions => 'Pilihan Privasi';

  @override
  String settingsVersion(String arg1) {
    return 'Versi $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Cuba $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Maklum Balas - $arg1';
  }

  @override
  String get exitTitle => 'Keluar dari apl?';

  @override
  String get exitMessage => 'Anda pasti mahu keluar?';

  @override
  String get btnExit => 'Keluar';

  @override
  String get homeSectionConsent => 'Ujian persetujuan (UMP)';

  @override
  String get homeSectionFcm => 'Ujian tolak (FCM)';

  @override
  String get consentForceEea => 'Paksa wilayah EEA (nyahpepijat sahaja)';

  @override
  String get consentReset => 'Set semula persetujuan';

  @override
  String get consentResetDone =>
      'Persetujuan diset semula — kumpul semula untuk lihat borang';

  @override
  String get consentGather => 'Kumpul persetujuan (tunjuk borang jika perlu)';

  @override
  String consentGatherResult(String arg1) {
    return 'Persetujuan selesai — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Borang pilihan privasi';

  @override
  String get fcmGetToken => 'Dapatkan token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM disalin ke papan keratan (token penuh dalam logcat)';

  @override
  String get fcmTokenFailed => 'Gagal mendapatkan token FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase belum dikonfigurasi — tambah app/google-services.json';

  @override
  String get fcmRequestPermission => 'Minta kebenaran pemberitahuan';

  @override
  String get notifPermissionGranted => 'Kebenaran pemberitahuan diberikan';

  @override
  String get notifPermissionDenied => 'Kebenaran pemberitahuan ditolak';

  @override
  String get notifPermissionNotNeeded => 'Tidak perlu di bawah Android 13';

  @override
  String get adAttribution => 'Iklan';

  @override
  String get testAdLoading => 'Memuatkan iklan…';

  @override
  String get testAdLoadFailed => 'Gagal memuatkan iklan';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Ganjaran diperoleh: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
