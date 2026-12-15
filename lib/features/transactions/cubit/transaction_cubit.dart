import 'package:expense_tracker/features/transactions/data/transaction_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/transaction_model.dart';
import 'transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  final TransactionRepository _repository;
  TransactionCubit(this._repository)
    : super(
        TransactionState(
          transactions: const [],
          selectedMonth: DateTime(DateTime.now().year, DateTime.now().month),
          isLoading: true,
        ),
      );

  Future<void> loadTransaction() async {
    emit(state.copyWith(isLoading: true));
    try {
      final transactions = await _repository.getAllTransactions();
      emit(state.copyWith(transactions: transactions, isLoading: false));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    if (!state.isCurrentMonth) return;

    await _repository.insertTransaction(transaction);
    final updatedTransactions = [transaction, ...state.transactions];
    emit(state.copyWith(transactions: updatedTransactions));
  }

  Future<void> deleteTransaction(String id) async {
    if (!state.isCurrentMonth) return;

    await _repository.deleteTransaction(id);
    final updatedTransaction = state.transactions
        .where((transaction) => transaction.id != id)
        .toList();
    emit(state.copyWith(transactions: updatedTransaction));
  }

  Future<void> restoreTransaction(
    int index,
    TransactionModel transaction,
  ) async {
    if (!state.isCurrentMonth) return;

    await _repository.insertTransaction(transaction);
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
