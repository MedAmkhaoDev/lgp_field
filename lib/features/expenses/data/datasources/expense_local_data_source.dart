import 'package:isar/isar.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/expenses/data/models/expense_model.dart';

class ExpenseLocalDataSource {
  final IsarService _isarService;

  ExpenseLocalDataSource(this._isarService);

  Future<List<ExpenseModel>> getExpenseClaims() async {
    final isar = await _isarService.db;
    return await isar.expenseModels.where().findAll();
  }

  Future<void> submitExpenseClaim(ExpenseModel claim) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      await isar.expenseModels.put(claim);
    });
  }
}
