import '../database/app_database.dart';
import '../database/daos/fixed_expenses_dao.dart';
import '../models/fixed_expense_models.dart';

/// Cổng duy nhất để tầng Providers/UI đọc-ghi chi tiêu cố định.
/// UI KHÔNG được gọi DAO hay viết SQL trực tiếp.
class FixedExpenseRepository {
  FixedExpenseRepository(AppDatabase db) : _dao = db.fixedExpensesDao;

  final FixedExpensesDao _dao;

  // Khoản mẫu
  Stream<List<FixedExpenseWithCategory>> watchAll() => _dao.watchAll();
  Future<int> add({
    required String name,
    required int categoryId,
    required int amount,
    required String startYearMonth,
  }) => _dao.insertFixedExpense(
    name: name,
    categoryId: categoryId,
    amount: amount,
    startYearMonth: startYearMonth,
  );
  Future<bool> update(
    int id, {
    required String name,
    required int categoryId,
    required int amount,
  }) => _dao.updateFixedExpense(
    id,
    name: name,
    categoryId: categoryId,
    amount: amount,
  );
  Future<bool> stop(int id, String endYearMonth) =>
      _dao.endFixedExpense(id, endYearMonth);
  Future<int> delete(int id) => _dao.deleteFixedExpense(id);

  // Trạng thái từng tháng gốc
  Stream<List<FixedExpenseEntryRow>> watchEntries() => _dao.watchEntries();

  Future<void> markPaid({
    required int fixedExpenseId,
    required String originYearMonth,
    required DateTime paidDate,
    required DateTime today,
  }) => _dao.markPaid(
    fixedExpenseId: fixedExpenseId,
    originYearMonth: originYearMonth,
    paidDate: paidDate,
    today: today,
  );
  Future<void> markUnpaid({
    required int fixedExpenseId,
    required String originYearMonth,
  }) => _dao.markUnpaid(
    fixedExpenseId: fixedExpenseId,
    originYearMonth: originYearMonth,
  );
  Future<void> markWaived({
    required int fixedExpenseId,
    required String originYearMonth,
    required String resolvedYearMonth,
  }) => _dao.markWaived(
    fixedExpenseId: fixedExpenseId,
    originYearMonth: originYearMonth,
    resolvedYearMonth: resolvedYearMonth,
  );
  Future<void> undo({
    required int fixedExpenseId,
    required String originYearMonth,
  }) => _dao.undo(
    fixedExpenseId: fixedExpenseId,
    originYearMonth: originYearMonth,
  );
}
