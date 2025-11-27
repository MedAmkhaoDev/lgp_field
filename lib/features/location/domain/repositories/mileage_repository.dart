import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/location/domain/entities/mileage_record.dart';

abstract class MileageRepository {
  Future<Either<Failure, MileageRecord>> getTodayMileage();
  Stream<Either<Failure, MileageRecord>> watchTodayMileage();
  Future<Either<Failure, void>> updateMileage(double distanceInMeters);
}
