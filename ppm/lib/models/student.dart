// Model Student untuk menyimpan data mahasiswa
class Student {
  final String name;
  final String nim;
  final String programStudi;
  final String tahunAngkatan;

  const Student({
    required this.name,
    required this.nim,
    required this.programStudi,
    required this.tahunAngkatan,
  });
}

// Data mahasiswa untuk Halaman Profil Mahasiswa
const student = Student(
  name: 'Nyoman Ayu Carmenita',
  nim: '224091440202',
  programStudi: 'Teknik Informatika',
  tahunAngkatan: '2022',
);
