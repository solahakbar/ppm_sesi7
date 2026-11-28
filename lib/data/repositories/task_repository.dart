import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

class TaskRepository extends ChangeNotifier {
  final CampusService _service;
  List<Task> _tasks = [];
  bool _isLoaded = false;

  TaskRepository(this._service);

  List<Task> get tasks => List.unmodifiable(_tasks);

  Future<List<Task>> getTasks() async {
    if (!_isLoaded) {
      _tasks = await _service.fetchTasks();
      _isLoaded = true;
    }
    return tasks;
  }

  void toggleTask(String taskId, bool isCompleted) {
    _tasks = _tasks
        .map((task) => task.id == taskId
            ? task.copyWith(isCompleted: isCompleted)
            : task)
        .toList();
    notifyListeners();
  }
}
