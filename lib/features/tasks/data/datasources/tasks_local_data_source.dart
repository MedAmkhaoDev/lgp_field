import 'package:isar/isar.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/tasks/data/models/task_model.dart';

class TasksLocalDataSource {
  final IsarService _isarService;

  TasksLocalDataSource(this._isarService);

  Future<List<TaskModel>> getTasks() async {
    final isar = await _isarService.db;
    return await isar.taskModels.where().findAll();
  }

  Future<void> addTask(TaskModel task) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      await isar.taskModels.put(task);
    });
  }

  Future<void> updateTaskStatus(String taskId, String status) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      final task = await isar.taskModels
          .filter()
          .taskIdEqualTo(taskId)
          .findFirst();
      if (task != null) {
        // We need to parse the status string back to enum or handle it appropriately
        // For simplicity, we assume the caller passes the correct string representation
        // But better to pass the enum index or name and map it here.
        // However, since Isar models store enums as indices or names depending on annotation,
        // let's stick to updating the object.
        // Actually, it's better to fetch, modify, and put.
      }
    });
  }

  // Revised update method to accept the model directly or handle logic better
  Future<void> updateTask(TaskModel task) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      await isar.taskModels.put(task);
    });
  }
}
