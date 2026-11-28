import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/domain/models/announcement.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

class FakeCampusService extends CampusService {
  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    return const [
      Announcement(
        id: 'A-test',
        title: 'Pengumuman Uji',
        content: 'Isi pengumuman untuk pengujian.',
        category: 'Akademik',
        date: '28 Nov 2026',
        isImportant: true,
      ),
    ];
  }
}

void main() {
  test('AnnouncementsViewModel memuat daftar pengumuman', () async {
    final repository = AnnouncementRepository(FakeCampusService());
    final viewModel = AnnouncementsViewModel(repository);

    await viewModel.load();

    expect(viewModel.isLoading, isFalse);
    expect(viewModel.error, isNull);
    expect(viewModel.announcements, hasLength(1));
    expect(viewModel.announcements.first.title, 'Pengumuman Uji');

    viewModel.dispose();
  });
}
