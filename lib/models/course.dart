import 'dart:convert';
import 'package:demo_1/models/user.dart';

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

  factory Course.fromJson(Map<String, dynamic> json) {
    final instructorJson = json['instructor'];
    return Course(
      id: json['course_id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      instructor: User.fromJson(jsonDecode(instructorJson)),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'instructor': instructor.toJson(),
    };
  }

  Course copyWith({
    int? id,
    String? title,
    String? description,
    User? instructor,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      instructor: instructor ?? this.instructor,
    );
  }

  @override
  String toString() {
    return 'Course(id: $id, title: $title, title: $description, instructor: $instructor)';
  }
}
