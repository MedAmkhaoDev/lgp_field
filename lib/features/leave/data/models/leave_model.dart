import 'package:isar/isar.dart';
import 'package:lgp_field/features/leave/domain/entities/leave_request.dart';

part 'leave_model.g.dart';

@collection
class LeaveModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String requestId;

  late DateTime startDate;
  late DateTime endDate;
  late String reason;

  @Enumerated(EnumType.name)
  late LeaveType type;

  @Enumerated(EnumType.name)
  late LeaveStatus status;

  LeaveRequest toEntity() {
    return LeaveRequest(
      id: requestId,
      startDate: startDate,
      endDate: endDate,
      reason: reason,
      type: type,
      status: status,
    );
  }

  static LeaveModel fromEntity(LeaveRequest request) {
    return LeaveModel()
      ..requestId = request.id
      ..startDate = request.startDate
      ..endDate = request.endDate
      ..reason = request.reason
      ..type = request.type
      ..status = request.status;
  }
}
