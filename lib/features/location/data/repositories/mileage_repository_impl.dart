import 'package:fpdart/fpdart.dart';
import 'package:isar/isar.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/location/data/models/mileage_model.dart';
import 'package:lgp_field/features/location/domain/entities/mileage_record.dart';
import 'package:lgp_field/features/location/domain/repositories/mileage_repository.dart';

class MileageRepositoryImpl implements MileageRepository {
  final IsarService _isarService;

  MileageRepositoryImpl(this._isarService);

  @override
  Stream<Either<Failure, MileageRecord>> watchTodayMileage() async* {
    try {
      final db = await _isarService.db;
      final today = DateTime.now();
      final dateKey = DateTime(today.year, today.month, today.day);

      yield* db.mileageModels
          .filter()
          .dateEqualTo(dateKey)
          .watch(fireImmediately: true)
          .map((models) {
            if (models.isNotEmpty) {
              return Right(models.first.toEntity());
            } else {
              return Right(MileageRecord(date: dateKey, distanceInMeters: 0));
            }
          });
    } catch (e) {
      yield Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MileageRecord>> getTodayMileage() async {
    try {
      final db = await _isarService.db;
      final today = DateTime.now();
      final dateKey = DateTime(today.year, today.month, today.day);

      final model = await db.mileageModels
          .filter()
          .dateEqualTo(dateKey)
          .findFirst();

      if (model != null) {
        return Right(model.toEntity());
      } else {
        return Right(MileageRecord(date: dateKey, distanceInMeters: 0));
      }
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMileage(double distanceInMeters) async {
    try {
      final db = await _isarService.db;
      final today = DateTime.now();
      final dateKey = DateTime(today.year, today.month, today.day);

      await db.writeTxn(() async {
        final existing = await db.mileageModels
            .filter()
            .dateEqualTo(dateKey)
            .findFirst();

        if (existing != null) {
          existing.distanceInMeters += distanceInMeters;
          await db.mileageModels.put(existing);
        } else {
          final newRecord = MileageModel()
            ..date = dateKey
            ..distanceInMeters = distanceInMeters;
          await db.mileageModels.put(newRecord);
        }
      });
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
