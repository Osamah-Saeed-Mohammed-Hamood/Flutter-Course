import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/data/services/app_storage.dart';

class AuthController extends GetxController {
  AuthController(this._storage);

  final AppStorage _storage;

  String? get role => _storage.getRole();

  Future<void> loginAsUser() async {
    await _storage.setRole('user');
    Get.offAllNamed(AppRoutes.home);
  }

  Future<void> loginAsAdmin() async {
    await _storage.setRole('admin');
    Get.offAllNamed(AppRoutes.admin);
  }

  Future<void> logout() async {
    await _storage.setRole(null);
    Get.offAllNamed(AppRoutes.login);
  }
}
