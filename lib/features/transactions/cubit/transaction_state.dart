import 'package:expense_tracker/features/transactions/models/transaction_model.dart';

class TransactionState {
  final List<TransactionModel> transactions;

  const TransactionState({required this.transactions});

  double get totalIncome {
    double total = 0;
    for (final transaction in transactions) {
      if (transaction.type == TransactionType.income) {
        total += transaction.amount;
      }
    }
    return total;
  }

  double get totalExpense {
    double expense = 0;
    for (final transaction in transactions) {
      if (transaction.type == TransactionType.expense) {
        expense += transaction.amount;
      }
    }
    return expense;
  }

  double get balance => totalIncome - totalExpense;
  bool canDelete(TransactionModel transaction) {
    if (transaction.type == TransactionType.income) {
      return (balance - transaction.amount) >= 0;
    }
    return true;
  }
}
