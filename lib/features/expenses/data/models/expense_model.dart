import 'package:isar/isar.dart';
import 'package:lgp_field/features/expenses/domain/entities/expense_claim.dart';

part 'expense_model.g.dart';

@collection
class ExpenseModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String claimId;

  late DateTime date;
  late double amount;

  @Enumerated(EnumType.name)
  late ExpenseCategory category;

  late String description;
  String? receiptPath;

  @Enumerated(EnumType.name)
  late ExpenseStatus status;

  ExpenseClaim toEntity() {
    return ExpenseClaim(
      id: claimId,
      date: date,
      amount: amount,
      category: category,
      description: description,
      receiptPath: receiptPath,
      status: status,
    );
  }

  static ExpenseModel fromEntity(ExpenseClaim claim) {
    return ExpenseModel()
      ..claimId = claim.id
      ..date = claim.date
      ..amount = claim.amount
      ..category = claim.category
      ..description = claim.description
      ..receiptPath = claim.receiptPath
      ..status = claim.status;
  }
}
