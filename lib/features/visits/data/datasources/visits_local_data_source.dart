import 'package:isar/isar.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/visits/data/models/visit_model.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';

class VisitsLocalDataSource {
  final IsarService _isarService;

  VisitsLocalDataSource(this._isarService);

  Future<void> addVisit(VisitModel visit) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      await isar.visitModels.put(visit);
    });
  }

  Future<List<VisitModel>> getVisits() async {
    final isar = await _isarService.db;
    return await isar.visitModels.where().sortByDateDesc().findAll();
  }

  Future<void> updateVisitStatus(String visitId, VisitStatus status) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      final visit = await isar.visitModels
          .filter()
          .visitIdEqualTo(visitId)
          .findFirst();
      if (visit != null) {
        visit.status = status;
        visit.isSynced = false; // Mark as unsynced on update
        await isar.visitModels.put(visit);
      }
    });
  }

  Future<List<VisitModel>> getUnsyncedVisits() async {
    final isar = await _isarService.db;
    return await isar.visitModels.filter().isSyncedEqualTo(false).findAll();
  }

  Future<void> markAsSynced(List<VisitModel> visits) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      for (final visit in visits) {
        visit.isSynced = true;
        await isar.visitModels.put(visit);
      }
    });
  }
}
