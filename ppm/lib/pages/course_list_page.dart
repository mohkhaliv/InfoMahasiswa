// lib/pages/course_list_page.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/course.dart';
import '../services/api_service.dart';
import 'course_detail_page.dart';
import 'chart_detail_page.dart';

class CourseListPage extends StatefulWidget {
  const CourseListPage({super.key});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  late Future<List<Course>> _futureCourses;
  int touchedIndex = -1;
  String _searchQuery = '';
  int _selectedSemester = 1;

  @override
  void initState() {
    super.initState();
    _futureCourses = fetchCourses();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Course>>(
      future: _futureCourses,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (snapshot.hasData) {
          final courses = snapshot.data!;
          return _buildCoursePage(context, courses);
        }
        return const Center(child: Text('Tidak ada data mata kuliah.'));
      },
    );
  }

  Widget _buildCoursePage(BuildContext context, List<Course> courses) {
    final filteredCourses = _searchQuery.isEmpty
        ? courses
        : courses
            .where((c) =>
                c.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                c.code.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

    final semesterFilteredCourses =
        filteredCourses.where((c) => c.semester == _selectedSemester).toList();

    final semesterList = courses.map((c) => c.semester).toSet().toList()
      ..sort();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Semester:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: _selectedSemester,
                  items: semesterList
                      .map((semester) => DropdownMenuItem<int>(
                            value: semester,
                            child: Text('Semester $semester'),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedSemester = value;
                      });
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Chart Distribusi SKS',
              style: GoogleFonts.roboto(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 170,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  GestureDetector(
                    onTap: courses.isEmpty
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChartDetailPage(
                                    courses: courses,
                                    touchedIndex: touchedIndex),
                              ),
                            );
                          },
                    child: PieChart(
                      PieChartData(
                        pieTouchData: PieTouchData(
                          touchCallback:
                              (FlTouchEvent event, pieTouchResponse) {
                            setState(() {
                              if (!event.isInterestedForInteractions ||
                                  pieTouchResponse == null ||
                                  pieTouchResponse.touchedSection == null) {
                                touchedIndex = -1;
                                return;
                              }
                              touchedIndex = pieTouchResponse
                                  .touchedSection!.touchedSectionIndex;
                            });
                          },
                        ),
                        sections: _buildSemesterPieSections(courses),
                        sectionsSpace: 3,
                        centerSpaceRadius: 40,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Total SKS Semester $_selectedSemester',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.roboto(
                              fontSize: 12, color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getTotalSksForSemester(courses, _selectedSemester)
                                  .toString() +
                              ' SKS',
                          style: GoogleFonts.roboto(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: const Icon(Icons.zoom_in, color: Colors.black87),
                      tooltip: 'Perbesar Chart',
                      onPressed: courses.isEmpty
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChartDetailPage(
                                      courses: courses,
                                      touchedIndex: touchedIndex),
                                ),
                              );
                            },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Daftar Mata Kuliah',
              style: GoogleFonts.roboto(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari mata kuliah...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 24),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: semesterFilteredCourses.length,
              itemBuilder: (context, index) {
                final course = semesterFilteredCourses[index];
                final isHighlighted = courses.indexOf(course) == touchedIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                CourseDetailPage(course: course)),
                      );
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: Card(
                        color:
                            isHighlighted ? Colors.blue.shade50 : Colors.white,
                        elevation: isHighlighted ? 8 : 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color:
                                isHighlighted ? Colors.blue : Colors.grey[300]!,
                            width: isHighlighted ? 2 : 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(course.title,
                                  style: GoogleFonts.roboto(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFF263d87),
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Text(course.code,
                                        style: GoogleFonts.roboto(
                                            fontSize: 14, color: Colors.white)),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Text('${course.sks} SKS',
                                        style: GoogleFonts.roboto(
                                            fontSize: 14, color: Colors.black)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildSemesterPieSections(List<Course> courses) {
    final int sksSemester1 = _getTotalSksForSemester(courses, 1);
    final int sksSemester2 = _getTotalSksForSemester(courses, 2);
    final colors = [const Color(0xFF263d87), Colors.orange.shade400];
    return [
      PieChartSectionData(
        color: colors[0],
        value: sksSemester1.toDouble(),
        title: 'Smt 1',
        radius: 60.0,
        borderSide: const BorderSide(color: Colors.white, width: 2),
      ),
      PieChartSectionData(
        color: colors[1],
        value: sksSemester2.toDouble(),
        title: 'Smt 2',
        radius: 60.0,
        borderSide: const BorderSide(color: Colors.white, width: 2),
      ),
    ];
  }

  int _getTotalSksForSemester(List<Course> courses, int semester) {
    return courses
        .where((c) => c.semester == semester)
        .fold<int>(0, (sum, c) => sum + c.sks);
  }
}
