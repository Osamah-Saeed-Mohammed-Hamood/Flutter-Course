import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/widgets/section_header.dart';
import '../controllers/getx_demo_controller.dart';

class GetXDemoView extends GetView<GetXDemoController> {
  const GetXDemoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Widget Demo')),
      body: ListView(
        children: [
          const SectionHeader(
            title: 'GetX<T> Widget',
            subtitle: 'يعيد البناء تلقائياً مثل Obx لكنه يغلّف الـ Controller داخل widget.',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: GetX<GetXDemoController>(
                  builder: (c) => Column(
                    children: [
                      Text('a = ${c.a.value}', style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 6),
                      Text('b = ${c.b.value}', style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 10),
                      Text('sum = ${c.sum}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: c.incA,
                              child: const Text('inc a'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton.tonal(
                              onPressed: c.incB,
                              child: const Text('inc b'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: c.reset,
                        icon: const Icon(Icons.restart_alt_rounded),
                        label: const Text('reset'),
                      )
                    ],
                  ),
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
