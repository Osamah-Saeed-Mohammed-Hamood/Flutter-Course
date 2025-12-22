import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/lang_controller.dart';

// [cite: 153] تجميع الحقن في مكان واحد
class AppBindings extends Bindings {
  @override
  void dependencies() {
    // [cite: 56] LazyPut: لا يتم إنشاء الكنترولر إلا عند الحاجة
    Get.lazyPut(() => AuthController(), fenix: true);
    Get.lazyPut(() => LangController(), fenix: true);
  }
}