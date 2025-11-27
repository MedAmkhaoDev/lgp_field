import 'package:isar/isar.dart';
import 'package:lgp_field/features/tasks/domain/entities/task.dart';

part 'task_model.g.dart';

@collection
class TaskModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String taskId;

  late String title;
  late String description;
  late DateTime dueDate;

  @Enumerated(EnumType.name)
  late TaskPriority priority;

  @Enumerated(EnumType.name)
  late TaskStatus status;

  Task toEntity() {
    return Task(
      id: taskId,
      title: title,
      description: description,
      dueDate: dueDate,
      priority: priority,
      status: status,
    );
  }

  static TaskModel fromEntity(Task task) {
    return TaskModel()
      ..taskId = task.id
      ..title = task.title
      ..description = task.description
      ..dueDate = task.dueDate
      ..priority = task.priority
      ..status = task.status;
  }
}
