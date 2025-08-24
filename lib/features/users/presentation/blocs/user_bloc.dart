import 'package:demo_1/features/users/data/repositories/user_repository.dart';
import 'package:demo_1/features/users/domain/entities/user.dart';
import 'package:demo_1/features/users/presentation/blocs/user_event.dart';
import 'package:demo_1/features/users/presentation/blocs/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository repo;
  List<User> _allUsers = [];

  UserBloc(this.repo) : super(UserInitial()) {
    on<FetchUsers>(_onFetchUsers);
    on<SearchUsers>(_onSearchUsers);
  }

  Future<void> _onFetchUsers(FetchUsers event, Emitter<UserState> emit) async {
    emit(UserLoading());
    try {
      final courses = await repo.getAllUsers();
      _allUsers = courses;
      emit(UserLoaded(courses));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  void _onSearchUsers(SearchUsers event, Emitter<UserState> emit) async {
    emit(UserLoading());
    await Future.delayed(const Duration(milliseconds: 300));
    final filtered = _allUsers
        .where((c) => c.name.toLowerCase().contains(event.query.toLowerCase()))
        .toList();
    emit(UserLoaded(filtered));
  }
}
