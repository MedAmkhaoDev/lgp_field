import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:lgp_field/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:lgp_field/features/auth/domain/entities/user.dart';
import 'package:lgp_field/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final response = await remoteDataSource.login({
        'email': email,
        'password': password,
      });

      await localDataSource.saveSession(response.user, response.token);
      return Right(response.user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.clearSession();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final session = await localDataSource.getSession();
      if (session != null) {
        return Right(
          User(
            id: session.userId,
            email: session.email,
            name: session.name,
            role: session.role,
          ),
        );
      }
      return const Left(CacheFailure('No user logged in'));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
