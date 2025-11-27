import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/leave/domain/entities/leave_request.dart';

abstract class LeaveRepository {
  Future<Either<Failure, List<LeaveRequest>>> getLeaveRequests();
  Future<Either<Failure, void>> submitLeaveRequest(LeaveRequest request);
}
