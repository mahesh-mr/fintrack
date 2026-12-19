import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static late SharedPreferences _prefs;
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<int> getInt(String key, {int defaultValue = 0}) async {
    return _prefs.getInt(key) ?? defaultValue;
  }

  static bool getBool(String key, {bool defaultValue = false}) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  static Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  static String getString(String key, {String defaultValue = ''}) {
    return _prefs.getString(key) ?? defaultValue;
  }

  static Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  static Future<bool> setInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }

  static bool getUserLoggedIn() {
    return _prefs.getBool('isLoggedIn') ?? false;
  }

  static Future<bool> removeValue(String key) async {
    return await _prefs.remove(key);
  }

  static Future<bool> logout() async {
    try {
      await _prefs.clear();
      return true;
    } catch (e) {
      return false;
    }
  }

  // static Future<bool> logout() async {
  //   try {
  //     await Future.wait([
  //       removeValue(LocalStorageKey.USER_TOKEN_KEY),
  //       removeValue(LocalStorageKey.USER_ROLL_ID_KEY),
  //       removeValue(LocalStorageKey.USER_ROLL_TYPE_KEY),
  //       removeValue(LocalStorageKey.USER_ID_KEY),
  //       removeValue(LocalStorageKey.USER_NAME_KEY),
  //       removeValue(LocalStorageKey.USER_NUMBER_KEY),
  //       _prefs.clear(),
  //       setBool('isLoggedIn', false)
  //     ]);
  //     return true;
  //   } catch (e) {
  //     return false;
  //   }
  // }
}
