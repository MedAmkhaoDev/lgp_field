import 'package:fpdart/fpdart.dart' hide Task;
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/tasks/data/datasources/tasks_local_data_source.dart';
import 'package:lgp_field/features/tasks/data/models/task_model.dart';
import 'package:lgp_field/features/tasks/domain/entities/task.dart';
import 'package:lgp_field/features/tasks/domain/repositories/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksLocalDataSource localDataSource;

  TasksRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<Task>>> getTasks() async {
    try {
      final taskModels = await localDataSource.getTasks();
      final tasks = taskModels.map((e) => e.toEntity()).toList();
      return Right(tasks);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addTask(Task task) async {
    try {
      await localDataSource.addTask(TaskModel.fromEntity(task));
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateTaskStatus(
    String taskId,
    TaskStatus status,
  ) async {
    try {
      final tasks = await localDataSource.getTasks();
      final taskModel = tasks.firstWhere((t) => t.taskId == taskId);
      taskModel.status = status;
      await localDataSource.updateTask(taskModel);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
