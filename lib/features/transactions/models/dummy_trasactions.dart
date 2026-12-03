import 'transaction_model.dart';

final List<TransactionModel> dummyTransactions = [
  TransactionModel(
    id: 't1', 
    title: 'Uang Saku Bulanan', 
    amount: 1500000, 
    type: TransactionType.income, 
    category: TransactionCategory.salary, 
    date: DateTime(2026, 12, 1),
  ),
  
  TransactionModel(
    id: 't2', 
    title: 'Makan Siang Warteg', 
    amount: 18000, 
    type: TransactionType.expense, 
    category: TransactionCategory.food, 
    date: DateTime(2026, 12, 2),
    note: 'Nasi ayam + es teh',
  ),
  
  TransactionModel(
    id: 't3', 
    title: 'Gojek', 
    amount: 10000, 
    type: TransactionType.expense, 
    category: TransactionCategory.transport, 
    date: DateTime(2026, 12, 2),
    note: 'Gojek ke Kampus',
  ),
  
  TransactionModel(
    id: 't4', 
    title: 'Bayar Kos', 
    amount: 600000, 
    type: TransactionType.expense, 
    category: TransactionCategory.bills, 
    date: DateTime(2026, 12, 6),
    note: 'Bayar uang kos bulanan',
  ),

];