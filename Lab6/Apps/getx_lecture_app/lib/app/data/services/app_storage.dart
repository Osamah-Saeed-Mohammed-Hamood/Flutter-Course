import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  AppStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _kRole = 'role';
  static const _kLang = 'lang';

  String? getRole() => _prefs.getString(_kRole);
  Future<void> setRole(String? role) async {
    if (role == null) {
      await _prefs.remove(_kRole);
    } else {
      await _prefs.setString(_kRole, role);
    }
  }

  String? getLang() => _prefs.getString(_kLang);
  Future<void> setLang(String code) async => _prefs.setString(_kLang, code);

  Future<void> clearAll() async => _prefs.clear();
}
