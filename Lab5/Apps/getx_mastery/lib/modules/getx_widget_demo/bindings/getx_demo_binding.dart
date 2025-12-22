import 'package:get/get.dart';
import '../controllers/getx_demo_controller.dart';

class GetXDemoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GetXDemoController>(() => GetXDemoController());
  }
}
