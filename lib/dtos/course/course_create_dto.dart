class CourseCreateDto {
  final int id;
  final String title;
  final String instructor;

  CourseCreateDto({
    required this.id,
    required this.title,
    required this.instructor,
  });

  factory CourseCreateDto.fromJson(Map<String, dynamic> json) {
    return CourseCreateDto(
      id: json['id'],
      title: json['title'],
      instructor: json['instructor'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'instructor': instructor,
      };
}
