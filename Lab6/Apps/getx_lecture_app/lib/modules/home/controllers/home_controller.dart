import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxInt visits = 0.obs;

  @override
  void onReady() {
    super.onReady();
    visits.value++;
  }
}
