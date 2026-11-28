# NusaKampus

Aplikasi akademik Flutter sederhana untuk membantu mahasiswa melihat jadwal kuliah, mengelola tugas, dan membaca pengumuman kampus.

## Fitur aplikasi
1. **Beranda** — ringkasan jadwal kuliah hari ini dan tugas yang belum selesai.
2. **Jadwal** — jadwal kuliah Senin sampai Jumat menggunakan `SegmentedButton`.
3. **Tugas** — daftar tugas menggunakan `CheckboxListTile`; tugas yang dicentang berpindah ke bagian Selesai.
4. **Pengumuman** — daftar informasi kampus dan detail pengumuman.
5. **NavigationBar** — navigasi empat tab.
6. **Simulasi server** — data contoh dimuat melalui `Future.delayed()`.

## Arsitektur
Aplikasi menerapkan pemisahan lapisan:
- **View**: widget pada folder `ui/` yang menampilkan tampilan.
- **ViewModel**: `ChangeNotifier` yang mengelola state halaman.
- **Repository**: perantara antara ViewModel dan sumber data.
- **Service**: `CampusService` sebagai sumber data simulasi server.

Dependency didaftarkan melalui `MultiProvider` di `config/dependencies.dart`. View mengambil dependency dengan `context.read()`.

## Struktur folder
```text
lib/
├── main.dart
├── app.dart
├── config/
│   └── dependencies.dart
├── domain/
│   └── models/
│       ├── course.dart
│       ├── task.dart
│       └── announcement.dart
├── data/
│   ├── services/
│   │   └── campus_service.dart
│   └── repositories/
│       ├── schedule_repository.dart
│       ├── task_repository.dart
│       └── announcement_repository.dart
└── ui/
    ├── core/
    │   └── widgets/
    ├── shell/
    │   └── app_shell.dart
    ├── home/
    ├── schedule/
    ├── tasks/
    └── announcements/
        ├── announcements_view_model.dart
        └── announcements_screen.dart

test/
└── announcements_view_model_test.dart
```

## Menjalankan aplikasi
Pastikan Flutter SDK sudah terpasang. Dari direktori project jalankan:

```bash
flutter pub get
flutter run
```

## Menjalankan test
```bash
flutter test
```

## Screenshot untuk laporan
Ambil screenshot asli dari emulator/HP dan simpan pada folder `screenshots/` dengan nama:
- `home_before.png` — Beranda sebelum tugas dicentang.
- `home_after.png` — Beranda setelah tugas dicentang.
- `schedule.png` — halaman Jadwal.
- `tasks.png` — halaman Tugas.
- `announcements.png` — halaman Pengumuman.
- `flutter_test.png` — hasil perintah `flutter test`.

### Beranda sebelum tugas dicentang
<img width="536" height="767" alt="image" src="https://github.com/user-attachments/assets/6a382065-09ab-454f-9bbd-afb4c1e75de4" />



### Beranda setelah tugas dicentang
<img width="540" height="767" alt="image" src="https://github.com/user-attachments/assets/6353e358-7f1b-40b2-9681-54d4c65b4e33" />


### Jadwal
<img width="543" height="763" alt="image" src="https://github.com/user-attachments/assets/4e61be6a-a426-4477-a2c1-5e1cea862923" />


### Tugas
<img width="541" height="767" alt="image" src="https://github.com/user-attachments/assets/aa588286-9452-42bc-899e-acef2d13f698" />


### Pengumuman
<img width="533" height="767" alt="image" src="https://github.com/user-attachments/assets/de4d578a-2ebf-4afc-b5d7-7dcccce3e003" />


### Hasil flutter test
<img width="505" height="173" alt="image" src="https://github.com/user-attachments/assets/e587c5c6-0101-4bd1-b243-ef07bd0d0054" />


## Catatan
Data pada aplikasi merupakan data contoh yang dibuat oleh `CampusService`, bukan data akademik kampus sungguhan. Jadwal Beranda mengikuti hari pada perangkat saat aplikasi dijalankan.
