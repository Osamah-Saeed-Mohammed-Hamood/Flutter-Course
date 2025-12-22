import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class HomeController extends GetxController {
  void goToManualCounter() => Get.toNamed(Routes.counterManual);

  void goToReactiveTasks() => Get.toNamed(Routes.reactiveTasks);

  void goToGetXWidgetDemo() => Get.toNamed(Routes.getxWidgetDemo);

  void goToUiTools() => Get.toNamed(Routes.uiTools);

  // Routing examples:
  void resetToHome() => Get.offAllNamed(Routes.home);
}
