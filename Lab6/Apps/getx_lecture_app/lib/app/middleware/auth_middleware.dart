import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';
import '../data/services/app_storage.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final storage = Get.find<AppStorage>();
    final role = storage.getRole();

    // Not logged in -> always go to login
    if (role == null || role.isEmpty) {
      return const RouteSettings(name: AppRoutes.login);
    }

    // Logged in as admin -> block user routes if you want (optional)
    if (route == AppRoutes.home && role == 'admin') {
      return const RouteSettings(name: AppRoutes.admin);
    }

    // Logged in as user -> block admin route
    if (route == AppRoutes.admin && role != 'admin') {
      return const RouteSettings(name: AppRoutes.home);
    }

    return null;
  }
}
