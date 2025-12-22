import '../models/task.dart';

/// Simple in-memory store (to keep the demo focused on GetX concepts).
/// You can later replace it with DB / API / JSON (Model layer in MVC).
class StorageService {
  final List<Task> _tasks = [];

  List<Task> getAllTasks() => List.unmodifiable(_tasks);

  void upsertTask(Task task) {
    final idx = _tasks.indexWhere((t) => t.id == task.id);
    if (idx == -1) {
      _tasks.add(task);
    } else {
      _tasks[idx] = task;
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
  }
}
