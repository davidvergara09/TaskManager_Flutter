import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskFormDialog extends StatefulWidget {
  final Task? task;
  const TaskFormDialog({super.key, this.task});

  @override
  State<TaskFormDialog> createState() => _TaskFormDialogState();
}

class _TaskFormDialogState extends State<TaskFormDialog> {
  late final TextEditingController _title;
  late final TextEditingController _desc;
  late Priority _priority;
  late Category _category;
  DateTime? _dueDate;

  @override
  void initState() {
    super.initState();
    _title    = TextEditingController(text: widget.task?.title ?? '');
    _desc     = TextEditingController(text: widget.task?.description ?? '');
    _priority = widget.task?.priority ?? Priority.medium;
    _category = widget.task?.category ?? Category.personal;
    _dueDate  = widget.task?.dueDate;
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.task != null;
    return AlertDialog(
      title: Text(isEdit ? '✏️ Edit Task' : '➕ New Task'),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(
                labelText: 'Title', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _desc,
            maxLines: 3,
            decoration: const InputDecoration(
                labelText: 'Description', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<Priority>(
            value: _priority,
            decoration: const InputDecoration(
                labelText: 'Priority', border: OutlineInputBorder()),
            items: Priority.values.map((p) => DropdownMenuItem(
              value: p,
              child: Text(p.name[0].toUpperCase() + p.name.substring(1)),
            )).toList(),
            onChanged: (v) => setState(() => _priority = v!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<Category>(
            value: _category,
            decoration: const InputDecoration(
                labelText: 'Category', border: OutlineInputBorder()),
            items: Category.values.map((c) => DropdownMenuItem(
              value: c,
              child: Text(c.name[0].toUpperCase() + c.name.substring(1)),
            )).toList(),
            onChanged: (v) => setState(() => _category = v!),
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today),
            title: Text(_dueDate == null
                ? 'No due date'
                : 'Due: ${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}'),
            trailing: TextButton(
                onPressed: _pickDate, child: const Text('Pick')),
          ),
        ]),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            if (_title.text.trim().isEmpty) return;
            final provider = context.read<TaskProvider>();
            if (isEdit) {
              provider.update(widget.task!.copyWith(
                title: _title.text.trim(),
                description: _desc.text.trim(),
                priority: _priority,
                category: _category,
                dueDate: _dueDate,
              ));
            } else {
              provider.add(
                title: _title.text.trim(),
                description: _desc.text.trim(),
                priority: _priority,
                category: _category,
                dueDate: _dueDate,
              );
            }
            Navigator.pop(context);
          },
          child: Text(isEdit ? 'Save' : 'Create'),
        ),
      ],
    );
  }
}