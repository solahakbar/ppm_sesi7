import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/widgets/loading_view.dart';
import '../core/widgets/section_header.dart';
import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<HomeViewModel>();
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        if (vm.isLoading && vm.todayCourses.isEmpty && vm.pendingTasks.isEmpty) {
          return const LoadingView();
        }
        if (vm.error != null && vm.todayCourses.isEmpty && vm.pendingTasks.isEmpty) {
          return ErrorView(message: vm.error!, onRetry: vm.load);
        }
        return RefreshIndicator(
          onRefresh: vm.load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              _WelcomeCard(),
              const SizedBox(height: 24),
              const SectionHeader(title: 'Kuliah Hari Ini', subtitle: 'Jadwal perkuliahan kamu'),
              const SizedBox(height: 12),
              if (vm.todayCourses.isEmpty)
                const _EmptyCard(message: 'Tidak ada jadwal kuliah hari ini. Semangat menjalani harimu!'),
              ...vm.todayCourses.map((course) => Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(14),
                      leading: const CircleAvatar(backgroundColor: Color(0xFFE6F5F2), child: Icon(Icons.menu_book_rounded, color: Color(0xFF12A594))),
                      title: Text(course.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${course.startTime}–${course.endTime} • ${course.room}\n${course.lecturer}'),
                      isThreeLine: true,
                    ),
                  )),
              const SizedBox(height: 24),
              SectionHeader(title: 'Tugas Belum Selesai', subtitle: '${vm.pendingTasks.length} tugas perlu dikerjakan'),
              const SizedBox(height: 12),
              if (vm.pendingTasks.isEmpty)
                const _EmptyCard(message: 'Semua tugas sudah selesai. Kerja bagus!'),
              ...vm.pendingTasks.take(4).map((task) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.assignment_outlined, color: Color(0xFF176B87)),
                      title: Text(task.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${task.courseName} • Tenggat ${task.dueDate}'),
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 11 ? 'Selamat pagi' : hour < 15 ? 'Selamat siang' : hour < 18 ? 'Selamat sore' : 'Selamat malam';
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(colors: [Color(0xFF142B4A), Color(0xFF176B87)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.waving_hand_rounded, color: Color(0xFFFFD166), size: 28),
          const SizedBox(height: 12),
          Text(greeting, style: const TextStyle(color: Colors.white70, fontSize: 15)),
          const SizedBox(height: 4),
          const Text('Selamat datang di NusaKampus!', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Atur jadwal, selesaikan tugas, dan dapatkan informasi kampus dalam satu aplikasi.', style: TextStyle(color: Colors.white70, height: 1.4)),
        ],
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  final String message;
  const _EmptyCard({required this.message});

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            const Icon(Icons.info_outline, color: Color(0xFF12A594)),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ]),
        ),
      );
}
