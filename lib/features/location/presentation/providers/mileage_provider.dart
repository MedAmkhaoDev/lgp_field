import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/location/data/repositories/mileage_repository_impl.dart';
import 'package:lgp_field/features/location/domain/entities/mileage_record.dart';
import 'package:lgp_field/features/location/domain/repositories/mileage_repository.dart';

final mileageRepositoryProvider = Provider<MileageRepository>((ref) {
  final isarService = IsarService();
  return MileageRepositoryImpl(isarService);
});

final mileageProvider = StreamProvider<MileageRecord>((ref) async* {
  final repository = ref.watch(mileageRepositoryProvider);
  yield* repository.watchTodayMileage().map(
    (result) => result.fold((failure) => throw failure, (record) => record),
  );
});
