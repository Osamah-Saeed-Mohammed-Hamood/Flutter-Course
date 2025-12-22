import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/core/bindings/initial_binding.dart';
import 'app/translations/app_translations.dart';
import 'app/routes/app_pages.dart';
import 'app/core/theme/app_theme.dart';
import 'modules/settings/controllers/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // NOTE: InitialBinding will create & inject SharedPreferences via Get.putAsync,
  // then inject the LocaleController as permanent.
  await InitialBinding().dependenciesAsync();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeController = Get.find<LocaleController>();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Lecture Demo',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,

      translations: AppTranslations(),
      locale: localeController.initialLocale,
      fallbackLocale: const Locale('en'),

      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
