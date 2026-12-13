// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get splashLoading => 'Φόρτωση ...';

  @override
  String get languageTitle => 'Γλώσσα';

  @override
  String get languageSubtitle => 'Επιλέξτε τη γλώσσα σας';

  @override
  String get languageLoading => 'Φόρτωση δεδομένων γλώσσας…';

  @override
  String get languageApplying => 'Εφαρμογή γλώσσας…';

  @override
  String get languageApplied => 'Οι αλλαγές εφαρμόστηκαν!';

  @override
  String get onboarding1Title => 'Καλώς ήρθατε';

  @override
  String get onboarding1Desc =>
      'Μια γρήγορη ματιά στις δυνατότητες της εφαρμογής.';

  @override
  String get onboarding2Title => 'Όλα σε ένα μέρος';

  @override
  String get onboarding2Desc =>
      'Βρείτε γρήγορα ό,τι χρειάζεστε και συνεχίστε από εκεί που σταματήσατε.';

  @override
  String get onboardingTitle => 'Τι παιχνίδια παίζετε;';

  @override
  String get onboardingSubtitle => 'Επιλέξτε τουλάχιστον ένα για να συνεχίσετε';

  @override
  String get btnContinue => 'Συνέχεια';

  @override
  String get btnNext => 'Επόμενο';

  @override
  String get btnDone => 'Τέλος';

  @override
  String get startTitle => 'Όλα έτοιμα!';

  @override
  String get startSubtitle => 'Πατήστε «Παίξε» για να ξεκινήσετε.';

  @override
  String get btnPlay => 'Παίξε';

  @override
  String get homeAdTestTitle => 'Δοκιμή διαφημίσεων';

  @override
  String get homeAdTestSubtitle =>
      'Πατήστε ένα κουμπί για φόρτωση και προεπισκόπηση κάθε μορφής διαφήμισης';

  @override
  String get homeSectionFullscreen => 'Διαφημίσεις πλήρους οθόνης';

  @override
  String get homeSectionInline => 'Ενσωματωμένες διαφημίσεις';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Παρεμβαλλόμενη';

  @override
  String get adTypeRewarded => 'Με επιβράβευση';

  @override
  String get adTypeRewardedInterstitial => 'Παρεμβαλλόμενη με επιβράβευση';

  @override
  String get adTypeAppOpen => 'Άνοιγμα εφαρμογής';

  @override
  String get adTypeBanner => 'Μπάνερ';

  @override
  String get adTypeNativeMedium => 'Εγγενής (μεσαία)';

  @override
  String get adTypeNativeHorizontal => 'Εγγενής (οριζόντια)';

  @override
  String get adTypeNativeVideo => 'Εγγενής (βίντεο)';

  @override
  String get btnCancel => 'Άκυρο';

  @override
  String get cdBack => 'Πίσω';

  @override
  String get cdClose => 'Κλείσιμο';

  @override
  String get settingsTitle => 'Ρυθμίσεις';

  @override
  String get cdSettings => 'Ρυθμίσεις';

  @override
  String get settingsTerms => 'Όροι χρήσης';

  @override
  String get settingsPrivacyPolicy => 'Πολιτική απορρήτου';

  @override
  String get settingsRate => 'Αξιολόγηση εφαρμογής';

  @override
  String get settingsShare => 'Κοινοποίηση εφαρμογής';

  @override
  String get settingsLanguage => 'Γλώσσα';

  @override
  String get settingsFeedback => 'Σχόλια';

  @override
  String get settingsPrivacyOptions => 'Επιλογές απορρήτου';

  @override
  String settingsVersion(String arg1) {
    return 'Έκδοση $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Δείτε το $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Σχόλια - $arg1';
  }

  @override
  String get exitTitle => 'Έξοδος από την εφαρμογή;';

  @override
  String get exitMessage => 'Σίγουρα θέλετε να βγείτε;';

  @override
  String get btnExit => 'Έξοδος';

  @override
  String get homeSectionConsent => 'Δοκιμή συγκατάθεσης (UMP)';

  @override
  String get homeSectionFcm => 'Δοκιμή push (FCM)';

  @override
  String get consentForceEea => 'Εξαναγκασμός περιοχής ΕΟΧ (μόνο debug)';

  @override
  String get consentReset => 'Επαναφορά συγκατάθεσης';

  @override
  String get consentResetDone =>
      'Η συγκατάθεση επαναφέρθηκε — συλλέξτε ξανά για να δείτε τη φόρμα';

  @override
  String get consentGather =>
      'Συλλογή συγκατάθεσης (εμφάνιση φόρμας αν απαιτείται)';

  @override
  String consentGatherResult(String arg1) {
    return 'Η συγκατάθεση ολοκληρώθηκε — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Φόρμα επιλογών απορρήτου';

  @override
  String get fcmGetToken => 'Λήψη διακριτικού FCM';

  @override
  String get fcmTokenCopied =>
      'Το διακριτικό FCM αντιγράφηκε στο πρόχειρο (πλήρες διακριτικό στο logcat)';

  @override
  String get fcmTokenFailed => 'Αποτυχία λήψης διακριτικού FCM';

  @override
  String get fcmNotConfigured =>
      'Το Firebase δεν έχει ρυθμιστεί — προσθέστε app/google-services.json';

  @override
  String get fcmRequestPermission => 'Αίτημα άδειας ειδοποιήσεων';

  @override
  String get notifPermissionGranted => 'Η άδεια ειδοποιήσεων χορηγήθηκε';

  @override
  String get notifPermissionDenied => 'Η άδεια ειδοποιήσεων απορρίφθηκε';

  @override
  String get notifPermissionNotNeeded => 'Δεν απαιτείται κάτω από Android 13';

  @override
  String get adAttribution => 'Διαφήμιση';

  @override
  String get testAdLoading => 'Φόρτωση διαφήμισης…';

  @override
  String get testAdLoadFailed => 'Αποτυχία φόρτωσης διαφήμισης';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Κερδίσατε: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
