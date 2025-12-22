import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/admin_controller.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../app/routes/app_routes.dart';
import '../../../shared/widgets/action_card.dart';
import '../../../shared/widgets/gradient_scaffold.dart';

class AdminView extends StatelessWidget {
  const AdminView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final admin = Get.find<AdminController>();

    return GradientScaffold(
      title: 'admin_title'.tr,
      actions: [
        IconButton(
          tooltip: 'logout'.tr,
          onPressed: auth.logout,
          icon: const Icon(Icons.logout),
        ),
      ],
      child: ListView(
        children: [
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const CircleAvatar(radius: 22, child: Icon(Icons.admin_panel_settings)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('welcome'.tr, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text('role_admin'.tr),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(() => Chip(label: Text('${'admin_visits'.tr}: ${admin.adminVisits.value}'))),
          const SizedBox(height: 16),
          ActionCard(
            icon: Icons.calculate,
            title: 'counter_title'.tr,
            subtitle: 'Same counter page for admin too',
            onTap: () => Get.toNamed(AppRoutes.counter),
          ),
          const SizedBox(height: 12),
          ActionCard(
            icon: Icons.translate,
            title: 'language_title'.tr,
            subtitle: 'Change language & persist it',
            onTap: () => Get.toNamed(AppRoutes.language),
          ),
          const SizedBox(height: 12),
          ActionCard(
            icon: Icons.home,
            title: 'home_title'.tr,
            subtitle: 'Middleware will keep admin here, but try it 😄',
            onTap: () => Get.toNamed(AppRoutes.home),
          ),
        ],
      ),
    );
  }
}
