import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, void>> checkIn(double latitude, double longitude);
  Future<Either<Failure, void>> checkOut(double latitude, double longitude);
  Future<Either<Failure, bool>> isCheckedIn();
}
