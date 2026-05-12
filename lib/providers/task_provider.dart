import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  final ApiService _apiService = ApiService();

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Конструктор: автоматично завантажуємо квести при старті
  TaskProvider() {
    loadQuests();
  }

  Future<void> loadQuests() async {
    _isLoading = true;
    _error = null;
    notifyListeners(); // Показуємо лоадер

    try {
      // Чекаємо дані з мережі
      _tasks = await _apiService.getTodos();
    } catch (e) {
      _error = e.toString(); // Записуємо помилку, якщо немає Інтернету
    } finally {
      _isLoading = false;
      notifyListeners(); // Прибираємо лоадер, оновлюємо екран
    }
  }

  void addTask(String title, String? time) {
    _tasks.add(Task(
      id: DateTime.now().millisecondsSinceEpoch, // Генеруємо унікальний ID
      title: title,
      time: time,
      priorityColor: Colors.orange,
    ));
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }

  void toggleTask(int index) {
    final currentTask = _tasks[index];
    _tasks[index] = Task(
      id: currentTask.id,
      title: currentTask.title,
      time: currentTask.time,
      priorityColor: currentTask.priorityColor,
      isCompleted: !currentTask.isCompleted,
    );
    notifyListeners();
  }
}