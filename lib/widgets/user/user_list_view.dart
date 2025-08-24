import 'package:demo_1/features/users/domain/entities/user.dart';
import 'package:flutter/material.dart';
import 'user_card.dart';

class UserListView extends StatelessWidget {
  final List<User> users;
  final Function(User) onDelete;
  final Future<void> Function() reload;

  const UserListView({
    super.key,
    required this.users,
    required this.onDelete,
    required this.reload,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: reload,
      child: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return UserCard(
            user: user,
            onDelete: onDelete,
            reload: reload,
          );
        },
      ),
    );
  }
}
