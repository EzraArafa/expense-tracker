import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/transactions/models/transaction_model.dart';
import 'package:sqflite/sql.dart';

abstract class TransactionRepository {
  Future<List<TransactionModel>> getAllTransactions();
  Future<void> insertTransaction(TransactionModel transaction);
  Future<void> updateTransaction(TransactionModel transaction);
  Future<void> deleteTransaction(String id);
}

class SqliteTransactionRepository implements TransactionRepository {
  final AppDatabase _appDatabase;

  SqliteTransactionRepository({AppDatabase? appDatabase})
    : _appDatabase = appDatabase ?? AppDatabase.instance;

  @override
  Future<List<TransactionModel>> getAllTransactions() async {
    final db = await _appDatabase.database;
    final rows = await db.query(
      AppDatabase.transactionsTable,
      orderBy: 'date DESC',
    );
    return rows.map(TransactionModel.fromMap).toList();
  }

  @override
  Future<void> insertTransaction(TransactionModel transaction) async {
    final db = await _appDatabase.database;
    await db.insert(
      AppDatabase.transactionsTable,
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await _appDatabase.database;
    await db.update(
      AppDatabase.transactionsTable,
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final db = await _appDatabase.database;
    await db.delete(
      AppDatabase.transactionsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
