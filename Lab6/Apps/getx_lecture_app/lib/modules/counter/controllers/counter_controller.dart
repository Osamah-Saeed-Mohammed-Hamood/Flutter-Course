import 'package:get/get.dart';

class CounterController extends GetxController {
  int counter = 0;

  void increment() {
    counter++;
    update(); // GetBuilder will rebuild when update() is called.
  }

  void decrement() {
    counter--;
    update();
  }
}
