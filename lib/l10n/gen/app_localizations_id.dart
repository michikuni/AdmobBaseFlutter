// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get splashLoading => 'Memuat ...';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageSubtitle => 'Pilih bahasa Anda';

  @override
  String get languageLoading => 'Memuat data bahasa…';

  @override
  String get languageApplying => 'Menerapkan bahasa…';

  @override
  String get languageApplied => 'Perubahan diterapkan!';

  @override
  String get onboarding1Title => 'Selamat datang';

  @override
  String get onboarding1Desc =>
      'Sekilas tentang hal yang bisa Anda lakukan dengan aplikasi ini.';

  @override
  String get onboarding2Title => 'Semua di satu tempat';

  @override
  String get onboarding2Desc =>
      'Temukan yang Anda butuhkan dengan cepat dan lanjutkan dari terakhir kali.';

  @override
  String get onboardingTitle => 'Game apa yang Anda mainkan?';

  @override
  String get onboardingSubtitle => 'Pilih minimal satu untuk lanjut';

  @override
  String get btnContinue => 'Lanjutkan';

  @override
  String get btnNext => 'Berikutnya';

  @override
  String get btnDone => 'Selesai';

  @override
  String get startTitle => 'Semua sudah siap!';

  @override
  String get startSubtitle => 'Ketuk Main untuk memulai.';

  @override
  String get btnPlay => 'Main';

  @override
  String get homeAdTestTitle => 'Pengujian Iklan';

  @override
  String get homeAdTestSubtitle =>
      'Ketuk tombol untuk memuat dan melihat pratinjau tiap format iklan';

  @override
  String get homeSectionFullscreen => 'Iklan layar penuh';

  @override
  String get homeSectionInline => 'Iklan sebaris';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Interstitial';

  @override
  String get adTypeRewarded => 'Berhadiah';

  @override
  String get adTypeRewardedInterstitial => 'Interstitial Berhadiah';

  @override
  String get adTypeAppOpen => 'Buka Aplikasi';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Native (Sedang)';

  @override
  String get adTypeNativeHorizontal => 'Native (Horizontal)';

  @override
  String get adTypeNativeVideo => 'Native (Video)';

  @override
  String get btnCancel => 'Batal';

  @override
  String get cdBack => 'Kembali';

  @override
  String get cdClose => 'Tutup';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get cdSettings => 'Setelan';

  @override
  String get settingsTerms => 'Ketentuan Layanan';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get settingsRate => 'Beri Rating';

  @override
  String get settingsShare => 'Bagikan Aplikasi';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsFeedback => 'Masukan';

  @override
  String get settingsPrivacyOptions => 'Opsi Privasi';

  @override
  String settingsVersion(String arg1) {
    return 'Versi $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Coba $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Masukan - $arg1';
  }

  @override
  String get exitTitle => 'Keluar dari aplikasi?';

  @override
  String get exitMessage => 'Yakin ingin keluar?';

  @override
  String get btnExit => 'Keluar';

  @override
  String get homeSectionConsent => 'Pengujian persetujuan (UMP)';

  @override
  String get homeSectionFcm => 'Pengujian push (FCM)';

  @override
  String get consentForceEea => 'Paksa wilayah EEA (khusus debug)';

  @override
  String get consentReset => 'Reset persetujuan';

  @override
  String get consentResetDone =>
      'Persetujuan direset — kumpulkan lagi untuk melihat formulir';

  @override
  String get consentGather =>
      'Kumpulkan persetujuan (tampilkan formulir bila perlu)';

  @override
  String consentGatherResult(String arg1) {
    return 'Persetujuan selesai — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulir opsi privasi';

  @override
  String get fcmGetToken => 'Dapatkan token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM disalin ke papan klip (token lengkap ada di logcat)';

  @override
  String get fcmTokenFailed => 'Gagal mendapatkan token FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase belum dikonfigurasi — tambahkan app/google-services.json';

  @override
  String get fcmRequestPermission => 'Minta izin notifikasi';

  @override
  String get notifPermissionGranted => 'Izin notifikasi diberikan';

  @override
  String get notifPermissionDenied => 'Izin notifikasi ditolak';

  @override
  String get notifPermissionNotNeeded => 'Tidak diperlukan di bawah Android 13';

  @override
  String get adAttribution => 'Iklan';

  @override
  String get testAdLoading => 'Memuat iklan…';

  @override
  String get testAdLoadFailed => 'Gagal memuat iklan';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Hadiah diperoleh: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
