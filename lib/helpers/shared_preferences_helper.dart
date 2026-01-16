import 'package:shared_preferences/shared_preferences.dart';

abstract class _Keys {
  static const currentLanguage = 'current_language';
}

class SharedPreferencesHelper {
  SharedPreferences? _instance;

  Future<void> init() async {
    _instance = await SharedPreferences.getInstance();
  }

  /// Getters
  Future<String> get currentLanguage async {
    if (_instance == null) await init();
    return _instance?.getString(_Keys.currentLanguage) ?? 'ENGLISH';
  }

  /// Setters
  Future<void> setLanguage(String value) async {
    if (_instance == null) await init();
    _instance?.setString(_Keys.currentLanguage, value);
  }
}
