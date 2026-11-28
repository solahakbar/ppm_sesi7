import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/widgets/loading_view.dart';
import '../core/widgets/section_header.dart';
import 'announcements_view_model.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<AnnouncementsViewModel>();
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        if (vm.isLoading && vm.announcements.isEmpty) return const LoadingView();
        if (vm.error != null && vm.announcements.isEmpty) {
          return ErrorView(message: vm.error!, onRetry: vm.load);
        }
        return RefreshIndicator(
          onRefresh: vm.load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              const SectionHeader(title: 'Pengumuman Kampus', subtitle: 'Informasi terbaru untuk mahasiswa'),
              const SizedBox(height: 16),
              ...vm.announcements.map((announcement) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        showDragHandle: true,
                        builder: (context) => Padding(
                          padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
                          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(announcement.category.toUpperCase(), style: const TextStyle(color: Color(0xFF12A594), fontWeight: FontWeight.bold, letterSpacing: 1)),
                            const SizedBox(height: 10),
                            Text(announcement.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(announcement.date, style: Theme.of(context).textTheme.bodySmall),
                            const SizedBox(height: 18),
                            Text(announcement.content, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5)),
                          ]),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(17),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: const Color(0xFFE6F5F2), borderRadius: BorderRadius.circular(20)), child: Text(announcement.category, style: const TextStyle(color: Color(0xFF087E70), fontSize: 12, fontWeight: FontWeight.bold))),
                            const Spacer(),
                            if (announcement.isImportant) const Icon(Icons.push_pin_rounded, color: Colors.deepOrange, size: 18),
                          ]),
                          const SizedBox(height: 12),
                          Text(announcement.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 7),
                          Text(announcement.content, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(height: 1.4, color: Colors.blueGrey)),
                          const SizedBox(height: 12),
                          Row(children: [
                            const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.blueGrey),
                            const SizedBox(width: 6),
                            Text(announcement.date, style: const TextStyle(fontSize: 12, color: Colors.blueGrey)),
                            const Spacer(),
                            const Text('Baca selengkapnya', style: TextStyle(fontSize: 12, color: Color(0xFF176B87), fontWeight: FontWeight.bold)),
                          ]),
                        ]),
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
