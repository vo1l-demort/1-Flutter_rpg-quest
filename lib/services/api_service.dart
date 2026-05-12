import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  Future<List<Task>> getTodos() async {
    try {
      // Робимо GET-запит (ліміт 10 записів, щоб не перевантажувати лог)
      final response = await http.get(Uri.parse('$baseUrl?_limit=10'));

      if (response.statusCode == 200) {
        // Парсимо JSON
        List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Task.fromJson(json)).toList();
      } else {
        throw Exception('Помилка сервера: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Не вдалося з\'єднатися з Гільдією: $e');
    }
  }
}