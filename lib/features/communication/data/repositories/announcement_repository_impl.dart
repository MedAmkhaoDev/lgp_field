import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/communication/data/datasources/announcement_local_data_source.dart';
import 'package:lgp_field/features/communication/domain/entities/announcement.dart';
import 'package:lgp_field/features/communication/domain/repositories/announcement_repository.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementLocalDataSource _localDataSource;

  AnnouncementRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<Announcement>>> getAnnouncements() async {
    try {
      final models = await _localDataSource.getAnnouncements();
      final entities = models.map((m) => m.toEntity()).toList();
      // Sort by date descending
      entities.sort((a, b) => b.date.compareTo(a.date));
      return Right(entities);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(String id) async {
    try {
      await _localDataSource.markAsRead(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
