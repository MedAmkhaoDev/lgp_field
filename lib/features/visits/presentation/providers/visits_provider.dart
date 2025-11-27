import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/features/visits/data/repositories/visits_repository_impl.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';
import 'package:lgp_field/features/visits/domain/repositories/visits_repository.dart';

import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/visits/data/datasources/visits_local_data_source.dart';

final visitsLocalDataSourceProvider = Provider<VisitsLocalDataSource>((ref) {
  final isarService = ref.watch(isarServiceProvider);
  return VisitsLocalDataSource(isarService);
});

final visitsRepositoryProvider = Provider<VisitsRepository>((ref) {
  final localDataSource = ref.watch(visitsLocalDataSourceProvider);
  return VisitsRepositoryImpl(localDataSource);
});

final visitsNotifierProvider =
    StateNotifierProvider<VisitsNotifier, AsyncValue<List<Visit>>>((ref) {
      return VisitsNotifier(ref);
    });

class VisitsNotifier extends StateNotifier<AsyncValue<List<Visit>>> {
  final Ref _ref;

  VisitsNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadVisits();
  }

  Future<void> loadVisits() async {
    try {
      final repo = _ref.read(visitsRepositoryProvider);
      final result = await repo.getVisits();
      result.fold(
        (failure) =>
            state = AsyncValue.error(failure.message, StackTrace.current),
        (visits) => state = AsyncValue.data(visits),
      );
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.current);
    }
  }

  Future<void> updateStatus(String visitId, VisitStatus status) async {
    final currentState = state.value;
    if (currentState == null) return;

    try {
      final repo = _ref.read(visitsRepositoryProvider);
      await repo.updateStatus(visitId, status);

      // Optimistic update
      final updatedVisits = currentState.map((v) {
        if (v.id == visitId) {
          return Visit(
            id: v.id,
            clientName: v.clientName,
            address: v.address,
            date: v.date,
            status: status,
          );
        }
        return v;
      }).toList();

      state = AsyncValue.data(updatedVisits);
    } catch (e) {
      // Revert or show error
      state = AsyncValue.error(e.toString(), StackTrace.current);
      // Reload to get fresh state
      loadVisits();
    }
  }

  Future<void> addVisit(Visit visit) async {
    try {
      final repo = _ref.read(visitsRepositoryProvider);
      await repo.addVisit(visit);
      // Reload to get fresh state
      loadVisits();
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.current);
    }
  }
}
