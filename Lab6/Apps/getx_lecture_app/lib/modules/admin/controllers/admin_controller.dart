import 'package:get/get.dart';

class AdminController extends GetxController {
  final RxInt adminVisits = 0.obs;

  @override
  void onReady() {
    super.onReady();
    adminVisits.value++;
  }
}
