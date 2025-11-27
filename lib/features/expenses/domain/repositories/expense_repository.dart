import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/expenses/domain/entities/expense_claim.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, List<ExpenseClaim>>> getExpenseClaims();
  Future<Either<Failure, void>> submitExpenseClaim(ExpenseClaim claim);
}
