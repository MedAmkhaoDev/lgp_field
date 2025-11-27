import 'package:equatable/equatable.dart';

class LeaveRequest extends Equatable {
  final String id;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final LeaveType type;
  final LeaveStatus status;

  const LeaveRequest({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.type,
    required this.status,
  });

  @override
  List<Object?> get props => [id, startDate, endDate, reason, type, status];
}

enum LeaveType { sick, casual, annual }

enum LeaveStatus { pending, approved, rejected }
