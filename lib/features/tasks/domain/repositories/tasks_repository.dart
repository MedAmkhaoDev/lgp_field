import 'package:fpdart/fpdart.dart' hide Task;
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/tasks/domain/entities/task.dart';

abstract class TasksRepository {
  Future<Either<Failure, List<Task>>> getTasks();
  Future<Either<Failure, void>> updateTaskStatus(
    String taskId,
    TaskStatus status,
  );
  Future<Either<Failure, void>> addTask(Task task);
}
