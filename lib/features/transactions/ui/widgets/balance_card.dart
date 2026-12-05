import 'package:expense_tracker/core/utils/app_formatter.dart';
import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final double totalIncome;
  final double totalExpense;

  const BalanceCard({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
  });

  @override
  Widget build(BuildContext context) {
    final totalBalance = totalIncome - totalExpense;

    return Card(
      margin: const EdgeInsets.all(16),
      color: Colors.teal,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Total Saldo',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              AppFormatter.formatRupiah(totalBalance),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Kiri: Pemasukan dibungkus Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pemasukan',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      '+ Rp ${AppFormatter.formatRupiah(totalIncome)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Pengeluaran',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      '- Rp ${AppFormatter.formatRupiah(totalExpense)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
