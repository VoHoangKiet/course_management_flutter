import '../../../users/domain/entities/user.dart';

class Course {
  final int id;
  final String title;
  final String description;
  final User instructor;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
  });

  @override
  String toString() {
    return 'Course(id: $id, title: $title, description: $description, instructor: $instructor)';
  }
}
