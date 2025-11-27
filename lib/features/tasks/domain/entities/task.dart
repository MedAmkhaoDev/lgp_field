import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final TaskPriority priority;
  final TaskStatus status;

  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    required this.status,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    dueDate,
    priority,
    status,
  ];
}

enum TaskPriority { low, medium, high }

enum TaskStatus { todo, inProgress, done }
