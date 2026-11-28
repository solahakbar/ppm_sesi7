import 'package:flutter/foundation.dart';

import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';

class AnnouncementsViewModel extends ChangeNotifier {
  final AnnouncementRepository _repository;

  bool isLoading = false;
  String? error;
  List<Announcement> announcements = [];

  AnnouncementsViewModel(this._repository);

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      announcements = await _repository.getAnnouncements();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
