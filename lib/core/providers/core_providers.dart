import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/network/dio_client.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:dio/dio.dart';
import 'package:lgp_field/core/sync/sync_provider.dart';
import 'package:lgp_field/core/sync/sync_repository.dart';
import 'package:lgp_field/features/attendance/data/datasources/attendance_local_data_source.dart';
import 'package:lgp_field/features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'package:lgp_field/features/visits/data/datasources/visits_local_data_source.dart';
import 'package:lgp_field/features/visits/data/datasources/visits_remote_data_source.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.fieldforce.com/v1'));
  return DioClient(dio: dio);
});

final dioProvider = Provider<Dio>((ref) {
  return ref.watch(dioClientProvider).dio;
});

final isarServiceProvider = Provider<IsarService>((ref) {
  return IsarService();
});

final isarProvider = FutureProvider((ref) async {
  final isarService = ref.watch(isarServiceProvider);
  return isarService.db;
});

final attendanceLocalDataSourceProvider = Provider<AttendanceLocalDataSource>((
  ref,
) {
  return AttendanceLocalDataSource(ref.watch(isarServiceProvider));
});

final visitsLocalDataSourceProvider = Provider<VisitsLocalDataSource>((ref) {
  return VisitsLocalDataSource(ref.watch(isarServiceProvider));
});

// Remote Data Sources
final attendanceRemoteDataSourceProvider = Provider<AttendanceRemoteDataSource>(
  (ref) {
    return AttendanceRemoteDataSource(ref.watch(dioProvider));
  },
);

final visitsRemoteDataSourceProvider = Provider<VisitsRemoteDataSource>((ref) {
  return VisitsRemoteDataSource(ref.watch(dioProvider));
});

// Sync Repository
final syncRepositoryProvider = Provider<SyncRepository>((ref) {
  final attendanceLocal = ref.watch(attendanceLocalDataSourceProvider);
  final attendanceRemote = ref.watch(attendanceRemoteDataSourceProvider);
  final visitsLocal = ref.watch(visitsLocalDataSourceProvider);
  final visitsRemote = ref.watch(visitsRemoteDataSourceProvider);

  return SyncRepository(
    attendanceLocalDataSource: attendanceLocal,
    attendanceRemoteDataSource: attendanceRemote,
    visitsLocalDataSource: visitsLocal,
    visitsRemoteDataSource: visitsRemote,
  );
});

// Sync Notifier
final syncNotifierProvider =
    StateNotifierProvider<SyncNotifier, AsyncValue<void>>((ref) {
      return SyncNotifier(ref.watch(syncRepositoryProvider));
    });
