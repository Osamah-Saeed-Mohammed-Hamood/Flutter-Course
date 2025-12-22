import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/widgets/section_header.dart';
import '../controllers/home_controller.dart';
import '../widgets/feature_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Mastery')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: const SectionHeader(
              title: 'اختر الديمو',
              subtitle: 'تطبيق واحد يطبق: Routing + DI + MVC + State + UI Tools.',
            ),
          ),
          FeatureCard(
            icon: Icons.tune_rounded,
            title: 'State: GetBuilder (تحديث يدوي)',
            subtitle: 'Counter يثبت مفهوم update() وإعادة البناء.',
            onTap: controller.goToManualCounter,
          ),
          FeatureCard(
            icon: Icons.checklist_rounded,
            title: 'State: Obx (Reactive)',
            subtitle: 'قائمة مهام RxList + فلترة + تبديل حالة.',
            onTap: controller.goToReactiveTasks,
          ),
          FeatureCard(
            icon: Icons.widgets_rounded,
            title: 'State: GetX Widget',
            subtitle: 'نفس فكرة Obx لكن عبر GetX<T> widget.',
            onTap: controller.goToGetXWidgetDemo,
          ),
          FeatureCard(
            icon: Icons.notifications_active_rounded,
            title: 'UI Tools',
            subtitle: 'Snackbar + Dialog + BottomSheet.',
            onTap: controller.goToUiTools,
          ),
          const SizedBox(height: 14),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ملاحظة عن Routing بدون Context',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Text(
                      'GetX يسمح بالتنقل بدون BuildContext عبر Get.toNamed / Get.offAllNamed وغيرها.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: FilledButton.icon(
                        onPressed: controller.resetToHome,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Reset (offAll -> Home)'),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
