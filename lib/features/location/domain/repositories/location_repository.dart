import 'package:fpdart/fpdart.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lgp_field/core/error/failures.dart';

abstract class LocationRepository {
  Future<Either<Failure, Position>> getCurrentLocation();
  Stream<Position> getPositionStream();
}
