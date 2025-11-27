import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:lgp_field/features/attendance/domain/repositories/attendance_repository.dart';

import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/attendance/data/datasources/attendance_local_data_source.dart';

final attendanceLocalDataSourceProvider = Provider<AttendanceLocalDataSource>((
  ref,
) {
  final isarService = ref.watch(isarServiceProvider);
  return AttendanceLocalDataSource(isarService);
});

final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  final localDataSource = ref.watch(attendanceLocalDataSourceProvider);
  return AttendanceRepositoryImpl(localDataSource);
});

final attendanceNotifierProvider =
    StateNotifierProvider<AttendanceNotifier, AsyncValue<bool>>((ref) {
      return AttendanceNotifier(ref);
    });

class AttendanceNotifier extends StateNotifier<AsyncValue<bool>> {
  final Ref _ref;

  AttendanceNotifier(this._ref) : super(const AsyncValue.loading()) {
    checkStatus();
  }

  Future<void> checkStatus() async {
    try {
      final repo = _ref.read(attendanceRepositoryProvider);
      final result = await repo.isCheckedIn();
      result.fold(
        (failure) =>
            state = AsyncValue.error(failure.message, StackTrace.current),
        (isCheckedIn) => state = AsyncValue.data(isCheckedIn),
      );
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.current);
    }
  }

  Future<void> toggleAttendance() async {
    final currentState = state.value;
    if (currentState == null) return;

    state = const AsyncValue.loading();
    try {
      final repo = _ref.read(attendanceRepositoryProvider);
      // Mock location for now
      const lat = 0.0;
      const long = 0.0;

      if (currentState) {
        await repo.checkOut(lat, long);
      } else {
        await repo.checkIn(lat, long);
      }
      await checkStatus();
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.current);
    }
  }
}
