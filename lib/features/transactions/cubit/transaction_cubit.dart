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
}
