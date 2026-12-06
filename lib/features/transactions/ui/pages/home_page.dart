import 'package:expense_tracker/core/utils/app_formatter.dart';
import 'package:expense_tracker/features/transactions/ui/pages/add_transaction_page.dart';
import 'package:expense_tracker/features/transactions/ui/widgets/balance_card.dart';
import 'package:expense_tracker/features/transactions/cubit/transaction_cubit.dart';
import 'package:expense_tracker/features/transactions/cubit/transaction_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../models/transaction_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker'), centerTitle: true),
      body: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          return Column(
            children: [
              BalanceCard(
                totalIncome: state.totalIncome,
                totalExpense: state.totalExpense,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = state.transactions[index];
                    final isIncome = transaction.type == TransactionType.income;
                    final prefix = isIncome ? '+' : '-';
                    final amountColor = isIncome ? Colors.green : Colors.red;
                    final subtitleText = transaction.note.isNotEmpty
                        ? transaction.note
                        : transaction.category.name;

                    return ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.receipt_long),
                      ),
                      title: Text(transaction.title),
                      subtitle: Text(
                        '${AppFormatter.formatDate(transaction.date)} $subtitleText',
                      ),
                      trailing: Text(
                        '$prefix Rp ${AppFormatter.formatRupiah(transaction.amount)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: amountColor,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTransaction = await Navigator.push<TransactionModel>(
            context,
            MaterialPageRoute(builder: (context) => const AddTransactionPage()),
          );
          if (newTransaction != null && context.mounted) {
            context.read<TransactionCubit>().addTransaction(newTransaction);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
