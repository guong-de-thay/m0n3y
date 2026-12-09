// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_expenses_dao.dart';

// ignore_for_file: type=lint
mixin _$FixedExpensesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $FixedExpensesTable get fixedExpenses => attachedDatabase.fixedExpenses;
  $SyncBatchesTable get syncBatches => attachedDatabase.syncBatches;
  $TransactionsTable get transactions => attachedDatabase.transactions;
  $FixedExpenseEntriesTable get fixedExpenseEntries =>
      attachedDatabase.fixedExpenseEntries;
  FixedExpensesDaoManager get managers => FixedExpensesDaoManager(this);
}

class FixedExpensesDaoManager {
  final _$FixedExpensesDaoMixin _db;
  FixedExpensesDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$FixedExpensesTableTableManager get fixedExpenses =>
      $$FixedExpensesTableTableManager(_db.attachedDatabase, _db.fixedExpenses);
  $$SyncBatchesTableTableManager get syncBatches =>
      $$SyncBatchesTableTableManager(_db.attachedDatabase, _db.syncBatches);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db.attachedDatabase, _db.transactions);
  $$FixedExpenseEntriesTableTableManager get fixedExpenseEntries =>
      $$FixedExpenseEntriesTableTableManager(
        _db.attachedDatabase,
        _db.fixedExpenseEntries,
      );
}
