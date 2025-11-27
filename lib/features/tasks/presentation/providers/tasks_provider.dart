import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/tasks/data/datasources/tasks_local_data_source.dart';
import 'package:lgp_field/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:lgp_field/features/tasks/domain/entities/task.dart';
import 'package:lgp_field/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:uuid/uuid.dart';

final tasksLocalDataSourceProvider = Provider<TasksLocalDataSource>((ref) {
  return TasksLocalDataSource(ref.watch(isarServiceProvider));
});

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepositoryImpl(ref.watch(tasksLocalDataSourceProvider));
});

final tasksNotifierProvider =
    StateNotifierProvider<TasksNotifier, AsyncValue<List<Task>>>((ref) {
      return TasksNotifier(ref.watch(tasksRepositoryProvider));
    });

class TasksNotifier extends StateNotifier<AsyncValue<List<Task>>> {
  final TasksRepository _repository;

  TasksNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadTasks();
  }

  Future<void> loadTasks() async {
    state = const AsyncValue.loading();
    final result = await _repository.getTasks();
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (tasks) {
        if (tasks.isEmpty) {
          _seedTasks();
        } else {
          state = AsyncValue.data(tasks);
        }
      },
    );
  }

  Future<void> _seedTasks() async {
    final tasks = [
      Task(
        id: const Uuid().v4(),
        title: 'Inspect Equipment',
        description: 'Check the generator at Site A',
        dueDate: DateTime.now().add(const Duration(days: 1)),
        priority: TaskPriority.high,
        status: TaskStatus.todo,
      ),
      Task(
        id: const Uuid().v4(),
        title: 'Client Meeting',
        description: 'Discuss contract renewal with Client B',
        dueDate: DateTime.now().add(const Duration(days: 2)),
        priority: TaskPriority.medium,
        status: TaskStatus.todo,
      ),
    ];

    for (final task in tasks) {
      await _repository.addTask(task);
    }
    loadTasks();
  }

  Future<void> updateStatus(String taskId, TaskStatus status) async {
    final result = await _repository.updateTaskStatus(taskId, status);
    result.fold(
      (failure) => null, // Handle error
      (_) => loadTasks(),
    );
  }
}
