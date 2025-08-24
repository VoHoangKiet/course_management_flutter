// Business Logic Layer - Todo Service
import '../models/todo.dart';
import '../repositories/todo_repository.dart';

class TodoService {
  final TodoRepository _todoRepository;

  TodoService(this._todoRepository);

  // Business logic for getting all todos
  Future<List<Todo>> getAllTodos() async {
    try {
      return await _todoRepository.getAllTodos();
    } catch (e) {
      throw Exception('Failed to load todos: $e');
    }
  }

  // Business logic for getting completed/pending todos
  Future<List<Todo>> getTodosByStatus(bool isCompleted) async {
    try {
      final allTodos = await _todoRepository.getAllTodos();
      return allTodos.where((todo) => todo.isCompleted == isCompleted).toList();
    } catch (e) {
      throw Exception('Failed to load todos: $e');
    }
  }

  // Business logic for getting todo by ID
  Future<Todo?> getTodoById(int id) async {
    if (id <= 0) {
      throw ArgumentError('Todo ID must be positive');
    }
    
    try {
      return await _todoRepository.getTodoById(id);
    } catch (e) {
      throw Exception('Failed to load todo: $e');
    }
  }

  // Business logic for creating a new todo
  Future<Todo> createTodo({
    required String title,
    required String description,
  }) async {
    // Validation logic
    if (title.trim().isEmpty) {
      throw ArgumentError('Title cannot be empty');
    }
    
    if (title.trim().length < 3) {
      throw ArgumentError('Title must be at least 3 characters long');
    }

    if (title.trim().length > 100) {
      throw ArgumentError('Title cannot exceed 100 characters');
    }

    if (description.trim().length > 500) {
      throw ArgumentError('Description cannot exceed 500 characters');
    }

    try {
      final todo = Todo(
        id: 0, // Repository will assign actual ID
        title: title.trim(),
        description: description.trim(),
        isCompleted: false,
        createdAt: DateTime.now(),
      );
      
      return await _todoRepository.createTodo(todo);
    } catch (e) {
      throw Exception('Failed to create todo: $e');
    }
  }

  // Business logic for updating todo
  Future<Todo> updateTodo(Todo todo) async {
    if (todo.title.trim().isEmpty) {
      throw ArgumentError('Title cannot be empty');
    }
    
    if (todo.title.trim().length < 3) {
      throw ArgumentError('Title must be at least 3 characters long');
    }

    if (todo.title.trim().length > 100) {
      throw ArgumentError('Title cannot exceed 100 characters');
    }

    if (todo.description.trim().length > 500) {
      throw ArgumentError('Description cannot exceed 500 characters');
    }

    try {
      return await _todoRepository.updateTodo(todo);
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  // Business logic for deleting todo
  Future<bool> deleteTodo(int id) async {
    if (id <= 0) {
      throw ArgumentError('Todo ID must be positive');
    }

    try {
      return await _todoRepository.deleteTodo(id);
    } catch (e) {
      throw Exception('Failed to delete todo: $e');
    }
  }

  // Business logic for toggling todo completion
  Future<Todo> toggleTodoComplete(int id) async {
    if (id <= 0) {
      throw ArgumentError('Todo ID must be positive');
    }

    try {
      return await _todoRepository.toggleTodoComplete(id);
    } catch (e) {
      throw Exception('Failed to toggle todo completion: $e');
    }
  }

  // Business logic for searching todos
  Future<List<Todo>> searchTodos(String query) async {
    if (query.trim().isEmpty) {
      return await getAllTodos();
    }

    try {
      final allTodos = await _todoRepository.getAllTodos();
      final lowercaseQuery = query.toLowerCase();
      
      return allTodos.where((todo) =>
        todo.title.toLowerCase().contains(lowercaseQuery) ||
        todo.description.toLowerCase().contains(lowercaseQuery)
      ).toList();
    } catch (e) {
      throw Exception('Failed to search todos: $e');
    }
  }

  // Get statistics
  Future<Map<String, int>> getTodoStatistics() async {
    try {
      final allTodos = await _todoRepository.getAllTodos();
      final completed = allTodos.where((todo) => todo.isCompleted).length;
      final pending = allTodos.length - completed;
      
      return {
        'total': allTodos.length,
        'completed': completed,
        'pending': pending,
      };
    } catch (e) {
      throw Exception('Failed to get statistics: $e');
    }
  }
}
