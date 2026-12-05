import 'package:expense_tracker/core/utils/app_formatter.dart';
import 'package:expense_tracker/features/transactions/ui/pages/add_transaction_page.dart';
import 'package:expense_tracker/features/transactions/ui/widgets/balance_card.dart';
import 'package:flutter/material.dart';

import '../../models/dummy_transactions.dart';
import '../../models/transaction_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double totalIncome = 0;
    double totalExpense = 0;

    for (final transaction in dummyTransactions) {
      if (transaction.type == TransactionType.income) {
        totalIncome += transaction.amount;
      } else {
        totalExpense += transaction.amount;
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker'), centerTitle: true),
      body: Column(
        children: [
          BalanceCard(totalIncome: totalIncome, totalExpense: totalExpense),
          Expanded(
            child: ListView.builder(
              itemCount: dummyTransactions.length,
              itemBuilder: (context, index) {
                final transaction = dummyTransactions[index];
                final isIncome = transaction.type == TransactionType.income;
                final prefix = isIncome ? '+' : '-';
                final amountColor = isIncome ? Colors.green : Colors.red;
                final subtitleText = transaction.note.isNotEmpty
                    ? transaction.note
                    : transaction.category.name;

                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.receipt_long)),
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
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTransaction = await Navigator.push<TransactionModel>(
            context,
            MaterialPageRoute(builder: (context) => const AddTransactionPage()),
          );
          if (newTransaction != null) {
            debugPrint(
              'Transaksi baru: ${newTransaction.title} - ${newTransaction.amount}',
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
