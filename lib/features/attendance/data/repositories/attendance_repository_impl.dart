import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/attendance/domain/repositories/attendance_repository.dart';

import 'package:lgp_field/features/attendance/data/datasources/attendance_local_data_source.dart';
import 'package:lgp_field/features/attendance/data/models/attendance_record.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceLocalDataSource localDataSource;

  AttendanceRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, void>> checkIn(
    double latitude,
    double longitude,
  ) async {
    try {
      final record = AttendanceRecord()
        ..timestamp = DateTime.now()
        ..type = AttendanceType.checkIn
        ..latitude = latitude
        ..longitude = longitude;
      await localDataSource.saveAttendance(record);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> checkOut(
    double latitude,
    double longitude,
  ) async {
    try {
      final record = AttendanceRecord()
        ..timestamp = DateTime.now()
        ..type = AttendanceType.checkOut
        ..latitude = latitude
        ..longitude = longitude;
      await localDataSource.saveAttendance(record);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isCheckedIn() async {
    try {
      final lastRecord = await localDataSource.getLastAttendance();
      if (lastRecord != null && lastRecord.type == AttendanceType.checkIn) {
        return const Right(true);
      }
      return const Right(false);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
