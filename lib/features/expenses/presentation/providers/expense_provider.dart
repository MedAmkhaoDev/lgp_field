import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/expenses/data/datasources/expense_local_data_source.dart';
import 'package:lgp_field/features/expenses/data/repositories/expense_repository_impl.dart';
import 'package:lgp_field/features/expenses/domain/entities/expense_claim.dart';
import 'package:lgp_field/features/expenses/domain/repositories/expense_repository.dart';

final expenseLocalDataSourceProvider = Provider<ExpenseLocalDataSource>((ref) {
  return ExpenseLocalDataSource(ref.watch(isarServiceProvider));
});

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepositoryImpl(ref.watch(expenseLocalDataSourceProvider));
});

final expenseNotifierProvider =
    StateNotifierProvider<ExpenseNotifier, AsyncValue<List<ExpenseClaim>>>((
      ref,
    ) {
      return ExpenseNotifier(ref.watch(expenseRepositoryProvider));
    });

class ExpenseNotifier extends StateNotifier<AsyncValue<List<ExpenseClaim>>> {
  final ExpenseRepository _repository;

  ExpenseNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadExpenseClaims();
  }

  Future<void> loadExpenseClaims() async {
    state = const AsyncValue.loading();
    final result = await _repository.getExpenseClaims();
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (claims) => state = AsyncValue.data(claims),
    );
  }

  Future<void> submitClaim(ExpenseClaim claim) async {
    final result = await _repository.submitExpenseClaim(claim);
    result.fold(
      (failure) => null, // Handle error
      (_) => loadExpenseClaims(),
    );
  }
}
