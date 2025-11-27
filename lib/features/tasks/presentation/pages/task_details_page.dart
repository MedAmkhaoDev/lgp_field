import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lgp_field/features/tasks/domain/entities/task.dart';
import 'package:lgp_field/features/tasks/presentation/providers/tasks_provider.dart';

class TaskDetailsPage extends ConsumerWidget {
  final String taskId;

  const TaskDetailsPage({super.key, required this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksState = ref.watch(tasksNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Task Details')),
      body: tasksState.when(
        data: (tasks) {
          final task = tasks.firstWhere(
            (t) => t.id == taskId,
            orElse: () => Task(
              id: '0',
              title: 'Unknown',
              description: '',
              dueDate: DateTime.now(),
              priority: TaskPriority.low,
              status: TaskStatus.todo,
            ),
          );

          if (task.id == '0') {
            return const Center(child: Text('Task not found'));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                _PriorityBadge(priority: task.priority),
                const SizedBox(height: 24),
                Text(
                  'Description',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(task.description),
                const SizedBox(height: 24),
                Text(
                  'Due Date',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(DateFormat.yMMMd().format(task.dueDate)),
                const Spacer(),
                if (task.status != TaskStatus.done)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        ref
                            .read(tasksNotifierProvider.notifier)
                            .updateStatus(task.id, TaskStatus.done);
                        Navigator.pop(context);
                      },
                      child: const Text('Mark as Done'),
                    ),
                  ),
              ],
            ),
          );
        },
        error: (error, stack) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final TaskPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (priority) {
      case TaskPriority.high:
        color = Colors.red;
        break;
      case TaskPriority.medium:
        color = Colors.orange;
        break;
      case TaskPriority.low:
        color = Colors.green;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        priority.name.toUpperCase(),
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
