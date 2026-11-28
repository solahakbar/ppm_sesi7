import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/widgets/loading_view.dart';
import '../core/widgets/section_header.dart';
import 'schedule_view_model.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ScheduleViewModel>();
    const days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        if (vm.isLoading && vm.courses.isEmpty) return const LoadingView();
        if (vm.error != null && vm.courses.isEmpty) {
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
              const SectionHeader(title: 'Jadwal Kuliah', subtitle: 'Pilih hari untuk melihat jadwal perkuliahan'),
              const SizedBox(height: 18),
              SegmentedButton<String>(
                segments: days.map((day) => ButtonSegment<String>(value: day, label: Text(day.substring(0, 3)))).toList(),
                selected: {vm.selectedDay},
                onSelectionChanged: (selection) => vm.selectDay(selection.first),
                showSelectedIcon: false,
              ),
              const SizedBox(height: 20),
              Text(vm.selectedDay, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              if (vm.selectedCourses.isEmpty)
                const Card(child: Padding(padding: EdgeInsets.all(20), child: Text('Tidak ada jadwal kuliah pada hari ini.'))),
              ...vm.selectedCourses.map((course) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 5,
                            height: 90,
                            decoration: BoxDecoration(color: const Color(0xFF12A594), borderRadius: BorderRadius.circular(8)),
                          ),
                          const SizedBox(width: 14),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('${course.startTime} – ${course.endTime}', style: const TextStyle(color: Color(0xFF12A594), fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(course.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 5),
                            Text(course.lecturer),
                            const SizedBox(height: 5),
                            Row(children: [const Icon(Icons.location_on_outlined, size: 16), const SizedBox(width: 4), Text(course.room)]),
                          ])),
                        ],
                      ),
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }
}
