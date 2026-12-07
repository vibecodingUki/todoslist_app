import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_model.dart';

/// Service untuk menangani penyimpanan lokal (Local Storage)
/// menggunakan SharedPreferences.
class StorageService {
  static const String _storageKey = 'todos_data_kelompok_1';

  /// Memuat daftar todos dari SharedPreferences
  Future<List<TodoItem>> loadTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString(_storageKey);
      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }
      final List<dynamic> decodedList = jsonDecode(jsonString) as List<dynamic>;
      return decodedList
          .map((item) => TodoItem.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Jika terjadi format error, kembalikan list kosong
      return [];
    }
  }

  /// Menyimpan seluruh list todos ke SharedPreferences
  Future<bool> saveTodos(List<TodoItem> todos) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<Map<String, dynamic>> jsonList =
          todos.map((todo) => todo.toJson()).toList();
      final String jsonString = jsonEncode(jsonList);
      return await prefs.setString(_storageKey, jsonString);
    } catch (e) {
      return false;
    }
  }

  /// Menghapus seluruh data todos (opsional untuk reset)
  Future<bool> clearTodos() async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.remove(_storageKey);
  }
}
