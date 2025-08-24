// Business Logic Layer - Service
import 'package:demo_1/dtos/user/user_create_dto.dart';
import 'package:demo_1/features/users/domain/entities/user.dart';

import '../repositories/user_repository.dart';

class UserService {
  final UserRepository _userRepository;

  UserService(this._userRepository);

  // Business logic for getting all users
  Future<List<User>> getAllUsers() async {
    try {
      return await _userRepository.getAllUsers();
    } catch (e) {
      throw Exception('Failed to load users: $e');
    }
  }

  // Business logic for creating a new user
  Future<bool> createUser(UserCreateDto userCreateDto) async {
    // Validation logic
    if (userCreateDto.name.trim().isEmpty) {
      throw ArgumentError('Name cannot be empty');
    }

    if (!_isValidEmail(userCreateDto.email)) {
      throw ArgumentError('Invalid email format');
    }

    try {
      final user = UserCreateDto(
        name: userCreateDto.name.trim(),
        email: userCreateDto.email.toLowerCase(),
        password: userCreateDto.password.toLowerCase(),
        role: userCreateDto.role.toLowerCase(),
      );

      return await _userRepository.createUser(user);
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  // Business logic for updating user
  Future<bool> updateUser(User user) async {
    if (user.name.trim().isEmpty) {
      throw ArgumentError('Name cannot be empty');
    }

    if (!_isValidEmail(user.email)) {
      throw ArgumentError('Invalid email format');
    }

    try {
      return await _userRepository.updateUser(user);
    } catch (e) {
      // Extract clean message from exception
      String errorMessage = e.toString();
      if (errorMessage.startsWith('Exception: ')) {
        errorMessage = errorMessage.substring('Exception: '.length);
      }
      throw Exception(errorMessage);
    }
  }

  // Business logic for deleting user
  Future<bool> deleteUser(int id) async {
    if (id <= 0) {
      throw ArgumentError('User ID must be positive');
    }

    try {
      return await _userRepository.deleteUser(id);
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  // Business logic for searching users
  Future<List<User>> searchUsers(String query) async {
    if (query.trim().isEmpty) {
      return await getAllUsers();
    }

    try {
      final allUsers = await _userRepository.getAllUsers();
      final lowercaseQuery = query.toLowerCase();

      return allUsers
          .where((user) =>
              user.name.toLowerCase().contains(lowercaseQuery) ||
              user.email.toLowerCase().contains(lowercaseQuery))
          .toList();
    } catch (e) {
      throw Exception('Failed to search users: $e');
    }
  }

  // Helper method for email validation
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
