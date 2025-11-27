import 'package:isar/isar.dart';
import 'package:lgp_field/features/location/domain/entities/mileage_record.dart';

part 'mileage_model.g.dart';

@collection
class MileageModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late DateTime date;

  late double distanceInMeters;

  MileageRecord toEntity() {
    return MileageRecord(date: date, distanceInMeters: distanceInMeters);
  }

  static MileageModel fromEntity(MileageRecord record) {
    return MileageModel()
      ..date =
          DateTime(
            record.date.year,
            record.date.month,
            record.date.day,
          ) // Normalize to start of day
      ..distanceInMeters = record.distanceInMeters;
  }
}
