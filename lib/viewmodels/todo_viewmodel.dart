import 'package:flutter/foundation.dart';
import '../models/todo_model.dart';
import '../models/todo_filter.dart';
import '../services/storage_service.dart';

class TodoViewModel extends ChangeNotifier {
  final StorageService _storageService;

  List<TodoItem> _todos = [];
  TodoFilter _currentFilter = TodoFilter.all;
  bool _isLoading = true;
  String _searchQuery = '';
  Future<void>? _loadFuture;

  TodoViewModel({StorageService? storageService, bool autoLoad = true})
      : _storageService = storageService ?? StorageService() {
    if (autoLoad) {
      _loadFuture = loadTodos();
    } else {
      _isLoading = false;
    }
  }

  // Getters
  List<TodoItem> get allTodos => List.unmodifiable(_todos);
  TodoFilter get currentFilter => _currentFilter;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  int get totalCount => _todos.length;
  int get activeCount => _todos.where((t) => !t.isCompleted).length;
  int get completedCount => _todos.where((t) => t.isCompleted).length;

  double get progressPercentage =>
      totalCount == 0 ? 0.0 : completedCount / totalCount;

  List<TodoItem> get filteredTodos {
    return _todos.where((todo) {
      // Filter status
      bool matchesStatus = true;
      if (_currentFilter == TodoFilter.active) {
        matchesStatus = !todo.isCompleted;
      } else if (_currentFilter == TodoFilter.completed) {
        matchesStatus = todo.isCompleted;
      }

      // Filter search
      bool matchesSearch = true;
      if (_searchQuery.trim().isNotEmpty) {
        matchesSearch = todo.title
            .toLowerCase()
            .contains(_searchQuery.trim().toLowerCase());
      }

      return matchesStatus && matchesSearch;
    }).toList();
  }

  /// Memuat data dari local storage
  Future<void> loadTodos() async {
    _isLoading = true;
    notifyListeners();

    try {
      _todos = await _storageService.loadTodos();
    } catch (e) {
      debugPrint('Error loading todos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Menambah tugas baru
  Future<bool> addTodo(String title) async {
    if (_loadFuture != null) {
      await _loadFuture;
    }

    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) return false;

    final newTodo = TodoItem(
      id: '${DateTime.now().millisecondsSinceEpoch}_${_todos.length}',
      title: cleanTitle,
    );

    _todos.insert(0, newTodo);
    notifyListeners();

    return await _storageService.saveTodos(_todos);
  }

  /// Toggle status selesai / belum selesai
  Future<void> toggleTodo(String id) async {
    if (_loadFuture != null) {
      await _loadFuture;
    }

    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final current = _todos[index];
    _todos[index] = current.copyWith(isCompleted: !current.isCompleted);
    notifyListeners();

    await _storageService.saveTodos(_todos);
  }

  /// Menghapus tugas berdasarkan id
  /// Mengembalikan tuple (index, item) agar bisa di-undo
  Future<(int, TodoItem)?> deleteTodo(String id) async {
    if (_loadFuture != null) {
      await _loadFuture;
    }

    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return null;

    final removedItem = _todos.removeAt(index);
    notifyListeners();

    await _storageService.saveTodos(_todos);
    return (index, removedItem);
  }

  /// Mengembalikan tugas yang terhapus (Undo)
  Future<void> restoreTodo(int index, TodoItem item) async {
    if (_loadFuture != null) {
      await _loadFuture;
    }

    final targetIndex = index.clamp(0, _todos.length);
    _todos.insert(targetIndex, item);
    notifyListeners();

    await _storageService.saveTodos(_todos);
  }

  /// Mengubah filter tampilan
  void setFilter(TodoFilter filter) {
    if (_currentFilter == filter) return;
    _currentFilter = filter;
    notifyListeners();
  }

  /// Mengubah query pencarian
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Menghapus semua tugas yang sudah selesai
  Future<void> clearCompleted() async {
    if (_loadFuture != null) {
      await _loadFuture;
    }

    _todos.removeWhere((t) => t.isCompleted);
    notifyListeners();
    await _storageService.saveTodos(_todos);
  }
}
