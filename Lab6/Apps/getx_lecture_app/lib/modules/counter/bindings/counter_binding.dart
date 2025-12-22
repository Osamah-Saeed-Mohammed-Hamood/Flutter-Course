import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterBinding extends Bindings {
  @override
  void dependencies() {
    // Here we demonstrate the usual DI style for screen controller.
    // Change to Get.put(...) if you want it to be created immediately.
    Get.lazyPut<CounterController>(() => CounterController(), fenix: true);
  }
}
