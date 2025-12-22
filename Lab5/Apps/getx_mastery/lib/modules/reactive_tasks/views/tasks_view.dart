import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/widgets/section_header.dart';
import '../controllers/tasks_controller.dart';
import '../widgets/task_tile.dart';

class TasksView extends GetView<TasksController> {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    final titleCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Reactive Tasks (MVC + Obx)')),
      body: Column(
        children: [
          const SectionHeader(
            title: 'Model + Controller + View',
            subtitle: 'Model: Task  |  Controller: TasksController  |  View: هذه الصفحة',
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Search',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                    onChanged: controller.setQuery,
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton.icon(
                  onPressed: () => _addTaskDialog(context, titleCtrl),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add'),
                )
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              final list = controller.filtered;
              if (list.isEmpty) {
                return const Center(child: Text('No tasks yet. Add one!'));
              }
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final t = list[i];
                  return TaskTile(
                    task: t,
                    onToggle: () => controller.toggleDone(t),
                    onDelete: () => controller.deleteTask(t),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  void _addTaskDialog(BuildContext context, TextEditingController ctrl) {
    ctrl.clear();
    Get.defaultDialog(
      title: 'New Task',
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: ctrl,
          decoration: const InputDecoration(
            hintText: 'مثال: راجع محاضرة GetX',
          ),
          autofocus: true,
        ),
      ),
      textConfirm: 'Add',
      textCancel: 'Cancel',
      onConfirm: () {
        final v = ctrl.text.trim();
        if (v.isNotEmpty) {
          controller.addTask(v);
          Get.back();
          Get.snackbar('Done', 'Task added');
        }
      },
      onCancel: () {},
    );
  }
}
