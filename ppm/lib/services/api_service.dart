import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/useless_fact.dart';
import '../models/course.dart';

// FUNGSI BARU: untuk mengambil fakta acak
Future<UselessFact> fetchRandomFact() async {
  final response = await http
      .get(Uri.parse('https://uselessfacts.jsph.pl/api/v2/facts/random'));

  if (response.statusCode == 200) {
    return UselessFact.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Gagal memuat fakta');
  }
}

// FUNGSI BARU: untuk mengambil data mata kuliah dari MockAPI
Future<List<Course>> fetchCourses() async {
  final response = await http.get(
      Uri.parse('https://mocki.io/v1/4a3682e9-197a-4d00-ae60-868480fab828'));

  if (response.statusCode == 200) {
    List<dynamic> body = jsonDecode(response.body);
    List<Course> courses = body
        .map((dynamic item) => Course.fromJson(item as Map<String, dynamic>))
        .toList();
    return courses;
  } else {
    throw Exception('Gagal memuat data mata kuliah dari API');
  }
}
