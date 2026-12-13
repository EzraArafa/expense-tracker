import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/transaction_model.dart';
import '../models/dummy_transactions.dart';
import 'transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  TransactionCubit()
    : super(
        TransactionState(
          transactions: dummyTransactions,
          selectedMonth: DateTime(DateTime.now().year, DateTime.now().month),
        ),
      );

  void addTransaction(TransactionModel transaction) {
    if (!state.isCurrentMonth) return;

    final updatedTransactions = [transaction, ...state.transactions];
    emit(state.copyWith(transactions: updatedTransactions));
  }

  void deleteTransaction(String id) {
    if (!state.isCurrentMonth) return;

    final updatedTransaction = state.transactions
        .where((transaction) => transaction.id != id)
        .toList();
    emit(state.copyWith(transactions: updatedTransaction));
  }

  void restoreTransaction(int index, TransactionModel transaction) {
    final updatedTransaction = List<TransactionModel>.from(state.transactions);
    final safeIndex = index.clamp(0, updatedTransaction.length);
    updatedTransaction.insert(safeIndex, transaction);
    emit(state.copyWith(transactions: updatedTransaction));
  }

  void changeMonth(int monthOffset) {
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);
    final nextMonth = DateTime(
      state.selectedMonth.year,
      state.selectedMonth.month + monthOffset,
    );

    if (nextMonth.isAfter(currentMonth)) return;

    emit(state.copyWith(selectedMonth: nextMonth));
  }
}
