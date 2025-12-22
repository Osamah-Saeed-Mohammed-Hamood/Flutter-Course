import 'package:get/get.dart';

class CounterController extends GetxController {
  int manualCounter = 0;

  // Reactive counter for comparison
  final RxInt reactiveCounter = 0.obs;

  void incManual() {
    manualCounter++;
    update(); // required for GetBuilder
  }

  void decManual() {
    manualCounter--;
    update();
  }

  void incReactive() => reactiveCounter.value++;
  void decReactive() => reactiveCounter.value--;
}
