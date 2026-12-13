import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferences dùng chung (Android: SharedPreferences, iOS: NSUserDefaults).
/// Gọi [init] 1 lần trong main() trước runApp.
class Prefs {
  Prefs._();

  static late final SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get instance => _prefs;
}

/// Trạng thái "đã qua luồng mở app đầu tiên".
///
/// Chỉ set khi user bấm Play ở màn Start. Các lần mở app sau, Splash đi thẳng Home.
class OnboardingPrefs {
  OnboardingPrefs._();

  static const _keyCompleted = 'onboarding_completed';

  static bool get isCompleted => Prefs.instance.getBool(_keyCompleted) ?? false;

  static Future<void> setCompleted() => Prefs.instance.setBool(_keyCompleted, true);
}
