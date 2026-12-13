import 'dart:ui';

/// 1 ngôn ngữ trên màn Language.
///
/// [code]: `<ngôn ngữ>` hoặc `<ngôn ngữ>_<vùng>` (vd "vi", "pt_BR", "zh_TW"); mã BCP-47 hiện đại
/// ("id" Indonesia, "he" Hebrew) - khác bản Android dùng mã legacy "in" / "iw".
/// [endonym]: tên viết bằng chính ngôn ngữ đó. [english]: dòng phụ. [flag]: tên file trong assets/images.
class AppLanguage {
  const AppLanguage(this.code, this.endonym, this.english, this.flag);

  final String code;
  final String endonym;
  final String english;
  final String flag;

  String get flagAsset => 'assets/images/$flag.svg';

  Locale get locale => localeForCode(code);
}

Locale localeForCode(String code) {
  final parts = code.split('_');
  return parts.length == 2 ? Locale(parts[0], parts[1]) : Locale(code);
}

/// 46 ngôn ngữ, cùng danh sách với AdmobBase. Bản dịch ở lib/l10n/app_<code>.arb; các biến thể
/// pt_BR, es_MX, ur_PK, ar_AE, ar_SA dùng bản dịch của ngôn ngữ gốc.
const appLanguages = <AppLanguage>[
  AppLanguage('en', 'English', 'English', 'ic_flag_uk'),
  AppLanguage('hi', 'हिंदी', 'Hindi', 'ic_flag_india'),
  AppLanguage('fr', 'Français', 'French', 'ic_flag_france'),
  AppLanguage('es', 'Español', 'Spanish', 'ic_flag_spain'),
  AppLanguage('pt', 'Português', 'Portuguese', 'ic_flag_portugal'),
  AppLanguage('ar', 'العربية', 'Arabic', 'ic_flag_arab'),
  AppLanguage('bg', 'Български', 'Bulgarian', 'ic_flag_bulgary'),
  AppLanguage('cs', 'Čeština', 'Czech', 'ic_flag_czech'),
  AppLanguage('da', 'Dansk', 'Danish', 'ic_flag_denmark'),
  AppLanguage('de', 'Deutsch', 'German', 'ic_flag_germany'),
  AppLanguage('el', 'Ελληνικά', 'Greek', 'ic_flag_greek'),
  AppLanguage('fa', 'فارسی', 'Persian', 'ic_flag_iran'),
  AppLanguage('fi', 'Suomi', 'Finnish', 'ic_flag_finland'),
  AppLanguage('fil', 'Filipino', 'Filipino', 'ic_flag_filipino'),
  AppLanguage('gu', 'ગુજરાતી', 'Gujarati', 'ic_flag_india'),
  AppLanguage('hu', 'Magyar', 'Hungarian', 'ic_flag_hungary'),
  AppLanguage('id', 'Bahasa Indonesia', 'Indonesian', 'ic_flag_indonesia'),
  AppLanguage('it', 'Italiano', 'Italian', 'ic_flag_italy'),
  AppLanguage('he', 'עברית', 'Hebrew', 'ic_flag_israel'),
  AppLanguage('ja', '日本語', 'Japanese', 'ic_flag_japan'),
  AppLanguage('kn', 'ಕನ್ನಡ', 'Kannada', 'ic_flag_india'),
  AppLanguage('ko', '한국어', 'Korean', 'ic_flag_south_korea'),
  AppLanguage('ml', 'മലയാളം', 'Malayalam', 'ic_flag_india'),
  AppLanguage('mr', 'मराठी', 'Marathi', 'ic_flag_india'),
  AppLanguage('ms', 'Melayu', 'Malay', 'ic_flag_malaysia'),
  AppLanguage('nl', 'Nederlands', 'Dutch', 'ic_flag_netherlands'),
  AppLanguage('pa', 'ਪੰਜਾਬੀ', 'Punjabi', 'ic_flag_pakistan'),
  AppLanguage('pl', 'Polski', 'Polish', 'ic_flag_poland'),
  AppLanguage('ro', 'Română', 'Romanian', 'ic_flag_romania'),
  AppLanguage('ru', 'Русский язык', 'Russian', 'ic_flag_russia'),
  AppLanguage('sr', 'Српски', 'Serbian', 'ic_flag_serbia'),
  AppLanguage('sv', 'Svenska', 'Swedish', 'ic_flag_sweden'),
  AppLanguage('ta', 'தமிழ்', 'Tamil', 'ic_flag_india'),
  AppLanguage('te', 'తెలుగు', 'Telugu', 'ic_flag_india'),
  AppLanguage('th', 'ไทย', 'Thai', 'ic_flag_thailand'),
  AppLanguage('tr', 'Türkçe', 'Turkish', 'ic_flag_turkey'),
  AppLanguage('uk', 'Українська', 'Ukrainian', 'ic_flag_ukraine'),
  AppLanguage('ur', 'اردو', 'Urdu', 'ic_flag_pakistan'),
  AppLanguage('zh', '简体中文', 'Chinese (Simplified)', 'ic_flag_china'),
  AppLanguage('zh_TW', '繁體中文', 'Chinese (Traditional)', 'ic_flag_taiwan'),
  AppLanguage('vi', 'Tiếng Việt', 'Vietnamese', 'ic_flag_vietnam'),
  AppLanguage('pt_BR', 'Brasil', 'Portuguese (Brazil)', 'ic_flag_brazil'),
  AppLanguage('es_MX', 'México', 'Spanish (Mexico)', 'ic_flag_mexico'),
  AppLanguage('ur_PK', 'پاکستان', 'Urdu (Pakistan)', 'ic_flag_pakistan'),
  AppLanguage('ar_AE', 'الإمارات العربية المتحدة', 'Arabic (UAE)', 'ic_flag_uae'),
  AppLanguage('ar_SA', 'المملكة العربية السعودية', 'Arabic (Saudi Arabia)', 'ic_flag_arab'),
];
