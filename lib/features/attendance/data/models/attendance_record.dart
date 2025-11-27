import 'package:isar/isar.dart';

part 'attendance_record.g.dart';

@collection
class AttendanceRecord {
  Id id = Isar.autoIncrement;

  late DateTime timestamp;

  @Enumerated(EnumType.name)
  late AttendanceType type;

  double? latitude;
  double? longitude;

  bool isSynced = false;

  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'type': type.name,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

enum AttendanceType { checkIn, checkOut }
