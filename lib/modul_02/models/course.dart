// Model data untuk mata kuliah
class Course {
  final String code;
  final String name;
  final String lecturer;
  final int sks;
  final double progress;
  final String room;
  final String category;

  const Course({
    required this.code,
    required this.name,
    required this.lecturer,
    required this.sks,
    required this.progress,
    required this.category,
    this.room = 'Lab Komputer 3',
  });

  // Data dummy untuk bahan praktikum & testing
  static List<Course> getSampleCourses() {
    return const [
      Course(
        code: 'TRPL501',
        name: 'Pemrograman Perangkat Bergerak',
        lecturer: 'Sepyan Purnama Kristanto',
        sks: 4,
        progress: 0.25,
        room: 'Lab Komputer 3',
        category: 'Praktikum',
      ),
      Course(
        code: 'TRPL502',
        name: 'Arsitektur Perangkat Lunak',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.40,
        room: 'Ruang Teori 201',
        category: 'Teori',
      ),
      Course(
        code: 'TRPL503',
        name: 'Manajemen Proyek Agile & DevOps',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.60,
        room: 'Ruang Teori 104',
        category: 'Teori',
      ),
      Course(
        code: 'TRPL504',
        name: 'Penjaminan Mutu Perangkat Lunak (QA)',
        lecturer: 'Tim Dosen TRPL',
        sks: 2,
        progress: 0.15,
        room: 'Lab Jaringan',
        category: 'Praktikum',
      ),
      Course(
        code: 'TRPL505',
        name: 'Pemrograman Web',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.50,
        room: 'Lab Komputer 2',
        category: 'Praktikum',
      ),
      Course(
        code: 'TRPL506',
        name: 'Basis Data',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.45,
        room: 'Lab Komputer 1',
        category: 'Teori',
      ),
      Course(
        code: 'TRPL507',
        name: 'Interaksi Manusia dan Komputer',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.35,
        room: 'Ruang Teori 202',
        category: 'Teori',
      ),
      Course(
        code: 'TRPL508',
        name: 'Pengujian Perangkat Lunak',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.30,
        room: 'Lab Jaringan',
        category: 'Praktikum',
      ),
      Course(
        code: 'TRPL509',
        name: 'Keamanan Aplikasi',
        lecturer: 'Tim Dosen TRPL',
        sks: 3,
        progress: 0.20,
        room: 'Ruang Teori 203',
        category: 'Teori',
      ),
    ];
  }
}
