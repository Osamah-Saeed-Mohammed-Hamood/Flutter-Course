import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/widgets/section_header.dart';
import '../controllers/ui_tools_controller.dart';

class UiToolsView extends GetView<UiToolsController> {
  const UiToolsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX UI Tools')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: const SectionHeader(
              title: 'أدوات جاهزة من GetX',
              subtitle: 'SnackBar + Dialog + BottomSheet (بدون Context).',
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_active_rounded),
              title: const Text('Show SnackBar'),
              subtitle: const Text('Get.snackbar(...)'),
              onTap: controller.showSnack,
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.help_outline_rounded),
              title: const Text('Show Dialog'),
              subtitle: const Text('Get.defaultDialog(...)'),
              onTap: controller.showConfirmDialog,
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.keyboard_arrow_up_rounded),
              title: const Text('Show BottomSheet'),
              subtitle: const Text('Get.bottomSheet(...)'),
              onTap: controller.showBottomSheet,
            ),
          ),
        ],
      ),
    );
  }
}
