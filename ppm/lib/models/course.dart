// lib/models/course.dart

// Model Course untuk menyimpan data mata kuliah dari API
class Course {
  final String id;
  final String title;
  final String code;
  final int sks;
  final String description;
  final String lecturer;
  final int semester;

  const Course({
    required this.id,
    required this.title,
    required this.code,
    required this.sks,
    required this.description,
    required this.lecturer,
    required this.semester,
  });

  // Factory constructor untuk membuat instance Course dari JSON
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      title: json['title'] as String,
      code: json['code'] as String,
      sks: json['sks'] as int,
      description: json['description'] as String,
      lecturer: json['lecturer'] as String,
      semester: json['semester'] as int,
    );
  }
}
