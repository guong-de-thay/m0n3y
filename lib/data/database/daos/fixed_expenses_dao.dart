import 'package:drift/drift.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/year_month.dart';
import '../../models/fixed_expense_models.dart';
import '../../models/transaction_models.dart';
import '../app_database.dart';

part 'fixed_expenses_dao.g.dart';

/// Chi tiêu cố định hàng tháng: khoản mẫu và trạng thái từng tháng gốc.
///
/// "Đã trả" tạo một giao dịch Chi thật qua [TransactionsDao] (nên `year_month`
/// vẫn do DAO đó tự tính, và mọi báo cáo đọc từ `transactions` tự đúng).
/// Ghi giao dịch và dòng trạng thái nằm trong cùng một `db.transaction`.
@DriftAccessor(
  tables: [FixedExpenses, FixedExpenseEntries, Transactions, Categories],
)
class FixedExpensesDao extends DatabaseAccessor<AppDatabase>
    with _$FixedExpensesDaoMixin {
  FixedExpensesDao(super.db);

  // ------------------------------------------------------- Khoản mẫu

  Future<int> insertFixedExpense({
    required String name,
    required int categoryId,
    required int amount,
    required String startYearMonth,
  }) async {
    _validate(name, amount);
    firstDayOfYearMonth(startYearMonth); // ném ArgumentError nếu sai định dạng
    return into(fixedExpenses).insert(
      FixedExpensesCompanion.insert(
        name: name.trim(),
        categoryId: categoryId,
        amount: amount,
        startYearMonth: startYearMonth,
      ),
    );
  }

  Future<bool> updateFixedExpense(
    int id, {
    required String name,
    required int categoryId,
    required int amount,
  }) async {
    _validate(name, amount);
    final updated = await (update(fixedExpenses)..where((x) => x.id.equals(id)))
        .write(
          FixedExpensesCompanion(
            name: Value(name.trim()),
            categoryId: Value(categoryId),
            amount: Value(amount),
          ),
        );
    return updated > 0;
  }

  /// Ngừng áp dụng từ tháng sau [endYearMonth]. Các tháng đã qua giữ nguyên.
  Future<bool> endFixedExpense(int id, String endYearMonth) async {
    firstDayOfYearMonth(endYearMonth);
    final updated = await (update(fixedExpenses)..where((x) => x.id.equals(id)))
        .write(FixedExpensesCompanion(endYearMonth: Value(endYearMonth)));
    return updated > 0;
  }

  /// Xóa khoản và các dòng trạng thái của nó. Giao dịch Chi đã tạo vẫn nằm
  /// trong lịch sử.
  Future<int> deleteFixedExpense(int id) {
    return transaction(() async {
      await (delete(
        fixedExpenseEntries,
      )..where((x) => x.fixedExpenseId.equals(id))).go();
      return (delete(fixedExpenses)..where((x) => x.id.equals(id))).go();
    });
  }

  JoinedSelectStatement<HasResultSet, dynamic> _joined() {
    return select(fixedExpenses).join([
      innerJoin(categories, categories.id.equalsExp(fixedExpenses.categoryId)),
    ])..orderBy([OrderingTerm.asc(fixedExpenses.id)]);
  }

  FixedExpenseWithCategory _map(TypedResult r) => FixedExpenseWithCategory(
    r.readTable(fixedExpenses),
    r.readTable(categories),
  );

  Stream<List<FixedExpenseWithCategory>> watchAll() =>
      _joined().watch().map((rows) => rows.map(_map).toList());

  Future<List<FixedExpenseWithCategory>> getAll() async =>
      (await _joined().get()).map(_map).toList();

  // --------------------------------------------------- Dòng trạng thái

  Stream<List<FixedExpenseEntryRow>> watchEntries() =>
      select(fixedExpenseEntries).watch();

  Future<List<FixedExpenseEntryRow>> getEntries() =>
      select(fixedExpenseEntries).get();

  Future<FixedExpenseEntryRow?> _findEntry(int fixedExpenseId, String ym) {
    return (select(fixedExpenseEntries)..where(
          (e) =>
              e.fixedExpenseId.equals(fixedExpenseId) & e.yearMonth.equals(ym),
        ))
        .getSingleOrNull();
  }

  // ----------------------------------------------------------- Xác nhận

  /// "Đã trả": tạo giao dịch Chi ghi vào [paidDate] và đánh dấu `paid`.
  ///
  /// [paidDate] phải không trước mùng 1 của tháng gốc [originYearMonth] và
  /// không sau [today]. Khoản đã `paid`/`waived` thì từ chối (hoàn tác trước).
  Future<void> markPaid({
    required int fixedExpenseId,
    required String originYearMonth,
    required DateTime paidDate,
    required DateTime today,
  }) async {
    final originStart = firstDayOfYearMonth(originYearMonth);
    final date = dateOnly(paidDate);
    if (date.isAfter(dateOnly(today))) {
      throw const FixedExpenseException(
        'Ngày thanh toán không được sau hôm nay.',
      );
    }
    if (date.isBefore(originStart)) {
      throw FixedExpenseException(
        'Ngày thanh toán không được trước ngày 01/'
        '${formatMonthLabel(originYearMonth)}.',
      );
    }

    await transaction(() async {
      final fe = await _requireActive(fixedExpenseId, originYearMonth);
      final existing = await _findEntry(fixedExpenseId, originYearMonth);
      if (existing != null && existing.status != FixedEntryStatus.unpaid) {
        throw const FixedExpenseException(
          'Khoản này đã được xử lý. Hãy hoàn tác trước nếu muốn đổi.',
        );
      }

      final txId = await attachedDatabase.transactionsDao.insertTransaction(
        NewTransaction(
          transactionDate: date,
          type: TxType.expense,
          categoryId: fe.categoryId,
          amount: fe.amount,
          note: fe.name,
          source: TxSource.fixedExpense,
        ),
      );
      await _saveEntry(
        existing,
        fixedExpenseId: fixedExpenseId,
        yearMonth: originYearMonth,
        status: FixedEntryStatus.paid,
        resolvedYearMonth: yearMonthOf(date),
        transactionId: txId,
      );
    });
  }

  /// "Chưa trả": giữ khoản lại, tiếp tục tính vào số còn phải trả.
  Future<void> markUnpaid({
    required int fixedExpenseId,
    required String originYearMonth,
  }) async {
    firstDayOfYearMonth(originYearMonth);
    await transaction(() async {
      await _requireActive(fixedExpenseId, originYearMonth);
      final existing = await _findEntry(fixedExpenseId, originYearMonth);
      if (existing != null) {
        throw const FixedExpenseException(
          'Khoản này đã được xử lý. Hãy hoàn tác trước nếu muốn đổi.',
        );
      }
      await _saveEntry(
        null,
        fixedExpenseId: fixedExpenseId,
        yearMonth: originYearMonth,
        status: FixedEntryStatus.unpaid,
      );
    });
  }

  /// "Không cần trả nữa": khoản không còn tính vào số còn phải trả.
  Future<void> markWaived({
    required int fixedExpenseId,
    required String originYearMonth,
    required String resolvedYearMonth,
  }) async {
    firstDayOfYearMonth(originYearMonth);
    firstDayOfYearMonth(resolvedYearMonth);
    await transaction(() async {
      await _requireActive(fixedExpenseId, originYearMonth);
      final existing = await _findEntry(fixedExpenseId, originYearMonth);
      if (existing != null && existing.status != FixedEntryStatus.unpaid) {
        throw const FixedExpenseException(
          'Khoản này đã được xử lý. Hãy hoàn tác trước nếu muốn đổi.',
        );
      }
      await _saveEntry(
        existing,
        fixedExpenseId: fixedExpenseId,
        yearMonth: originYearMonth,
        status: FixedEntryStatus.waived,
        resolvedYearMonth: resolvedYearMonth,
      );
    });
  }

  /// Hoàn tác về chưa xử lý. Nếu đã trả thì xóa luôn giao dịch Chi đã tạo.
  Future<void> undo({
    required int fixedExpenseId,
    required String originYearMonth,
  }) async {
    firstDayOfYearMonth(originYearMonth);
    await transaction(() async {
      final existing = await _findEntry(fixedExpenseId, originYearMonth);
      if (existing == null) return;
      final txId = existing.transactionId;
      if (txId != null) {
        await attachedDatabase.transactionsDao.deleteTransaction(txId);
      }
      await (delete(
        fixedExpenseEntries,
      )..where((e) => e.id.equals(existing.id))).go();
    });
  }

  // ------------------------------------------------------------ Nội bộ

  static void _validate(String name, int amount) {
    if (name.trim().isEmpty) {
      throw const FixedExpenseException('Hãy nhập tên khoản chi cố định.');
    }
    if (amount <= 0) {
      throw const FixedExpenseException('Số tiền phải lớn hơn 0.');
    }
  }

  /// Khoản phải tồn tại và đang áp dụng ở [yearMonth].
  Future<FixedExpenseRow> _requireActive(int id, String yearMonth) async {
    final fe = await (select(
      fixedExpenses,
    )..where((x) => x.id.equals(id))).getSingleOrNull();
    if (fe == null) {
      throw const FixedExpenseException('Không tìm thấy khoản chi cố định.');
    }
    final end = fe.endYearMonth;
    final active =
        yearMonth.compareTo(fe.startYearMonth) >= 0 &&
        (end == null || yearMonth.compareTo(end) <= 0);
    if (!active) {
      throw FixedExpenseException(
        'Khoản "${fe.name}" không áp dụng cho tháng '
        '${formatMonthLabel(yearMonth)}.',
      );
    }
    return fe;
  }

  /// Thêm dòng mới, hoặc cập nhật dòng [existing] (chuyển `unpaid` → khác).
  Future<void> _saveEntry(
    FixedExpenseEntryRow? existing, {
    required int fixedExpenseId,
    required String yearMonth,
    required FixedEntryStatus status,
    String? resolvedYearMonth,
    int? transactionId,
  }) async {
    if (existing == null) {
      await into(fixedExpenseEntries).insert(
        FixedExpenseEntriesCompanion.insert(
          fixedExpenseId: fixedExpenseId,
          yearMonth: yearMonth,
          status: status,
          resolvedYearMonth: Value(resolvedYearMonth),
          transactionId: Value(transactionId),
        ),
      );
    } else {
      await (update(
        fixedExpenseEntries,
      )..where((e) => e.id.equals(existing.id))).write(
        FixedExpenseEntriesCompanion(
          status: Value(status),
          resolvedYearMonth: Value(resolvedYearMonth),
          transactionId: Value(transactionId),
        ),
      );
    }
  }
}
