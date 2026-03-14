// lib/pages/home_page.dart

// Halaman Beranda dan teks sambutan
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/student.dart';
import 'about_page.dart';
import '../models/useless_fact.dart';
import '../services/api_service.dart';

class HomePage extends StatefulWidget {
  final Student student;
  const HomePage({super.key, required this.student});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  UselessFact? _fact;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNewFact();
  }

  Future<void> _fetchNewFact() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final newFact = await fetchRandomFact();
      setState(() {
        _fact = newFact;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _fact = const UselessFact(
          text:
              'Gagal memuat fakta. Silakan periksa koneksi internet Anda dan coba lagi.',
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Kode yang menyebabkan error sudah dihapus dari sini.
    // Tidak perlu lagi menghitung distribusi SKS di halaman beranda.

    return Scaffold(
      backgroundColor: Colors.white,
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
                // Teks sambutan dengan nama mahasiswa
                Text(
                  'Selamat datang, ${widget.student.name}.',
                  style: GoogleFonts.roboto(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                // Deskripsi singkat aplikasi
                Text(
                  'Aplikasi ini menyediakan informasi mahasiswa dan mata kuliah.',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Tombol navigasi ke Halaman Tentang dengan warna navy blue
                ElevatedButton(
                  onPressed: () {
                    // Navigasi ke Halaman Tentang menggunakan Navigator.push
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).primaryColor, // Navy blue
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Tentang Aplikasi',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 80), // Give space for the bottom card
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 16),
        child: Opacity(
          opacity: 0.9,
          child: Card(
            elevation: 1,
            color: Colors.grey[100],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Fakta Hari ini',
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_isLoading)
                    SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  else
                    Text(
                      _fact?.text ?? 'Tekan tombol untuk fakta baru.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        fontSize: 13,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                    ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: _isLoading ? null : _fetchNewFact,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('Fakta Lain',
                        style: TextStyle(fontSize: 13)),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
