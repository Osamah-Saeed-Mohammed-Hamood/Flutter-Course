import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // lazyPut = create when first requested via Get.find()
    // fenix = if disposed, it will be re-created on next use.
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
  }
}
