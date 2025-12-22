import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UiToolsController extends GetxController {
  void showSnack() {
    Get.snackbar(
      'إشعار',
      'هذه SnackBar من GetX بدون Context',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 4),
    );
  }

  void showConfirmDialog() {
    Get.defaultDialog(
      title: 'تأكيد العملية',
      middleText: 'هل تريد المتابعة؟',
      textConfirm: 'نعم',
      textCancel: 'إلغاء',
      onConfirm: () {
        Get.back();
        Get.snackbar('تم', 'تم التأكيد');
      },
      onCancel: () {},
    );
  }

  void showBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.onSurfaceVariant.withOpacity(0.35),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 12),
            Text('BottomSheet', style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('هنا يمكنك وضع خيارات/نماذج…', style: Get.textTheme.bodyMedium),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('OK'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
