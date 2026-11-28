import 'package:flutter/foundation.dart';

import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';

class TasksViewModel extends ChangeNotifier {
  final TaskRepository _repository;

  bool isLoading = false;
  String? error;
  List<Task> tasks = [];

  TasksViewModel(this._repository) {
    _repository.addListener(_syncTasks);
  }

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      tasks = await _repository.getTasks();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void _syncTasks() {
    tasks = _repository.tasks;
    notifyListeners();
  }

  void toggleTask(Task task, bool checked) {
    _repository.toggleTask(task.id, checked);
  }

  List<Task> get pendingTasks => tasks.where((task) => !task.isCompleted).toList();
  List<Task> get completedTasks => tasks.where((task) => task.isCompleted).toList();

  @override
  void dispose() {
    _repository.removeListener(_syncTasks);
    super.dispose();
  }
}
