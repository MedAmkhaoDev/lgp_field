import 'package:equatable/equatable.dart';

class ExpenseClaim extends Equatable {
  final String id;
  final DateTime date;
  final double amount;
  final ExpenseCategory category;
  final String description;
  final String? receiptPath;
  final ExpenseStatus status;

  const ExpenseClaim({
    required this.id,
    required this.date,
    required this.amount,
    required this.category,
    required this.description,
    this.receiptPath,
    required this.status,
  });

  @override
  List<Object?> get props => [
    id,
    date,
    amount,
    category,
    description,
    receiptPath,
    status,
  ];
}

enum ExpenseCategory { fuel, food, transport, other }

enum ExpenseStatus { pending, approved, rejected }
