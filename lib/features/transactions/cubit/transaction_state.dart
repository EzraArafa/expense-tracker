import 'package:expense_tracker/features/transactions/models/transaction_model.dart';

class TransactionState {
  final List<TransactionModel> transactions;
  final DateTime selectedMonth;

  const TransactionState({
    required this.transactions,
    required this.selectedMonth,
  });

  List<TransactionModel> get monthlyTransactions {
    return transactions.where((transaction) {
      return transaction.date.year == selectedMonth.year &&
          transaction.date.month == selectedMonth.month;
    }).toList();
  }

  double get totalIncome {
    double total = 0;
    for (final transaction in monthlyTransactions) {
      if (transaction.type == TransactionType.income) {
        total += transaction.amount;
      }
    }
    return total;
  }

  double get totalExpense {
    double total = 0;
    for (final transaction in monthlyTransactions) {
      if (transaction.type == TransactionType.expense) {
        total += transaction.amount;
      }
    }
    return total;
  }

  double get balance => totalIncome - totalExpense;
  bool canDelete(TransactionModel transaction) {
    if (transaction.type == TransactionType.income) {
      return (balance - transaction.amount) >= 0;
    }
    return true;
  }

  TransactionState copyWith({
    List<TransactionModel>? transactions,
    DateTime? selectedMonth,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      selectedMonth: selectedMonth ?? this.selectedMonth,
    );
  }
}
