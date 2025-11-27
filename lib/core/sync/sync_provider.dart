import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/sync/sync_repository.dart';

class SyncNotifier extends StateNotifier<AsyncValue<void>> {
  final SyncRepository _repository;

  SyncNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<void> sync() async {
    state = const AsyncValue.loading();
    final result = await _repository.syncData();
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (_) => state = const AsyncValue.data(null),
    );
  }
}
