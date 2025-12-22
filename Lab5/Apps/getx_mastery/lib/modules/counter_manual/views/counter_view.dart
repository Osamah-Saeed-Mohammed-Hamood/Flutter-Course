import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/widgets/section_header.dart';
import '../controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('GetBuilder vs Obx')),
      body: ListView(
        children: [
          const SectionHeader(
            title: 'GetBuilder (Manual)',
            subtitle: 'لا يحدث UI إلا عندما تستدعي update() داخل الـ Controller.',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: GetBuilder<CounterController>(
                  builder: (c) => Column(
                    children: [
                      Text(
                        '${c.manualCounter}',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: c.incManual,
                              icon: const Icon(Icons.add_rounded),
                              label: const Text('update() +'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: c.decManual,
                              icon: const Icon(Icons.remove_rounded),
                              label: const Text('update() -'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          'السبب: GetBuilder يعتمد على update() لإعادة البناء.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SectionHeader(
            title: 'Obx (Reactive)',
            subtitle: 'يتحدث تلقائياً عند تغير قيمة Rx (obs).',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Obx(() => Text(
                          '${controller.reactiveCounter.value}',
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w800),
                        )),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: controller.incReactive,
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Rx +'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: controller.decReactive,
                            icon: const Icon(Icons.remove_rounded),
                            label: const Text('Rx -'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        'هنا لا تحتاج update() لأن Obx يراقب الـ Rx.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}
