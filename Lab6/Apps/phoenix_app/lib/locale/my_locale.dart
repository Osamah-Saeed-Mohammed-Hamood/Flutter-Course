import 'package:get/get.dart';

// [cite: 188] تطبيق لمفهوم الترجمة
class MyLocale implements Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        "ar": {
          "login_title": "تسجيل الدخول",
          "login_user": "دخول كمستخدم",
          "login_admin": "دخول كمسؤول",
          "home_title": "الرئيسية",
          "welcome": "أهلاً بك يا",
          "settings": "الإعدادات",
          "change_lang": "تغيير اللغة",
          "logout": "تسجيل خروج",
          "admin_panel": "لوحة تحكم المسؤول",
          "admin_msg": "هذه الصفحة خاصة بالمدراء فقط",
        },
        "en": {
          "login_title": "Login",
          "login_user": "Login as User",
          "login_admin": "Login as Admin",
          "home_title": "Home",
          "welcome": "Welcome",
          "settings": "Settings",
          "change_lang": "Change Language",
          "logout": "Logout",
          "admin_panel": "Admin Panel",
          "admin_msg": "This page is for Admins only",
        },
      };
}