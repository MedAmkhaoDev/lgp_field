import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lgp_field/features/communication/domain/entities/announcement.dart';
import 'package:lgp_field/features/communication/presentation/providers/announcement_provider.dart';

class AnnouncementListPage extends ConsumerWidget {
  const AnnouncementListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final announcementState = ref.watch(announcementNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Announcements')),
      body: announcementState.when(
        data: (announcements) {
          if (announcements.isEmpty) {
            return const Center(child: Text('No announcements'));
          }
          return ListView.builder(
            itemCount: announcements.length,
            itemBuilder: (context, index) {
              final announcement = announcements[index];
              return Card(
                color: announcement.isRead ? null : Colors.blue.shade50,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: _PriorityIcon(priority: announcement.priority),
                  title: Text(
                    announcement.title,
                    style: TextStyle(
                      fontWeight: announcement.isRead
                          ? FontWeight.normal
                          : FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        DateFormat.yMMMd().add_jm().format(announcement.date),
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        announcement.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  onTap: () {
                    context.push('/announcements/${announcement.id}');
                    if (!announcement.isRead) {
                      ref
                          .read(announcementNotifierProvider.notifier)
                          .markAsRead(announcement.id);
                    }
                  },
                ),
              );
            },
          );
        },
        error: (e, s) => Center(child: Text('Error: $e')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _PriorityIcon extends StatelessWidget {
  final AnnouncementPriority priority;

  const _PriorityIcon({required this.priority});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;

    switch (priority) {
      case AnnouncementPriority.high:
        icon = Icons.priority_high;
        color = Colors.red;
        break;
      case AnnouncementPriority.normal:
        icon = Icons.notifications;
        color = Colors.blue;
        break;
      case AnnouncementPriority.low:
        icon = Icons.info_outline;
        color = Colors.grey;
        break;
    }

    return CircleAvatar(
      backgroundColor: color.withValues(alpha: 0.1),
      child: Icon(icon, color: color),
    );
  }
}
