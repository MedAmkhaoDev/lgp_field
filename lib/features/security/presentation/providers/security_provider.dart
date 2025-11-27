import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/services/security_service.dart';
import 'package:lgp_field/features/security/data/repositories/security_repository_impl.dart';
import 'package:lgp_field/features/security/domain/repositories/security_repository.dart';

final securityServiceProvider = Provider<SecurityService>((ref) {
  return SecurityService();
});

final securityRepositoryProvider = Provider<SecurityRepository>((ref) {
  return SecurityRepositoryImpl(ref.watch(securityServiceProvider));
});

final securityNotifierProvider =
    StateNotifierProvider<SecurityNotifier, AsyncValue<Map<String, bool>>>((
      ref,
    ) {
      return SecurityNotifier(ref.watch(securityRepositoryProvider));
    });

class SecurityNotifier extends StateNotifier<AsyncValue<Map<String, bool>>> {
  final SecurityRepository _repository;

  SecurityNotifier(this._repository) : super(const AsyncValue.loading()) {
    checkSecurity();
  }

  Future<void> checkSecurity() async {
    state = const AsyncValue.loading();
    final result = await _repository.getSecurityStatus();
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (status) => state = AsyncValue.data(status),
    );
  }
}
