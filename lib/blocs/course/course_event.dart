abstract class CourseEvent {}

class FetchCourses extends CourseEvent {}

class SearchCourses extends CourseEvent {
  final String query;
  SearchCourses(this.query);
}
