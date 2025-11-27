import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/leave/data/datasources/leave_local_data_source.dart';
import 'package:lgp_field/features/leave/data/repositories/leave_repository_impl.dart';
import 'package:lgp_field/features/leave/domain/entities/leave_request.dart';
import 'package:lgp_field/features/leave/domain/repositories/leave_repository.dart';

final leaveLocalDataSourceProvider = Provider<LeaveLocalDataSource>((ref) {
  return LeaveLocalDataSource(ref.watch(isarServiceProvider));
});

final leaveRepositoryProvider = Provider<LeaveRepository>((ref) {
  return LeaveRepositoryImpl(ref.watch(leaveLocalDataSourceProvider));
});

final leaveNotifierProvider =
    StateNotifierProvider<LeaveNotifier, AsyncValue<List<LeaveRequest>>>((ref) {
      return LeaveNotifier(ref.watch(leaveRepositoryProvider));
    });

class LeaveNotifier extends StateNotifier<AsyncValue<List<LeaveRequest>>> {
  final LeaveRepository _repository;

  LeaveNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadLeaveRequests();
  }

  Future<void> loadLeaveRequests() async {
    state = const AsyncValue.loading();
    final result = await _repository.getLeaveRequests();
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (requests) => state = AsyncValue.data(requests),
    );
  }

  Future<void> submitRequest(LeaveRequest request) async {
    final result = await _repository.submitLeaveRequest(request);
    result.fold(
      (failure) => null, // Handle error
      (_) => loadLeaveRequests(),
    );
  }
}
