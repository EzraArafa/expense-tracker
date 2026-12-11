import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/transaction_model.dart';
import '../models/dummy_transactions.dart';
import 'transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  TransactionCubit() : super(TransactionState(transactions: dummyTransactions));

  void addTransaction(TransactionModel transaction) {
    final updatedTransactions = [transaction, ...state.transactions];
    emit(TransactionState(transactions: updatedTransactions));
  }

  void deleteTransaction(String id) {
    final updatedTransaction = state.transactions
        .where((transaction) => transaction.id != id)
        .toList();
    emit(TransactionState(transactions: updatedTransaction));
  }

  void restoreTransaction(int index, TransactionModel transaction) {
    final updatedTransaction = List<TransactionModel>.from(state.transactions);
    final safeIndex = index.clamp(0, updatedTransaction.length);
    updatedTransaction.insert(safeIndex, transaction);
    emit(TransactionState(transactions: updatedTransaction));
  }
}
