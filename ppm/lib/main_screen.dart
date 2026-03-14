// Halaman utama dengan navigasi bawah persisten dan AppBar dinamis
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/student.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/course_list_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  // Indeks halaman awal diatur ke 1 untuk membuka Beranda
  int _selectedIndex = 1;

  // Daftar judul AppBar berdasarkan halaman yang dipilih
  static const List<String> _titles = [
    'Mata Kuliah', // Halaman Daftar Mata Kuliah
    'InfoMahasiswa App', // Halaman Beranda
    'Profil Mahasiswa', // Halaman Profil
  ];

  // Fungsi untuk mengubah halaman saat navigasi bawah diklik
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold untuk struktur utama dengan AppBar dan navigasi bawah
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // Latar putih
      // AppBar dinamis berdasarkan halaman yang dipilih dengan warna navy blue
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor, // Navy blue
        foregroundColor: Colors.white,
      ),
      // IndexedStack untuk mempertahankan status halaman
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          CourseListPage(),
          HomePage(student: student),
          ProfilePage(student: student),
        ],
      ),
      // BottomNavigationBar untuk navigasi antar halaman
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white, // Warna latar navigasi putih
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.book),
            label: 'Mata Kuliah',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            label: 'Profil',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor:
            Theme.of(context).primaryColor, // Navy blue untuk item terpilih
        unselectedItemColor: Colors.grey[500],
        selectedLabelStyle: GoogleFonts.roboto(fontSize: 12),
        unselectedLabelStyle: GoogleFonts.roboto(fontSize: 12),
        onTap: _onItemTapped,
      ),
    );
  }
}
