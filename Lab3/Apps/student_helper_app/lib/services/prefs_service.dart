import 'package:shared_preferences/shared_preferences.dart';

class PrefsKeys {
  static const String username = 'username';
  static const String phone = 'phone';
  static const String department = 'department';
  static const String level = 'level';
  static const String section = 'section';
  static const String agree = 'agree';
}

class PrefsService {
  static Future<void> saveUserData({
    required String username,
    required String phone,
    required String department,
    required String level,
    required String section,
    required bool agree,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(PrefsKeys.username, username);
    await prefs.setString(PrefsKeys.phone, phone);
    await prefs.setString(PrefsKeys.department, department);
    await prefs.setString(PrefsKeys.level, level);
    await prefs.setString(PrefsKeys.section, section);
    await prefs.setBool(PrefsKeys.agree, agree);
  }

  static Future<Map<String, dynamic>> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      PrefsKeys.username: prefs.getString(PrefsKeys.username),
      PrefsKeys.phone: prefs.getString(PrefsKeys.phone),
      PrefsKeys.department: prefs.getString(PrefsKeys.department),
      PrefsKeys.level: prefs.getString(PrefsKeys.level),
      PrefsKeys.section: prefs.getString(PrefsKeys.section),
      PrefsKeys.agree: prefs.getBool(PrefsKeys.agree) ?? false,
    };
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
