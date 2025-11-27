import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/communication/data/datasources/announcement_local_data_source.dart';
import 'package:lgp_field/features/communication/data/repositories/announcement_repository_impl.dart';
import 'package:lgp_field/features/communication/domain/entities/announcement.dart';
import 'package:lgp_field/features/communication/domain/repositories/announcement_repository.dart';

final announcementLocalDataSourceProvider =
    Provider<AnnouncementLocalDataSource>((ref) {
      return AnnouncementLocalDataSource(ref.watch(isarServiceProvider));
    });

final announcementRepositoryProvider = Provider<AnnouncementRepository>((ref) {
  return AnnouncementRepositoryImpl(
    ref.watch(announcementLocalDataSourceProvider),
  );
});

final announcementNotifierProvider =
    StateNotifierProvider<AnnouncementNotifier, AsyncValue<List<Announcement>>>(
      (ref) {
        return AnnouncementNotifier(ref.watch(announcementRepositoryProvider));
      },
    );

class AnnouncementNotifier
    extends StateNotifier<AsyncValue<List<Announcement>>> {
  final AnnouncementRepository _repository;

  AnnouncementNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadAnnouncements();
  }

  Future<void> loadAnnouncements() async {
    state = const AsyncValue.loading();
    final result = await _repository.getAnnouncements();
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (announcements) => state = AsyncValue.data(announcements),
    );
  }

  Future<void> markAsRead(String id) async {
    final result = await _repository.markAsRead(id);
    result.fold(
      (failure) => null, // Handle error
      (_) => loadAnnouncements(),
    );
  }
}
