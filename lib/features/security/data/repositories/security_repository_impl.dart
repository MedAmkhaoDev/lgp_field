import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/core/services/security_service.dart';
import 'package:lgp_field/features/security/domain/repositories/security_repository.dart';

class SecurityRepositoryImpl implements SecurityRepository {
  final SecurityService _securityService;

  SecurityRepositoryImpl(this._securityService);

  @override
  Future<Either<Failure, bool>> isDeviceSecure() async {
    try {
      final isSafe = await _securityService.isDeviceSafe();
      return Right(isSafe);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, bool>>> getSecurityStatus() async {
    try {
      final isRooted = await _securityService.isRooted();
      final isEmulator = await _securityService.isEmulator();
      final isDevMode = await _securityService.isDevelopmentMode();

      return Right({
        'isRooted': isRooted,
        'isEmulator': isEmulator,
        'isDevMode': isDevMode,
      });
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
