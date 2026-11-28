import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';

class ScheduleViewModel extends ChangeNotifier {
  final ScheduleRepository _repository;

  bool isLoading = false;
  String? error;
  List<Course> courses = [];
  String selectedDay = 'Senin';

  ScheduleViewModel(this._repository);

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      courses = await _repository.getCourses();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void selectDay(String day) {
    selectedDay = day;
    notifyListeners();
  }

  List<Course> get selectedCourses =>
      courses.where((course) => course.day == selectedDay).toList();
}
