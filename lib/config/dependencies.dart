import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/announcement_repository.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/campus_service.dart';
import '../ui/announcements/announcements_view_model.dart';
import '../ui/home/home_view_model.dart';
import '../ui/schedule/schedule_view_model.dart';
import '../ui/tasks/tasks_view_model.dart';

List<SingleChildWidget> buildProviders() {
  return [
    Provider<CampusService>(create: (_) => CampusService()),
    ProxyProvider<CampusService, ScheduleRepository>(
      update: (_, service, __) => ScheduleRepository(service),
    ),
    ChangeNotifierProvider<TaskRepository>(
      create: (context) => TaskRepository(context.read<CampusService>()),
    ),
    ProxyProvider<CampusService, AnnouncementRepository>(
      update: (_, service, __) => AnnouncementRepository(service),
    ),
    ChangeNotifierProvider<HomeViewModel>(
      create: (context) => HomeViewModel(
        context.read<ScheduleRepository>(),
        context.read<TaskRepository>(),
      )..load(),
    ),
    ChangeNotifierProvider<ScheduleViewModel>(
      create: (context) =>
          ScheduleViewModel(context.read<ScheduleRepository>())..load(),
    ),
    ChangeNotifierProvider<TasksViewModel>(
      create: (context) =>
          TasksViewModel(context.read<TaskRepository>())..load(),
    ),
    ChangeNotifierProvider<AnnouncementsViewModel>(
      create: (context) =>
          AnnouncementsViewModel(context.read<AnnouncementRepository>())
            ..load(),
    ),
  ];
}
