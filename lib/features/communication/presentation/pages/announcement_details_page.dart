import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lgp_field/features/communication/domain/entities/announcement.dart';
import 'package:lgp_field/features/communication/presentation/providers/announcement_provider.dart';

class AnnouncementDetailsPage extends ConsumerWidget {
  final String announcementId;

  const AnnouncementDetailsPage({super.key, required this.announcementId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final announcementState = ref.watch(announcementNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Announcement Details')),
      body: announcementState.when(
        data: (announcements) {
          final announcement = announcements.firstWhere(
            (a) => a.id == announcementId,
            orElse: () => throw Exception('Announcement not found'),
          );

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _PriorityBadge(priority: announcement.priority),
                    const Spacer(),
                    Text(
                      DateFormat.yMMMd().add_jm().format(announcement.date),
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  announcement.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  announcement.content,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          );
        },
        error: (e, s) => Center(child: Text('Error: $e')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final AnnouncementPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (priority) {
      case AnnouncementPriority.high:
        color = Colors.red;
        break;
      case AnnouncementPriority.normal:
        color = Colors.blue;
        break;
      case AnnouncementPriority.low:
        color = Colors.grey;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        priority.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
