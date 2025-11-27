import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:lgp_field/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:lgp_field/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:lgp_field/features/auth/domain/entities/user.dart';
import 'package:lgp_field/features/auth/domain/repositories/auth_repository.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.watch(dioProvider));
});

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  // We need to wait for Isar to be ready.
  // Ideally, Isar should be initialized before the app starts or using FutureProvider.
  // But for simplicity in this MVP, we assume Isar is ready or we handle async in Repository.
  // However, AuthLocalDataSource takes Isar instance synchronously.
  // We should change AuthLocalDataSource to take IsarService or Future<Isar>.
  // Or we use `ref.read` inside a FutureProvider.
  throw UnimplementedError('Isar provider is async, need to handle this');
});

// Let's fix the dependency injection for Isar.
// We'll make authRepositoryProvider a FutureProvider or handle Isar async.

final authRepositoryProvider = FutureProvider<AuthRepository>((ref) async {
  final dio = ref.watch(dioProvider);
  final isar = await ref.watch(isarProvider.future);

  final remoteDataSource = AuthRemoteDataSource(dio);
  final localDataSource = AuthLocalDataSource(isar);

  return AuthRepositoryImpl(remoteDataSource, localDataSource);
});

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
      return AuthNotifier(ref);
    });

class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final Ref _ref;

  AuthNotifier(this._ref) : super(const AsyncValue.loading()) {
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    try {
      final repo = await _ref.read(authRepositoryProvider.future);
      final result = await repo.getCurrentUser();
      result.fold(
        (failure) => state = const AsyncValue.data(null),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e) {
      state = const AsyncValue.data(null);
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final repo = await _ref.read(authRepositoryProvider.future);
      final result = await repo.login(email, password);
      result.fold(
        (failure) =>
            state = AsyncValue.error(failure.message, StackTrace.current),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.current);
    }
  }

  Future<void> logout() async {
    try {
      final repo = await _ref.read(authRepositoryProvider.future);
      await repo.logout();
      state = const AsyncValue.data(null);
    } catch (e) {
      // Ignore logout errors
      state = const AsyncValue.data(null);
    }
  }
}
