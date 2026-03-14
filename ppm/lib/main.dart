// Titik masuk aplikasi InfoMahasiswa
import 'package:flutter/material.dart';
import 'main_screen.dart';

// Fungsi utama untuk menjalankan aplikasi
void main() {
  runApp(const MyApp());
}

// Kelas utama aplikasi dengan konfigurasi tema dan halaman awal
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp untuk mengatur tema dan navigasi
    return MaterialApp(
      title: 'InfoMahasiswa App',
      // Tema konsisten dengan warna navy blue (#061853) dan latar putih
      theme: ThemeData(
        primaryColor: const Color(0xFF263d87), // Warna utama navy blue
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Halaman utama aplikasi
      home: const MainScreen(),
    );
  }
}
