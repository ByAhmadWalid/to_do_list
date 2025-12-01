import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/TaskProvider.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final int index;
  final Task task;

  const TaskItem({super.key, required this.index, required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    return ListTile(
      leading: Checkbox(
        value: task.isCompleted,
        onChanged: (_) => provider.toggleTask(index),
      ),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.close, color: Colors.grey),
        onPressed: () => provider.deleteTask(index),
      ),
    );
  }
}
