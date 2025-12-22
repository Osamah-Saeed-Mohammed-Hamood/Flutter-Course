import 'package:get/get.dart';

import '../../modules/admin/bindings/admin_binding.dart';
import '../../modules/counter/bindings/counter_binding.dart';
import '../../modules/home/bindings/home_binding.dart';
import '../../modules/settings/bindings/settings_binding.dart';
import '../middleware/auth_middleware.dart';
import '../routes/app_routes.dart';
import '../../modules/admin/views/admin_view.dart';
import '../../modules/counter/views/counter_view.dart';
import '../../modules/home/views/home_view.dart';
import '../../modules/settings/views/language_view.dart';
import '../../modules/auth/views/login_view.dart';

class AppPages {
  static const initial = AppRoutes.login;

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.admin,
      page: () => const AdminView(),
      binding: AdminBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.counter,
      page: () => const CounterView(),
      binding: CounterBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.language,
      page: () => const LanguageView(),
      binding: SettingsBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
