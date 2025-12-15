import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  Future<void> saveUserData(String name, bool isStudent) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', name);
    await prefs.setBool('isStudent', isStudent);
  }

  Future<Map<String, dynamic>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    String? name = prefs.getString('username');
    bool? isStudent = prefs.getBool('isStudent');
    return {'username': name, 'isStudent': isStudent};
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}