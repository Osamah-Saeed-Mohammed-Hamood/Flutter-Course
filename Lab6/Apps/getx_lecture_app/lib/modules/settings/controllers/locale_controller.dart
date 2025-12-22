import 'dart:ui';

import 'package:get/get.dart';

import '../../../app/data/services/app_storage.dart';

class LocaleController extends GetxController {
  LocaleController(this._storage);

  final AppStorage _storage;

  Locale get initialLocale {
    // 1) Prefer saved language if exists.
    final saved = _storage.getLang();
    if (saved == 'ar' || saved == 'en') {
      return Locale(saved!);
    }

    // 2) Otherwise use device locale if supported, else fallback to English.
    final device = Get.deviceLocale;
    if (device != null && (device.languageCode == 'ar' || device.languageCode == 'en')) {
      return Locale(device.languageCode);
    }
    return const Locale('en');
  }

  Future<void> changeLocale(String code) async {
    final locale = Locale(code);
    await _storage.setLang(code);
    Get.updateLocale(locale);
    update();
  }
}
