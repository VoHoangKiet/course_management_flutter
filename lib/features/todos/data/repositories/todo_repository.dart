// Data Access Layer - Todo Repository
import '../models/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getAllTodos();
  Future<Todo?> getTodoById(int id);
  Future<Todo> createTodo(Todo todo);
  Future<Todo> updateTodo(Todo todo);
  Future<bool> deleteTodo(int id);
  Future<Todo> toggleTodoComplete(int id);
}

class TodoRepositoryImpl implements TodoRepository {
  // Simulated in-memory database
  final List<Todo> _todos = [
    Todo(
      id: 1,
      title: 'Hoàn thành dự án Flutter',
      description: 'Viết ứng dụng quản lý User và Todo với mô hình 3 layer',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Todo(
      id: 2,
      title: 'Học Flutter nâng cao',
      description: 'Tìm hiểu về State Management, Animation, và Performance',
      isCompleted: true,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      completedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Todo(
      id: 3,
      title: 'Mua sắm cuối tuần',
      description: 'Mua thực phẩm, quần áo, và đồ dùng cần thiết',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];
  
  int _nextId = 4;

  @override
  Future<List<Todo>> getAllTodos() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    // Sort by creation date (newest first)
    final sortedTodos = List<Todo>.from(_todos);
    sortedTodos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedTodos;
  }

  @override
  Future<Todo?> getTodoById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _todos.firstWhere((todo) => todo.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Todo> createTodo(Todo todo) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newTodo = todo.copyWith(
      id: _nextId++,
      createdAt: DateTime.now(),
    );
    _todos.add(newTodo);
    return newTodo;
  }

  @override
  Future<Todo> updateTodo(Todo todo) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      return todo;
    }
    throw Exception('Todo not found');
  }

  @override
  Future<bool> deleteTodo(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos.removeAt(index);
      return true;
    }
    return false;
  }

  @override
  Future<Todo> toggleTodoComplete(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      final todo = _todos[index];
      final updatedTodo = todo.copyWith(
        isCompleted: !todo.isCompleted,
        completedAt: !todo.isCompleted ? DateTime.now() : null,
      );
      _todos[index] = updatedTodo;
      return updatedTodo;
    }
    throw Exception('Todo not found');
  }
}
