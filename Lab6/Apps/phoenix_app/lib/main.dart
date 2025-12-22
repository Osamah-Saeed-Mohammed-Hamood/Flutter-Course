import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bindings/app_bindings.dart';
import 'locale/my_locale.dart';
import 'view/login_screen.dart';
import 'view/home_screen.dart';
import 'view/admin_screen.dart';
import 'view/settings_screen.dart';
import 'controllers/lang_controller.dart';

// ميدل وير مطور قليلاً ليعمل مباشرة داخل القائمة
class GlobalMiddleware extends GetMiddleware {
  final SharedPreferences prefs;
  GlobalMiddleware(this.prefs);

  @override
  RouteSettings? redirect(String? route) {
    // [cite: 335] التحقق من الصلاحيات عند فتح التطبيق
    String? role = prefs.getString("role");
    
    // اذا كان المسار هو الجذر (صفحة الدخول)
    if (route == "/login" || route == "/") {
      if (role == "users") return const RouteSettings(name: "/home");
      if (role == "admin") return const RouteSettings(name: "/admin");
    }
    return null;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance(); // [cite: 260]

  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    // حقن متحكم اللغة مبكراً ليحدد اللغة
    Get.put(LangController()); 

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Course App',
      
      // [cite: 188] إعدادات اللغة
      translations: MyLocale(),
      locale: Get.find<LangController>().initialLang,
      fallbackLocale: const Locale('en'),

      // [cite: 153] الربط الأولي
      initialBinding: AppBindings(),

      // المسارات
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/', 
          page: () => const LoginScreen(),
          // [cite: 341] إضافة الميدل وير
          middlewares: [GlobalMiddleware(prefs)] 
        ),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
        GetPage(name: '/admin', page: () => const AdminScreen()),
        GetPage(name: '/settings', page: () => const SettingsScreen()),
      ],
    );
  }
}