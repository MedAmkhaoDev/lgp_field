import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';

abstract class SecurityRepository {
  Future<Either<Failure, bool>> isDeviceSecure();
  Future<Either<Failure, Map<String, bool>>> getSecurityStatus();
}
