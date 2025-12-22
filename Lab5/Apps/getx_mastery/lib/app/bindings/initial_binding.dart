import 'package:get/get.dart';

import '../../data/services/storage_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Global dependencies (Dependency Injection)
    Get.put<StorageService>(StorageService(), permanent: true);
  }
}
