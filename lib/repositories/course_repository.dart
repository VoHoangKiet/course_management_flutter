import 'package:demo_1/shared/common/api/api_client.dart';
import '../models/course.dart';
import 'dart:convert';

abstract class CourseRepository {
  Future<List<Course>> getAllCourses();
  Future<Course?> getCourseById(String id);
  Future<bool> createCourse(Course course);
  Future<Course> updateCourse(Course course);
  Future<bool> deleteCourse(String id);
}

class CourseRepositoryImpl implements CourseRepository {
  final ApiClient client;

  CourseRepositoryImpl(this.client);

  @override
  Future<List<Course>> getAllCourses() async {
    final response = await client.get('/courses');
    final responseDecode = jsonDecode(utf8.decode(response.bodyBytes));
    if (response.statusCode == 200) {
      final List<dynamic> data = responseDecode['data'];
      return data.map((json) => Course.fromJson(json)).toList();
    } else {
      throw Exception(responseDecode['message_detail'] ?? 'Error when fetching data');
    }
  }

  @override
  Future<bool> createCourse(Course course) async {
    final response = await client.post('/courses', body: course.toJson());
    final responseDecode = jsonDecode(utf8.decode(response.bodyBytes));
    if (response.statusCode == 200) {
      return responseDecode['data'];
    } else {
      throw Exception(responseDecode['message_detail']);
    }
  }

  @override
  Future<bool> deleteCourse(String id) {
    // TODO: implement deleteCourse
    throw UnimplementedError();
  }

  @override
  Future<Course?> getCourseById(String id) {
    // TODO: implement getCourseById
    throw UnimplementedError();
  }

  @override
  Future<Course> updateCourse(Course course) {
    // TODO: implement updateCourse
    throw UnimplementedError();
  }
}
