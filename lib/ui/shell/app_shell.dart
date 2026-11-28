import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../announcements/announcements_view_model.dart';
import '../home/home_view_model.dart';
import '../home/home_screen.dart';
import '../schedule/schedule_screen.dart';
import '../tasks/tasks_view_model.dart';
import '../tasks/tasks_screen.dart';
import '../announcements/announcements_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const _titles = ['Beranda', 'Jadwal', 'Tugas', 'Pengumuman'];
  static const _pages = [
    HomeScreen(),
    ScheduleScreen(),
    TasksScreen(),
    AnnouncementsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('NusaKampus', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 21)),
          Text(_titles[_selectedIndex], style: const TextStyle(fontSize: 12, color: Colors.blueGrey, fontWeight: FontWeight.normal)),
        ]),
        actions: [
          IconButton(
            tooltip: 'Muat ulang halaman',
            onPressed: () {
              switch (_selectedIndex) {
                case 0:
                  context.read<HomeViewModel>().load();
                  break;
                case 1:
                  // Jadwal juga dapat dimuat ulang dengan tarik ke bawah.
                  break;
                case 2:
                  context.read<TasksViewModel>().load();
                  break;
                case 3:
                  context.read<AnnouncementsViewModel>().load();
                  break;
              }
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Beranda'),
          const NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month_rounded), label: 'Jadwal'),
          NavigationDestination(
            icon: _TaskTabIcon(completed: false),
            selectedIcon: _TaskTabIcon(completed: true),
            label: 'Tugas',
          ),
          const NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign_rounded), label: 'Info'),
        ],
      ),
    );
  }
}

class _TaskTabIcon extends StatelessWidget {
  final bool completed;
  const _TaskTabIcon({required this.completed});

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksViewModel>(
      builder: (context, vm, _) {
        final count = vm.pendingTasks.length;
        return Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          child: Icon(completed ? Icons.checklist_rounded : Icons.checklist_outlined),
        );
      },
    );
  }
}
