import 'package:flutter/material.dart';
import 'models/task.dart';
import 'models/task_list.dart';
import 'widgets/task_item.dart';
import 'widgets/list_card.dart';

void main() {
  runApp(const QuestLogApp());
}

class QuestLogApp extends StatelessWidget {
  const QuestLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RPG Quest Log',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2C2C2C),
          foregroundColor: Color(0xFFFFD700),
          centerTitle: true,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Task> allTasks = [
      Task(title: "Зачистити підземелля", time: "14:00", priorityColor: Colors.red),
      Task(title: "Купити зілля мани", time: "16:30", priorityColor: Colors.blue),
      Task(title: "Полагодити броню", priorityColor: Colors.green, isCompleted: true),
      Task(title: "Зібрати 10 трав", time: "18:00", priorityColor: Colors.orange),
      Task(title: "Здати Лабораторну №10", time: "23:59", priorityColor: Colors.purple),
    ];

    final List<TaskList> categories = [
      TaskList(name: "Нові доручення", color: Colors.blueAccent, tasks: allTasks.sublist(0, 2)),
      TaskList(name: "Сюжетні квести", color: Colors.redAccent, tasks: allTasks.sublist(2, 4)),
      TaskList(name: "Торгівельна лавка", color: Colors.green, tasks: allTasks.sublist(1, 3)),
      TaskList(name: "Завдання гільдії", color: Colors.purpleAccent, tasks: allTasks),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('📜 Дошка Оголошень'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
              child: Text(
                "Категорії Квестів (Lists)",
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return ListCard(taskList: categories[index]);
                },
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 32, 16, 12),
              child: Text(
                "Усі активні завдання",
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true, 
              itemCount: allTasks.length,
              itemBuilder: (context, index) {
                return TaskItem(task: allTasks[index]);
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}