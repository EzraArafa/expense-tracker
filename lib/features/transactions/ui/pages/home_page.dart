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
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () {
                        context.read<TransactionCubit>().changeMonth(-1);
                      },
                    ),
                    Text(
                      AppFormatter.formatMonthYear(state.selectedMonth),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: state.canGoNextMonth
                          ? () {
                              context.read<TransactionCubit>().changeMonth(1);
                            }
                          : null,
                    ),
                  ],
                ),
              ),
              BalanceCard(
                totalIncome: state.totalIncome,
                totalExpense: state.totalExpense,
              ),
              Expanded(
                child: state.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : state.monthlyTransactions.isEmpty
                    ? Center(
                        child: Text(
                          state.isCurrentMonth
                              ? 'Belum ada transaksi di bulan ini. Tekan + untuk menambah.'
                              : 'Tidak ada transaksi dibulan ini.',
                        ),
                      )
                    : ListView.builder(
                        itemCount: state.monthlyTransactions.length,
                        itemBuilder: (context, index) {
                          final transaction = state.monthlyTransactions[index];
                          final isIncome =
                              transaction.type == TransactionType.income;
                          final prefix = isIncome ? '+' : '-';
                          final amountColor = isIncome
                              ? Colors.green
                              : Colors.red;
                          final subtitleText = transaction.note.isNotEmpty
                              ? transaction.note
                              : transaction.category.name;

                          return Dismissible(
                            key: ValueKey(transaction.id),
                            direction: state.isCurrentMonth
                                ? DismissDirection.endToStart
                                : DismissDirection.none,
                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                            ),
                            confirmDismiss: (direction) async {
                              if (!state.canDelete(transaction)) {
                                ScaffoldMessenger.of(context)
                                  ..clearSnackBars()
                                  ..showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Pemasukan tidak bisa dihapus karena dana sudah terpakai.',
                                      ),
                                    ),
                                  );
                                return false;
                              }
                              return true;
                            },
                            onDismissed: (direction) {
                              final cubit = context.read<TransactionCubit>();
                              cubit.deleteTransaction(transaction.id);

                              ScaffoldMessenger.of(context)
                                ..clearSnackBars()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Transaksi "${transaction.title}" dihapus',
                                    ),
                                    action: SnackBarAction(
                                      label: 'Batal',
                                      onPressed: () {
                                        cubit.restoreTransaction(
                                          index,
                                          transaction,
                                        );
                                      },
                                    ),
                                  ),
                                );
                            },
                            child: ListTile(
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
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton:
          BlocSelector<TransactionCubit, TransactionState, bool>(
            selector: (state) => state.isCurrentMonth,
            builder: (context, isCurrentMonth) {
              if (!isCurrentMonth) return const SizedBox.shrink();

              return FloatingActionButton(
                onPressed: () async {
                  final newTransaction = await Navigator.push<TransactionModel>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddTransactionPage(),
                    ),
                  );
                  if (newTransaction != null && context.mounted) {
                    context.read<TransactionCubit>().addTransaction(
                      newTransaction,
                    );
                  }
                },
                child: const Icon(Icons.add),
              );
            },
          ),
    );
  }
}
