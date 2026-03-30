import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/task.dart';

class ApiService {
  static const baseUrl = "http://127.0.0.1:8000";

  static Future<List<Task>> getTasks() async {
    final res = await http.get(Uri.parse("$baseUrl/tasks"));
    final data = jsonDecode(res.body);
    return data.map<Task>((e) => Task.fromJson(e)).toList();
  }

  static Future<void> addTask(Task t) async {
    await http.post(
      Uri.parse("$baseUrl/tasks"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(t.toJson()),
    );
  }

  static Future<void> updateTask(Task t) async {
    await http.put(
      Uri.parse("$baseUrl/tasks/${t.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(t.toJson()),
    );
  }

  static Future<void> deleteTask(String id) async {
    await http.delete(Uri.parse("$baseUrl/tasks/$id"));
  }
}