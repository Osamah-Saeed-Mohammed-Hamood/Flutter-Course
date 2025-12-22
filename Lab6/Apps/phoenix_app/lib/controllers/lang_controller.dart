import 'dart:ui';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// [cite: 216] متحكم اللغة مع حفظ الإعدادات
class LangController extends GetxController {
  late SharedPreferences prefs;
  
  // لغة الجهاز الافتراضية كبداية
  Locale initialLang = Get.deviceLocale ?? const Locale('ar');

  @override
  void onInit() async {
    super.onInit();
    prefs = await SharedPreferences.getInstance();
    // [cite: 223] التحقق مما إذا كان هناك لغة محفوظة
    String? langCode = prefs.getString("lang");
    if (langCode != null) {
      initialLang = Locale(langCode);
      Get.updateLocale(initialLang);
    }
  }

  void changeLang(String codeLang) {
    Locale locale = Locale(codeLang);
    prefs.setString("lang", codeLang); // حفظ في الكاش
    Get.updateLocale(locale); // تحديث فوري
  }
}