import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/controllers/auth_controller.dart';
import '../controllers/home_controller.dart';
import '../../../app/routes/app_routes.dart';
import '../../../shared/widgets/action_card.dart';
import '../../../shared/widgets/gradient_scaffold.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final home = Get.find<HomeController>();

    return GradientScaffold(
      title: 'home_title'.tr,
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
          _Header(roleLabel: 'role_user'.tr),
          const SizedBox(height: 16),
          Obx(() => _InfoChip(label: 'visits'.tr, value: home.visits.value.toString())),
          const SizedBox(height: 16),
          ActionCard(
            icon: Icons.calculate,
            title: 'counter_title'.tr,
            subtitle: 'Get.lazyPut + Get.find + GetBuilder',
            onTap: () => Get.toNamed(AppRoutes.counter),
          ),
          const SizedBox(height: 12),
          ActionCard(
            icon: Icons.translate,
            title: 'language_title'.tr,
            subtitle: 'Get.updateLocale + SharedPreferences',
            onTap: () => Get.toNamed(AppRoutes.language),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.roleLabel});

  final String roleLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            const CircleAvatar(radius: 22, child: Icon(Icons.person)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('welcome'.tr, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 2),
                  Text(roleLabel, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Chip(label: Text('$label: $value')),
      ],
    );
  }
}
