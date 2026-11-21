import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class PrefService {
  PrefService._();

  static SharedPreferences? _pref;

  // Initialize
  static Future<void> init() async {
    _pref ??= await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    if (_pref == null) {
      throw Exception('Call Preference.init() before using Preference.');
    }
    return _pref!;
  }

  static bool get isAvailable => _pref != null;

  // Keys
  static const String _user = 'user';
  static const String _token = 'token';
  static const String _isLogin = 'is_login';
  static const String _language = 'language';
  static const String _isFirstTime = 'is_first_time';
  static const String _isDarkMode = 'is_dark_mode';

  // Login
  static bool get isLogin => _instance.getBool(_isLogin) ?? false;

  static Future<void> setLogin(bool value) async {
    await _instance.setBool(_isLogin, value);
  }

  // Token
  static String get token => _instance.getString(_token) ?? '';

  static Future<void> setToken(String value) async {
    await _instance.setString(_token, value);
  }

  // User
  static Map<String, dynamic>? get user {
    final data = _instance.getString(_user);

    if (data == null || data.isEmpty) return null;

    try {
      return jsonDecode(data) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  static Future<void> setUser(Map<String, dynamic> value) async {
    await _instance.setString(_user, jsonEncode(value));
  }

  // Language
  static String get language => _instance.getString(_language) ?? 'en';

  static Future<void> setLanguage(String value) async {
    await _instance.setString(_language, value);
  }

  // First Time
  static bool get isFirstTime => _instance.getBool(_isFirstTime) ?? true;

  static Future<void> setFirstTime(bool value) async {
    await _instance.setBool(_isFirstTime, value);
  }

  // Dark Mode
  static bool get isDarkMode => _instance.getBool(_isDarkMode) ?? false;

  static Future<void> setDarkMode(bool value) async {
    await _instance.setBool(_isDarkMode, value);
  }

  // Generic String
  static String getString(String key, {String defaultValue = ''}) {
    return _instance.getString(key) ?? defaultValue;
  }

  static Future<void> setString(String key, String value) async {
    await _instance.setString(key, value);
  }

  // Generic Int
  static int getInt(String key, {int defaultValue = 0}) {
    return _instance.getInt(key) ?? defaultValue;
  }

  static Future<void> setInt(String key, int value) async {
    await _instance.setInt(key, value);
  }

  // Generic Bool
  static bool getBool(String key, {bool defaultValue = false}) {
    return _instance.getBool(key) ?? defaultValue;
  }

  static Future<void> setBool(String key, bool value) async {
    await _instance.setBool(key, value);
  }

  // Generic Double
  static double getDouble(String key, {double defaultValue = 0.0}) {
    return _instance.getDouble(key) ?? defaultValue;
  }

  static Future<void> setDouble(String key, double value) async {
    await _instance.setDouble(key, value);
  }

  // String List
  static List<String> getStringList(String key) {
    return _instance.getStringList(key) ?? [];
  }

  static Future<void> setStringList(String key, List<String> value) async {
    await _instance.setStringList(key, value);
  }

  // Check Key
  static bool containsKey(String key) {
    return _instance.containsKey(key);
  }

  // Remove Single Key
  static Future<void> remove(String key) async {
    await _instance.remove(key);
  }

  // Logout
  static Future<void> logout() async {
    await _instance.remove(_user);
    await _instance.remove(_token);
    await _instance.setBool(_isLogin, false);
  }

  // Clear All
  static Future<void> clear() async {
    await _instance.clear();
  }
}
