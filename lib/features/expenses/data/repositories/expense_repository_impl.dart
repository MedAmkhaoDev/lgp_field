import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/expenses/data/datasources/expense_local_data_source.dart';
import 'package:lgp_field/features/expenses/data/models/expense_model.dart';
import 'package:lgp_field/features/expenses/domain/entities/expense_claim.dart';
import 'package:lgp_field/features/expenses/domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseLocalDataSource localDataSource;

  ExpenseRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<ExpenseClaim>>> getExpenseClaims() async {
    try {
      final models = await localDataSource.getExpenseClaims();
      final claims = models.map((e) => e.toEntity()).toList();
      return Right(claims);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> submitExpenseClaim(ExpenseClaim claim) async {
    try {
      await localDataSource.submitExpenseClaim(ExpenseModel.fromEntity(claim));
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
