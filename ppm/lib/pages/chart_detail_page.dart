import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/course.dart';

class ChartDetailPage extends StatefulWidget {
  final List<Course> courses;
  final int? touchedIndex;
  const ChartDetailPage({Key? key, required this.courses, this.touchedIndex})
      : super(key: key);

  @override
  State<ChartDetailPage> createState() => _ChartDetailPageState();
}

class _ChartDetailPageState extends State<ChartDetailPage> {
  int? _touchedIndex;

  @override
  void initState() {
    super.initState();
    _touchedIndex = widget.touchedIndex;
  }

  @override
  Widget build(BuildContext context) {
    final courses = widget.courses;
    if (courses.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detail Chart SKS'),
        ),
        body: const Center(
          child: Text('Tidak ada data untuk chart.'),
        ),
      );
    }
    final int? safeTouchedIndex = (_touchedIndex != null &&
            _touchedIndex! >= 0 &&
            _touchedIndex! < courses.length)
        ? _touchedIndex
        : null;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Chart SKS'),
      ),
      body: Center(
        child: SizedBox(
          height: 350,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (FlTouchEvent event, pieTouchResponse) {
                      setState(() {
                        if (!event.isInterestedForInteractions ||
                            pieTouchResponse == null ||
                            pieTouchResponse.touchedSection == null) {
                          _touchedIndex = null;
                          return;
                        }
                        _touchedIndex = pieTouchResponse
                            .touchedSection!.touchedSectionIndex;
                      });
                    },
                  ),
                  sections: List.generate(courses.length, (index) {
                    final isTouched = index == safeTouchedIndex;
                    final radius = isTouched ? 140.0 : 120.0;
                    final colors = [
                      const Color(0xFF263d87),
                      Colors.blue.shade400,
                      Colors.green.shade400,
                      Colors.orange.shade400,
                      Colors.purple.shade400,
                    ];
                    return PieChartSectionData(
                      color: colors[index % colors.length],
                      value: courses[index].sks.toDouble(),
                      title: courses[index].title,
                      radius: radius,
                      borderSide: BorderSide(
                          color: Colors.white, width: isTouched ? 3 : 1),
                      titleStyle: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    );
                  }),
                  sectionsSpace: 4,
                  centerSpaceRadius: 60,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                    if (safeTouchedIndex != null &&
                        safeTouchedIndex < courses.length) ...[
                      Text(
                        courses[safeTouchedIndex].title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${courses[safeTouchedIndex].sks} SKS',
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ] else ...[
                      Text(
                        'Total SKS',
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        courses
                                .fold<int>(0, (sum, c) => sum + c.sks)
                                .toString() +
                            ' SKS',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87),
                      ),
                    ]
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
