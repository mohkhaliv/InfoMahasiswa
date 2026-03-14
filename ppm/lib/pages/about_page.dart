// Halaman Tentang untuk menampilkan informasi aplikasi dan identitas pembuat
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold dengan AppBar untuk navigasi kembali
    return Scaffold(
      appBar: AppBar(
        // Judul halaman menggunakan font Roboto
        title: Text(
          'Tentang Aplikasi',
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor, // Navy blue
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Judul aplikasi
                Text(
                  'InfoMahasiswa App',
                  style: GoogleFonts.roboto(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Deskripsi fungsi aplikasi, informatif dan singkat
                Text(
                  'InfoMahasiswa adalah aplikasi untuk melihat informasi mahasiswa dan daftar mata kuliah. Dibuat dengan Flutter untuk pengalaman pengguna yang modern dan responsif.',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Versi aplikasi
                Text(
                  'Versi: 1.0.0',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Informasi pembuat (kelompok)
                Text(
                  'Dibuat oleh:',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Mohammed Athallah Ihsan Al Khaliv (22309141009)',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Annisa Tazkia Mubarok (22309141010)',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
