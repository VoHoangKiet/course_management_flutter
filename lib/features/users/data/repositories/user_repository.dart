// Data Access Layer - Repository
import 'dart:convert';

import 'package:demo_1/dtos/user/user_create_dto.dart';
import 'package:demo_1/shared/common/api/api_client.dart';

import '../../domain/entities/user.dart';
import '../models/user_model.dart';

abstract class UserRepository {
  Future<List<User>> getAllUsers();
  Future<bool> createUser(UserCreateDto user);
  Future<bool> updateUser(User user);
  Future<bool> deleteUser(int id);
}

class UserRepositoryImpl implements UserRepository {
  final ApiClient client;

  UserRepositoryImpl(this.client);

  @override
  Future<List<User>> getAllUsers() async {
    final response = await client.get('/users');
    final responseDecode = jsonDecode(utf8.decode(response.bodyBytes));
    if (response.statusCode == 200) {
      final List<dynamic> data = responseDecode['data'];
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception(responseDecode['message_detail']);
    }
  }

  @override
  Future<bool> createUser(UserCreateDto user) async {
    return false;
  }

  @override
  Future<bool> updateUser(User user) async {
    // await Future.delayed(const Duration(milliseconds: 400));
    // final index = _users.indexWhere((u) => u.id == user.id);
    // if (index != -1) {
    //   _users[index] = user;
    //   return user;
    // }
    throw Exception('User with ID ${user.id} not found');
  }

  @override
  Future<bool> deleteUser(int id) async {
    // await Future.delayed(const Duration(milliseconds: 300));
    // final index = _users.indexWhere((user) => user.id == id);
    // if (index != -1) {
    //   _users.removeAt(index);
    //   return true;
    // }
    return false;
  }
}
