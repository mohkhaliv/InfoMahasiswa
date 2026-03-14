// Halaman Detail Mata Kuliah untuk menampilkan informasi lengkap mata kuliah
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/course.dart';

class CourseDetailPage extends StatelessWidget {
  // Menerima data mata kuliah dari halaman sebelumnya (routing dengan parameter)
  final Course course;

  const CourseDetailPage({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    // Scaffold dengan AppBar untuk navigasi kembali
    return Scaffold(
      appBar: AppBar(
        // Judul halaman menggunakan nama mata kuliah
        title: Text(
          course.title,
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor, // Navy blue
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nama mata kuliah
            Text(
              course.title,
              style: GoogleFonts.roboto(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            // Kode mata kuliah
            Text(
              'Kode: ${course.code}',
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 10),
            // Jumlah SKS
            Text(
              'SKS: ${course.sks}',
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 10),
            // Nama dosen pengampu
            Text(
              'Dosen: ${course.lecturer}',
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 20),
            // Judul deskripsi
            Text(
              'Deskripsi:',
              style: GoogleFonts.roboto(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            // Keterangan mata kuliah
            Text(
              course.description,
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
