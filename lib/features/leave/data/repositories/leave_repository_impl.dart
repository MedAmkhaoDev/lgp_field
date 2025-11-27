import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/leave/data/datasources/leave_local_data_source.dart';
import 'package:lgp_field/features/leave/data/models/leave_model.dart';
import 'package:lgp_field/features/leave/domain/entities/leave_request.dart';
import 'package:lgp_field/features/leave/domain/repositories/leave_repository.dart';

class LeaveRepositoryImpl implements LeaveRepository {
  final LeaveLocalDataSource localDataSource;

  LeaveRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<LeaveRequest>>> getLeaveRequests() async {
    try {
      final models = await localDataSource.getLeaveRequests();
      final requests = models.map((e) => e.toEntity()).toList();
      return Right(requests);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> submitLeaveRequest(LeaveRequest request) async {
    try {
      await localDataSource.submitLeaveRequest(LeaveModel.fromEntity(request));
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
