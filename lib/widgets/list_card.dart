import 'package:flutter/material.dart';
import '../models/task_list.dart';

class ListCard extends StatelessWidget {
  final TaskList taskList;

  const ListCard({super.key, required this.taskList});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140, 
      margin: const EdgeInsets.only(right: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: taskList.color.withOpacity(0.2), 
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: taskList.color, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.map, color: taskList.color, size: 32),
          const Spacer(),
          Text(
            taskList.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "${taskList.tasks.length} завдань",
            style: TextStyle(color: taskList.color, fontSize: 12),
          ),
        ],
      ),
    );
  }
}