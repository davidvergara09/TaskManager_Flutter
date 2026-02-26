import 'package:flutter/material.dart';
import '../models/task.dart';

class PriorityBadge extends StatelessWidget {
  final Priority priority;
  const PriorityBadge({super.key, required this.priority});

  Color get color => switch (priority) {
        Priority.high   => Colors.red,
        Priority.medium => Colors.orange,
        Priority.low    => Colors.green,
      };

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.circle, color: color, size: 8),
          const SizedBox(width: 4),
          Text(
            switch (priority) {
              Priority.high   => 'High',
              Priority.medium => 'Medium',
              Priority.low    => 'Low',
            },
            style: TextStyle(
                color: color, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ]),
      );
}