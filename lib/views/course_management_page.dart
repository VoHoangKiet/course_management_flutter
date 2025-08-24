import 'package:demo_1/common/const/api_const.dart';
import 'package:demo_1/shared/common/api/api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:demo_1/repositories/course_repository.dart';
import 'package:demo_1/widgets/course/course_header.dart';
import 'package:demo_1/widgets/course/course_list.dart';
import 'package:demo_1/blocs/course/course_bloc.dart';
import 'package:demo_1/blocs/course/course_event.dart';
import 'package:demo_1/blocs/course/course_state.dart';
import 'package:demo_1/widgets/course/add_course.dart';

class CourseManagementPage extends StatelessWidget {
  const CourseManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ApiClient client =
        ApiClient(baseUrl: "http://localhost:10990", token: defaultToken);
    return BlocProvider(
      create: (_) => CourseBloc(CourseRepositoryImpl(client))..add(FetchCourses()),
      child: const _CourseManagementView(),
    );
  }
}

class _CourseManagementView extends StatelessWidget {
  const _CourseManagementView();

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            CourseHeader(
              searchController: searchController,
              onSearch: (query) {
                context.read<CourseBloc>().add(SearchCourses(query));
              },
                             onAdd: () {
                 Navigator.push(
                   context,
                   MaterialPageRoute(
                     builder: (context) => const AddCoursePage(),
                   ),
                 );
               },
            ),
            Expanded(
              child: BlocBuilder<CourseBloc, CourseState>(
                builder: (context, state) {
                  if (state is CourseLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is CourseLoaded) {
                    return CourseList(
                      title: "LIST COURSES",
                      courses: state.courses,
                    );
                  } else if (state is CourseError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
