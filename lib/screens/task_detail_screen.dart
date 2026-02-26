import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
//import '../models/task.dart';
import '../widgets/priority_badge.dart';
import '../widgets/task_form_dialog.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final task = provider.getById(taskId);

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task')),
        body: const Center(child: Text('Task not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => TaskFormDialog(task: task),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              provider.delete(task.id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
              child: Text(task.title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    decoration:
                        task.completed ? TextDecoration.lineThrough : null,
                  )),
            ),
            Checkbox(
              value: task.completed,
              onChanged: (_) => provider.toggleComplete(task.id),
            ),
          ]),
          const SizedBox(height: 16),
          Wrap(spacing: 8, children: [
            PriorityBadge(priority: task.priority),
            Chip(label: Text(task.categoryLabel)),
            if (task.dueDate != null)
              Chip(
                avatar: const Icon(Icons.calendar_today, size: 14),
                label: Text(
                    'Due: ${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}'),
              ),
          ]),
          const SizedBox(height: 24),
          if (task.description.isNotEmpty) ...[
            const Text('Description',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(task.description, style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 24),
          ],
          const Divider(),
          const SizedBox(height: 8),
          Text(
            'Created: ${task.createdAt.day}/${task.createdAt.month}/${task.createdAt.year} at ${task.createdAt.hour}:${task.createdAt.minute.toString().padLeft(2, "0")}',
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: Icon(task.completed ? Icons.replay : Icons.check),
              label: Text(task.completed ? 'Mark as Pending' : 'Mark as Done'),
              onPressed: () => provider.toggleComplete(task.id),
            ),
          ),
        ]),
      ),
    );
  }
}