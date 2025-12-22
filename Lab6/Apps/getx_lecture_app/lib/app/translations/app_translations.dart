import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': {
          'app_title': 'GetX Lecture Demo',
          'login_title': 'Choose login type',
          'login_user': 'Login as User',
          'login_admin': 'Login as Admin',
          'home_title': 'Home',
          'admin_title': 'Admin Dashboard',
          'counter_title': 'Counter (GetBuilder + DI)',
          'language_title': 'Language',
          'logout': 'Logout',
          'open_counter': 'Open Counter',
          'open_language': 'Change Language',
          'welcome': 'Welcome',
          'role_user': 'User',
          'role_admin': 'Admin',
          'current_language': 'Current language',
          'arabic': 'Arabic',
          'english': 'English',
          'visits': 'Visits',
          'admin_visits': 'Admin visits',
        },
        'ar': {
          'app_title': 'تطبيق شرح GetX',
          'login_title': 'اختر نوع تسجيل الدخول',
          'login_user': 'تسجيل دخول users',
          'login_admin': 'تسجيل دخول admin',
          'home_title': 'الرئيسية',
          'admin_title': 'لوحة admin',
          'counter_title': 'عداد (GetBuilder + DI)',
          'language_title': 'اللغة',
          'logout': 'تسجيل خروج',
          'open_counter': 'افتح العداد',
          'open_language': 'تغيير اللغة',
          'welcome': 'أهلاً بك',
          'role_user': 'مستخدم',
          'role_admin': 'مدير',
          'current_language': 'اللغة الحالية',
          'arabic': 'العربية',
          'english': 'الإنجليزية',
          'visits': 'عدد الزيارات',
          'admin_visits': 'زيارات المدير',
        }
      };
}
