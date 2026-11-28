import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/widgets/loading_view.dart';
import '../core/widgets/section_header.dart';
import '../../domain/models/task.dart';
import 'tasks_view_model.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<TasksViewModel>();
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        if (vm.isLoading && vm.tasks.isEmpty) return const LoadingView();
        if (vm.error != null && vm.tasks.isEmpty) {
          return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(vm.error!),
            const SizedBox(height: 12),
            FilledButton(onPressed: vm.load, child: const Text('Coba Lagi')),
          ]));
        }
        return RefreshIndicator(
          onRefresh: vm.load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              const SectionHeader(title: 'Daftar Tugas', subtitle: 'Centang tugas jika sudah selesai dikerjakan'),
              const SizedBox(height: 20),
              _TaskGroup(title: 'Belum Selesai', count: vm.pendingTasks.length, icon: Icons.pending_actions_rounded, children: vm.pendingTasks.map((task) => _TaskTile(task: task, onChanged: (value) => vm.toggleTask(task, value))).toList()),
              const SizedBox(height: 20),
              _TaskGroup(title: 'Selesai', count: vm.completedTasks.length, icon: Icons.task_alt_rounded, children: vm.completedTasks.map((task) => _TaskTile(task: task, onChanged: (value) => vm.toggleTask(task, value))).toList()),
            ],
          ),
        );
      },
    );
  }
}

class _TaskGroup extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;
  final List<Widget> children;

  const _TaskGroup({required this.title, required this.count, required this.icon, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(icon, color: const Color(0xFF176B87)),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(width: 8),
        Chip(label: Text('$count'), visualDensity: VisualDensity.compact),
      ]),
      const SizedBox(height: 8),
      if (children.isEmpty)
        const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('Tidak ada tugas di bagian ini.'))),
      ...children,
    ]);
  }
}

class _TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<bool> onChanged;

  const _TaskTile({required this.task, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      child: CheckboxListTile(
        value: task.isCompleted,
        onChanged: (value) => onChanged(value ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(task.title, style: TextStyle(fontWeight: FontWeight.w600, decoration: task.isCompleted ? TextDecoration.lineThrough : null)),
        subtitle: Text('${task.courseName} • Tenggat ${task.dueDate}'),
        secondary: const Icon(Icons.assignment_outlined, color: Color(0xFF176B87)),
      ),
    );
  }
}
