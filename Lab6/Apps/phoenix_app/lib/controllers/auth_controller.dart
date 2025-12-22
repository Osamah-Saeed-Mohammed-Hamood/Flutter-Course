import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  late SharedPreferences prefs;

  @override
  void onInit() async {
    super.onInit();
    prefs = await SharedPreferences.getInstance();
  }

  void login(String role) async {
    // [cite: 391] حفظ نوع المستخدم (admin/users)
    await prefs.setString("role", role);
    
    // التوجيه بناءً على الصلاحية
    if (role == "admin") {
      Get.offNamed("/admin");
    } else {
      Get.offNamed("/home");
    }
  }

  void logout() async {
    await prefs.clear(); // [cite: 411] مسح البيانات
    Get.offAllNamed("/login");
  }
}