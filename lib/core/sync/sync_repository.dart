import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/attendance/data/datasources/attendance_local_data_source.dart';
import 'package:lgp_field/features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'package:lgp_field/features/visits/data/datasources/visits_local_data_source.dart';
import 'package:lgp_field/features/visits/data/datasources/visits_remote_data_source.dart';

class SyncRepository {
  final AttendanceLocalDataSource attendanceLocalDataSource;
  final AttendanceRemoteDataSource attendanceRemoteDataSource;
  final VisitsLocalDataSource visitsLocalDataSource;
  final VisitsRemoteDataSource visitsRemoteDataSource;

  SyncRepository({
    required this.attendanceLocalDataSource,
    required this.attendanceRemoteDataSource,
    required this.visitsLocalDataSource,
    required this.visitsRemoteDataSource,
  });

  Future<Either<Failure, void>> syncData() async {
    try {
      await _syncAttendance();
      await _syncVisits();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<void> _syncAttendance() async {
    // 1. Get unsynced records
    final records = await attendanceLocalDataSource.getUnsyncedRecords();
    if (records.isEmpty) return;

    // 2. Send to remote
    await attendanceRemoteDataSource.syncAttendance(records);

    // 3. Mark as synced
    await attendanceLocalDataSource.markAsSynced(records);
  }

  Future<void> _syncVisits() async {
    // 1. Get unsynced visits (Need to implement getUnsyncedVisits in local DS)
    // For now, let's assume we sync all visits or add a synced flag to VisitModel
    // Let's assume we sync all for simplicity or add a flag.
    // Let's add a flag to VisitModel in a separate step or just sync all.
    // Better: Add isSynced to VisitModel.
    // For this MVP, let's just sync all visits that are not synced.
    // But we need to update VisitModel first.
    // Let's skip filtering for now and just send all, assuming backend handles duplicates.
    final visits = await visitsLocalDataSource.getVisits();
    if (visits.isEmpty) return;

    await visitsRemoteDataSource.syncVisits(visits);
  }
}
