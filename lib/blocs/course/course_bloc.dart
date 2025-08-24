import 'package:demo_1/blocs/course/course_event.dart';
import 'package:demo_1/blocs/course/course_state.dart';
import 'package:demo_1/models/course.dart';
import 'package:demo_1/repositories/course_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final CourseRepository repo;
  List<Course> _allCourses = [];

  CourseBloc(this.repo) : super(CourseInitial()) {
    on<FetchCourses>(_onFetchCourses);
    on<SearchCourses>(_onSearchCourses);
  }

  Future<void> _onFetchCourses(
      FetchCourses event, Emitter<CourseState> emit) async {
    emit(CourseLoading());
    try {
      final courses = await repo.getAllCourses();
      _allCourses = courses;
      emit(CourseLoaded(courses));
    } catch (e) {
      emit(CourseError(e.toString()));
    }
  }

  void _onSearchCourses(SearchCourses event, Emitter<CourseState> emit) async {
    emit(CourseLoading());
    await Future.delayed(const Duration(milliseconds: 300));
    final filtered = _allCourses
        .where((c) => c.title.toLowerCase().contains(event.query.toLowerCase()))
        .toList();
    emit(CourseLoaded(filtered));
  }
}
