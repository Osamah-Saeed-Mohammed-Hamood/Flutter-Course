import 'package:get/get.dart';

class GetXDemoController extends GetxController {
  final RxInt a = 0.obs;
  final RxInt b = 0.obs;

  int get sum => a.value + b.value;

  void incA() => a.value++;
  void incB() => b.value++;
  void reset() {
    a.value = 0;
    b.value = 0;
  }
}
