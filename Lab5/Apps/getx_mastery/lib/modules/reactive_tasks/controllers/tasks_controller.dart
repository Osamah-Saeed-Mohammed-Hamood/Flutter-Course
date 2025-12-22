import 'package:get/get.dart';

import '../../../data/models/task.dart';
import '../../../data/services/storage_service.dart';

class TasksController extends GetxController {
  final StorageService _store = Get.find<StorageService>();

  final RxList<Task> tasks = <Task>[].obs;
  final RxString query = ''.obs;

  @override
  void onInit() {
    super.onInit();
    tasks.assignAll(_store.getAllTasks());
  }

  List<Task> get filtered {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return tasks;
    return tasks.where((t) => t.title.toLowerCase().contains(q)).toList();
  }

  void setQuery(String v) => query.value = v;

  void addTask(String title) {
    final t = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      createdAt: DateTime.now(),
    );
    _store.upsertTask(t);
    tasks.add(t);
  }

  void toggleDone(Task task) {
    final updated = task.copyWith(done: !task.done);
    _store.upsertTask(updated);
    final idx = tasks.indexWhere((x) => x.id == task.id);
    if (idx != -1) tasks[idx] = updated;
  }

  void deleteTask(Task task) {
    _store.deleteTask(task.id);
    tasks.removeWhere((t) => t.id == task.id);
  }
}
