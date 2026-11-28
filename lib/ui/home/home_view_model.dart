import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

class HomeViewModel extends ChangeNotifier {
  final ScheduleRepository _scheduleRepository;
  final TaskRepository _taskRepository;

  bool isLoading = false;
  String? error;
  List<Course> todayCourses = [];
  List<Task> pendingTasks = [];

  HomeViewModel(this._scheduleRepository, this._taskRepository) {
    _taskRepository.addListener(_refreshPendingTasks);
  }

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _scheduleRepository.getCourses(),
        _taskRepository.getTasks(),
      ]);
      final now = DateTime.now();
      final weekdays = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
      final today = weekdays[now.weekday - 1];
      todayCourses = (results[0] as List<Course>)
          .where((course) => course.day == today)
          .toList();
      pendingTasks = (results[1] as List<Task>)
          .where((task) => !task.isCompleted)
          .toList();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void _refreshPendingTasks() {
    pendingTasks = _taskRepository.tasks
        .where((task) => !task.isCompleted)
        .toList();
    notifyListeners();
  }

  @override
  void dispose() {
    _taskRepository.removeListener(_refreshPendingTasks);
    super.dispose();
  }
}
