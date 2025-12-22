import 'package:get/get.dart';
import '../controllers/ui_tools_controller.dart';

class UiToolsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UiToolsController>(() => UiToolsController());
  }
}
