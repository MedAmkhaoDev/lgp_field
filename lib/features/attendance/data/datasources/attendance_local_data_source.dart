import 'package:isar/isar.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/attendance/data/models/attendance_record.dart';

class AttendanceLocalDataSource {
  final IsarService _isarService;

  AttendanceLocalDataSource(this._isarService);

  Future<void> saveAttendance(AttendanceRecord record) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      await isar.attendanceRecords.put(record);
    });
  }

  Future<AttendanceRecord?> getLastAttendance() async {
    final isar = await _isarService.db;
    return await isar.attendanceRecords
        .where()
        .sortByTimestampDesc()
        .findFirst();
  }

  Future<List<AttendanceRecord>> getUnsyncedRecords() async {
    final isar = await _isarService.db;
    return await isar.attendanceRecords
        .filter()
        .isSyncedEqualTo(false)
        .findAll();
  }

  Future<void> markAsSynced(List<AttendanceRecord> records) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      for (final record in records) {
        record.isSynced = true;
        await isar.attendanceRecords.put(record);
      }
    });
  }
}
