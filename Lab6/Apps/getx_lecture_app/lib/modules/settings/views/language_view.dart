import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/locale_controller.dart';
import '../../../shared/widgets/gradient_scaffold.dart';

class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final localeController = Get.find<LocaleController>();

    return GradientScaffold(
      title: 'language_title'.tr,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${'current_language'.tr}: ${Get.locale?.languageCode ?? 'en'}'),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => localeController.changeLocale('ar'),
                    icon: const Icon(Icons.language),
                    label: Text('arabic'.tr),
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => localeController.changeLocale('en'),
                    icon: const Icon(Icons.language),
                    label: Text('english'.tr),
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Saved using SharedPreferences, then applied via Get.updateLocale().',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
