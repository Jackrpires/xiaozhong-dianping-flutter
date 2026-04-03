import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // 保存用户
  static Future<void> saveUser(User user) async {
    await _prefs?.setString('user', jsonEncode(user.toJson()));
  }

  // 获取用户
  static User? getUser() {
    final userStr = _prefs?.getString('user');
    if (userStr == null) return null;
    try {
      return User.fromJson(jsonDecode(userStr));
    } catch (e) {
      return null;
    }
  }

  // 清除用户
  static Future<void> clearUser() async {
    await _prefs?.remove('user');
  }

  // 保存主题设置
  static Future<void> saveThemeMode(bool isDark) async {
    await _prefs?.setBool('isDarkMode', isDark);
  }

  // 获取主题设置
  static bool getIsDarkMode() {
    return _prefs?.getBool('isDarkMode') ?? false;
  }
}