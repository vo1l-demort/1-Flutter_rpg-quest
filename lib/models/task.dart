import 'package:flutter/material.dart';

class Task {
  final int id;
  final String title;
  final String? time; 
  final Color priorityColor;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.time,
    required this.priorityColor,
    this.isCompleted = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      // JSONPlaceholder не має часу і кольору, тому задаємо їх стилізовано
      time: "Завдання Гільдії", 
      priorityColor: Colors.teal, 
      isCompleted: json['completed'] ?? false,
    );
  }
}