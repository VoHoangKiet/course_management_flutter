import 'dart:convert';
import '../../domain/entities/course.dart';
import '../../../users/data/models/user_model.dart';

class CourseModel extends Course {
  CourseModel({
    required super.id,
    required super.title,
    required super.description,
    required super.instructor,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    final instructorJson = json['instructor'];
    return CourseModel(
      id: json['course_id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      instructor: UserModel.fromJson(jsonDecode(instructorJson)),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'instructor': (instructor as UserModel).toJson(),
    };
  }

  CourseModel copyWith({
    int? id,
    String? title,
    String? description,
    UserModel? instructor,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      instructor: instructor ?? this.instructor as UserModel,
    );
  }
}
