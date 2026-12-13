import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../storage/prefs.dart';
import 'app_language.dart';

/// Ngôn ngữ đang áp dụng (code trong [appLanguages]). Đổi -> MaterialApp relocalize ngay, không
/// dựng lại luồng từ Splash (giống ProvideAppLocale bên AdmobBase), cả Android lẫn iOS.
class LocaleCubit extends Cubit<String> {
  LocaleCubit() : super(LocaleRepository.resolveInitialCode());

  void select(String code) {
    LocaleRepository.saveCode(code);
    emit(code);
  }
}

/// Lưu / đọc ngôn ngữ user đã chọn và suy ra ngôn ngữ khởi tạo + thứ tự hiển thị.
class LocaleRepository {
  LocaleRepository._();

  static const _keyLang = 'language_code';
  static const _deviceLanguageIndex = 3;

  static String? get savedCode => Prefs.instance.getString(_keyLang);

  static Future<void> saveCode(String code) => Prefs.instance.setString(_keyLang, code);

  /// Đã chọn trước đó -> dùng lại; chưa -> khớp ngôn ngữ máy, mặc định English.
  static String resolveInitialCode() {
    final saved = savedCode;
    if (saved != null && appLanguages.any((l) => l.code == saved)) return saved;
    return _findSystemLanguage()?.code ?? 'en';
  }

  /// Ngôn ngữ máy luôn đứng thứ 4 (như BaseXml), chỉ so mã ngôn ngữ (máy pt-BR đưa "pt" lên).
  static List<AppLanguage> languagesForDisplay() {
    final pinned = _findDeviceLanguage();
    if (pinned == null) return appLanguages;
    return [...appLanguages.where((l) => l != pinned)]..insert(_deviceLanguageIndex, pinned);
  }

  /// Dòng được gợi ý tap ở Choose Language: ngôn ngữ máy, không khớp thì dòng đầu.
  static String suggestedLanguageCode() => (_findDeviceLanguage() ?? appLanguages.first).code;

  /// Locale hệ thống thật (không bị ngôn ngữ trong app đè).
  static Locale get _system => PlatformDispatcher.instance.locale;

  static String _normalize(String lang) => switch (lang) { 'in' => 'id', 'iw' => 'he', _ => lang };

  static AppLanguage? _findDeviceLanguage() {
    final lang = _normalize(_system.languageCode);
    for (final l in appLanguages) {
      if (l.locale.languageCode == lang) return l;
    }
    return null;
  }

  static AppLanguage? _findSystemLanguage() {
    final lang = _normalize(_system.languageCode);
    final country = _system.countryCode;
    // zh-Hant (iOS hay trả script thay vì vùng) -> phồn thể
    final isTraditionalChinese = lang == 'zh' && (_system.scriptCode == 'Hant' || country == 'TW' || country == 'HK');
    final full = isTraditionalChinese ? 'zh_TW' : '${lang}_$country';
    for (final l in appLanguages) {
      if (l.code == full) return l;
    }
    for (final l in appLanguages) {
      if (l.code == lang) return l;
    }
    return _findDeviceLanguage();
  }
}
