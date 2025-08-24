import 'package:demo_1/common/const/api_const.dart';
import 'package:demo_1/features/users/data/repositories/user_repository.dart';
import 'package:demo_1/features/users/presentation/blocs/user_bloc.dart';
import 'package:demo_1/features/users/presentation/blocs/user_event.dart';
import 'package:demo_1/features/users/presentation/blocs/user_state.dart';
import 'package:demo_1/shared/common/api/api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'add_user_page.dart';
import '../widgets/user/user_search_bar.dart';
import '../widgets/user/user_empty_view.dart';
import '../widgets/user/user_list_view.dart';

class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ApiClient client =
        ApiClient(baseUrl: "http://localhost:10990", token: defaultToken);
    return BlocProvider(
      create: (_) => UserBloc(UserRepositoryImpl(client))..add(FetchUsers()),
      child: const _UserManagementView(),
    );
  }
}

class _UserManagementView extends StatelessWidget {
  const _UserManagementView();

  void onSearch(context, query) =>
      {context.read<UserBloc>().add(SearchUsers(query))};

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: UserSearchBar(
            controller: searchController,
            onChanged: (query) => onSearch(context, query),
          ),
        ),
      ),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UserLoaded) {
            return state.users.isEmpty
                ? const UserEmptyView(
                    searchQuery: '')
                : UserListView(
                    users: state.users,
                    onDelete: (user) {
                      // context.read<UserBloc>().add(DeleteUser(user.id));
                    },
                    reload: () async {
                      context.read<UserBloc>().add(FetchUsers());
                    },
                  );
          } else if (state is UserError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'add_user_button',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddUserPage(),
            ),
          ).then((_) => FetchUsers());
        },
        tooltip: 'Add User',
        child: const Icon(Icons.person_add),
      ),
    );
  }
}
