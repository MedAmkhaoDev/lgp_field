import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:lgp_field/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:lgp_field/features/auth/data/models/login_response.dart';
import 'package:lgp_field/features/auth/data/models/user_model.dart';
import 'package:lgp_field/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockAuthLocalDataSource extends Mock implements AuthLocalDataSource {}

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthRemoteDataSource mockRemoteDataSource;
  late MockAuthLocalDataSource mockLocalDataSource;

  setUp(() {
    mockRemoteDataSource = MockAuthRemoteDataSource();
    mockLocalDataSource = MockAuthLocalDataSource();
    repository = AuthRepositoryImpl(mockRemoteDataSource, mockLocalDataSource);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password';
  const tToken = 'test_token';
  const tUserModel = UserModel(
    id: '1',
    email: tEmail,
    name: 'Test User',
    role: 'user',
  );
  const tLoginResponse = LoginResponse(token: tToken, user: tUserModel);

  group('login', () {
    test(
      'should return User when remote call is successful and data is saved locally',
      () async {
        // arrange
        when(
          () => mockRemoteDataSource.login(any()),
        ).thenAnswer((_) async => tLoginResponse);
        when(
          () => mockLocalDataSource.saveSession(any(), any()),
        ).thenAnswer((_) async => Future.value());

        // act
        final result = await repository.login(tEmail, tPassword);

        // assert
        expect(result, const Right(tUserModel));
        verify(
          () => mockRemoteDataSource.login({
            'email': tEmail,
            'password': tPassword,
          }),
        ).called(1);
        verify(
          () => mockLocalDataSource.saveSession(tUserModel, tToken),
        ).called(1);
      },
    );

    test('should return ServerFailure when remote call fails', () async {
      // arrange
      when(
        () => mockRemoteDataSource.login(any()),
      ).thenThrow(Exception('Server error'));

      // act
      final result = await repository.login(tEmail, tPassword);

      // assert
      expect(result, isA<Left<Failure, dynamic>>());
      verify(() => mockRemoteDataSource.login(any())).called(1);
      verifyZeroInteractions(mockLocalDataSource);
    });
  });
}
