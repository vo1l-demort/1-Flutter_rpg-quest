import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;

  const TaskItem({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 16.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3A3A),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Icon(
            task.isCompleted ? Icons.check_box : Icons.check_box_outline_blank,
            color: task.isCompleted ? const Color(0xFFFFD700) : Colors.white54,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    color: task.isCompleted ? Colors.white54 : Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                if (task.time != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    "⏳ ${task.time}",
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ]
              ],
            ),
          ),

          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: task.priorityColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: task.priorityColor.withOpacity(0.5),
                  blurRadius: 6,
                  spreadRadius: 1,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}