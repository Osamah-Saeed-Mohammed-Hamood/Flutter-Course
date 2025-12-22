import 'package:flutter/material.dart';
import '../../../data/models/task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(task.done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.done ? TextDecoration.lineThrough : null,
            color: task.done ? scheme.onSurfaceVariant : null,
          ),
        ),
        subtitle: Text('Created: ${task.createdAt.toLocal()}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onToggle,
              icon: const Icon(Icons.sync_rounded),
              tooltip: 'Toggle done',
            ),
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline_rounded),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }
}
