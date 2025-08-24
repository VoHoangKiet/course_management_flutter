// Business Logic Layer - Service
import '../models/course.dart';
import '../repositories/course_repository.dart';

class CourseService {
  final CourseRepository _courseRepository;

  CourseService(this._courseRepository);

  Future<List<Course>> getAllCourses() async {
    try {
      return await _courseRepository.getAllCourses();
    } catch (e) {
      throw Exception('Failed to load users: $e');
    }
  }
}
