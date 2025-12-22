import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../modules/auth/controllers/auth_controller.dart';
import '../../../modules/settings/controllers/locale_controller.dart';
import '../../data/services/app_storage.dart';

class InitialBinding {
  /// We keep this async so we can await SharedPreferences.getInstance()
  /// (similar to what was shown in the lecture screenshots).
  Future<void> dependenciesAsync() async {
    // 1) Create SharedPreferences once and inject it (service-like).
    final prefs = await SharedPreferences.getInstance();
    final storage = AppStorage(prefs);
    Get.put<AppStorage>(storage, permanent: true);

    // 2) Controllers that should live for app lifetime:
    Get.put<AuthController>(AuthController(storage), permanent: true);
    Get.put<LocaleController>(LocaleController(storage), permanent: true);
  }
}
