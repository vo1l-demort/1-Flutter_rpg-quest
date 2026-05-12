import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'widgets/task_item.dart';

void main() {
  runApp(
    // Підключаємо Provider
    ChangeNotifierProvider(
      create: (context) => TaskProvider(),
      child: const QuestLogApp(),
    ),
  );
}

class QuestLogApp extends StatelessWidget {
  const QuestLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RPG Quest Log',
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

  // Функція для показу вікна додавання квесту
  void _showAddTaskSheet(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF2C2C2C),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("📜 Нове доручення",
                style: TextStyle(color: Color(0xFFFFD700), fontSize: 20)),
            TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                  hintText: "Назва квесту...",
                  hintStyle: TextStyle(color: Colors.white38)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  // Використовуємо context.read для виклику методу
                  context.read<TaskProvider>().addTask(controller.text, "Сьогодні");
                  Navigator.pop(context);
                }
              },
              child: const Text("Додати до журналу"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Отримуємо весь стан провайдера
    final provider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('📜 Журнал Квестів')),
      // Pull-to-refresh
      body: RefreshIndicator(
        color: const Color(0xFFFFD700),
        backgroundColor: const Color(0xFF2C2C2C),
        onRefresh: () => context.read<TaskProvider>().loadQuests(),
        child: _buildBody(provider), // Виносимо логіку в окремий метод
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFD700),
        onPressed: () => _showAddTaskSheet(context),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  // Метод для відображення різних станів
  Widget _buildBody(TaskProvider provider) {
    if (provider.isLoading && provider.tasks.isEmpty) {
      // Стан 1: Завантаження
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFFFD700)),
      );
    }

    if (provider.error != null && provider.tasks.isEmpty) {
      // Стан 2: Помилка
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 60),
            const SizedBox(height: 16),
            Text(
              provider.error!,
              style: const TextStyle(color: Colors.white, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    // Стан 3: Успіх (Список задач)
    return ListView.builder(
      // Додаємо AlwaysScrollableScrollPhysics, щоб RefreshIndicator працював навіть якщо завдань мало
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: provider.tasks.length,
      itemBuilder: (context, index) {
        final task = provider.tasks[index];
        return Dismissible(
          key: Key(task.id.toString()), // Використовуємо реальний ID
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (direction) {
            context.read<TaskProvider>().deleteTask(index);
          },
          child: GestureDetector(
            onTap: () => context.read<TaskProvider>().toggleTask(index),
            child: TaskItem(task: task), // Твій віджет з ЛР №10
          ),
        );
      },
    );
  }
}