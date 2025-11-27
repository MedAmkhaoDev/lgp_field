import 'package:isar/isar.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/leave/data/models/leave_model.dart';

class LeaveLocalDataSource {
  final IsarService _isarService;

  LeaveLocalDataSource(this._isarService);

  Future<List<LeaveModel>> getLeaveRequests() async {
    final isar = await _isarService.db;
    return await isar.leaveModels.where().findAll();
  }

  Future<void> submitLeaveRequest(LeaveModel request) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      await isar.leaveModels.put(request);
    });
  }
}
