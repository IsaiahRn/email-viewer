import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class _Keys {
  static const themeMode = 'theme_mode';
}

class UserStorageHelper {
  static FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  UserStorageHelper(secureStorage);

  static Future<String?> readValue(String key) => secureStorage.read(key: key);

  static Future<void> writeValue(String key, String value) =>
      secureStorage.write(key: key, value: value);

  static Future<String?> get themeMode async =>
      await readValue(_Keys.themeMode);

  static Future<void> setThemeMode(String value) async => await writeValue(
        _Keys.themeMode,
        value,
      );
}
