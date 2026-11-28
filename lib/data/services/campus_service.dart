import '../../domain/models/announcement.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

/// Sumber data contoh. Future.delayed() digunakan untuk meniru proses server.
class CampusService {
  Future<List<Course>> fetchCourses() async {
    await Future.delayed(const Duration(milliseconds: 650));
    final data = <Map<String, dynamic>>[
      {'id': 'C01', 'name': 'Pemrograman Mobile', 'lecturer': 'Dina Puspita, M.Kom.', 'room': 'Lab Komputer 2', 'day': 'Senin', 'startTime': '08:00', 'endTime': '10:30'},
      {'id': 'C02', 'name': 'Basis Data Lanjut', 'lecturer': 'R. Firmansyah, M.Kom.', 'room': 'Ruang 304', 'day': 'Senin', 'startTime': '13:00', 'endTime': '15:30'},
      {'id': 'C03', 'name': 'Rekayasa Perangkat Lunak', 'lecturer': 'Nadia Rahma, M.T.', 'room': 'Ruang 302', 'day': 'Selasa', 'startTime': '09:00', 'endTime': '11:30'},
      {'id': 'C04', 'name': 'Pengolahan Citra Digital', 'lecturer': 'Agus Setiawan, M.Kom.', 'room': 'Lab Multimedia', 'day': 'Rabu', 'startTime': '08:00', 'endTime': '10:30'},
      {'id': 'C05', 'name': 'Jaringan Komputer', 'lecturer': 'Budi Santoso, M.T.', 'room': 'Lab Jaringan', 'day': 'Kamis', 'startTime': '10:00', 'endTime': '12:30'},
      {'id': 'C06', 'name': 'Kecerdasan Buatan', 'lecturer': 'Siti Nurhaliza, M.Kom.', 'room': 'Ruang 305', 'day': 'Jumat', 'startTime': '08:30', 'endTime': '11:00'},
    ];
    return data.map(Course.fromJson).toList();
  }

  Future<List<Task>> fetchTasks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final data = <Map<String, dynamic>>[
      {'id': 'T01', 'title': 'Membuat aplikasi daftar tugas', 'courseName': 'Pemrograman Mobile', 'description': 'Buat tampilan daftar tugas menggunakan Flutter.', 'dueDate': '30 Nov 2026', 'isCompleted': false},
      {'id': 'T02', 'title': 'Rancangan database perpustakaan', 'courseName': 'Basis Data Lanjut', 'description': 'Buat ERD dan normalisasi sampai 3NF.', 'dueDate': '02 Des 2026', 'isCompleted': false},
      {'id': 'T03', 'title': 'Laporan analisis kebutuhan', 'courseName': 'Rekayasa Perangkat Lunak', 'description': 'Susun kebutuhan fungsional dan nonfungsional.', 'dueDate': '04 Des 2026', 'isCompleted': false},
      {'id': 'T04', 'title': 'Praktikum filtering citra', 'courseName': 'Pengolahan Citra Digital', 'description': 'Bandingkan hasil median dan high-pass filter.', 'dueDate': '25 Nov 2026', 'isCompleted': true},
    ];
    return data.map(Task.fromJson).toList();
  }

  Future<List<Announcement>> fetchAnnouncements() async {
    await Future.delayed(const Duration(milliseconds: 550));
    final data = <Map<String, dynamic>>[
      {'id': 'A01', 'title': 'Jadwal Ujian Akhir Semester', 'content': 'Jadwal UAS akan diumumkan melalui portal akademik. Mahasiswa diharapkan memeriksa jadwal secara berkala dan menyelesaikan administrasi sebelum ujian.', 'category': 'Akademik', 'date': '28 Nov 2026', 'isImportant': true},
      {'id': 'A02', 'title': 'Pemeliharaan Laboratorium Komputer', 'content': 'Laboratorium komputer akan menjalani pemeliharaan pada Sabtu pukul 08.00–15.00. Mohon tidak meninggalkan barang pribadi di dalam ruangan.', 'category': 'Fasilitas', 'date': '26 Nov 2026', 'isImportant': false},
      {'id': 'A03', 'title': 'Pendaftaran Seminar Teknologi', 'content': 'Pendaftaran seminar teknologi informasi telah dibuka untuk seluruh mahasiswa. Informasi pendaftaran dapat diperoleh melalui bagian kemahasiswaan.', 'category': 'Kemahasiswaan', 'date': '24 Nov 2026', 'isImportant': false},
    ];
    return data.map(Announcement.fromJson).toList();
  }
}
