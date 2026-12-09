import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/year_month.dart';
import '../../../data/database/app_database.dart';
import '../../../data/models/fixed_expense_models.dart';
import '../../../data/providers/data_providers.dart';
import '../../../data/repositories/fixed_expense_repository.dart';
import '../../dashboard/providers/dashboard_provider.dart';
import '../domain/fixed_expense_month_view.dart';

/// Số ngày cuối tháng bắt đầu nhắc "đã thanh toán chưa" (gồm cả ngày cuối).
const int fixedExpenseReminderDays = 3;

/// Khoản mẫu kèm danh mục — Stream, UI tự cập nhật (I5).
final fixedExpensesProvider = StreamProvider<List<FixedExpenseWithCategory>>(
  (ref) => ref.watch(fixedExpenseRepositoryProvider).watchAll(),
);

/// Mọi dòng trạng thái — Stream. Xóa giao dịch ở màn Transactions làm dòng
/// `paid` tương ứng tự biến mất và stream này tự phát lại.
final fixedEntriesProvider = StreamProvider<List<FixedExpenseEntryRow>>(
  (ref) => ref.watch(fixedExpenseRepositoryProvider).watchEntries(),
);

/// Danh sách khoản của một tháng (`YYYY-MM`), tính từ hai Stream ở trên.
final fixedExpensesMonthViewProvider =
    Provider.family<AsyncValue<FixedExpensesMonthView>, String>((ref, ym) {
      final today = ref.watch(dashboardTodayProvider);
      final expenses = ref.watch(fixedExpensesProvider);
      final entries = ref.watch(fixedEntriesProvider);

      if (expenses.hasError) {
        return AsyncError(
          expenses.error!,
          expenses.stackTrace ?? StackTrace.empty,
        );
      }
      if (entries.hasError) {
        return AsyncError(
          entries.error!,
          entries.stackTrace ?? StackTrace.empty,
        );
      }
      final expenseList = expenses.asData?.value;
      final entryList = entries.asData?.value;
      if (expenseList == null || entryList == null) {
        return const AsyncLoading();
      }
      return AsyncData(
        buildFixedExpensesMonthView(
          expenses: expenseList,
          entries: entryList,
          viewYearMonth: ym,
          currentYearMonth: yearMonthOf(today),
        ),
      );
    });

/// Số liệu cho thẻ KPI "Còn phải trả" của tháng đang xem trên Dashboard.
class FixedExpensesSummary {
  const FixedExpensesSummary({
    required this.owed,
    required this.balance,
    required this.pendingCount,
    required this.isEmpty,
    required this.allSettled,
  });

  /// Còn phải trả (VNĐ, int).
  final int owed;

  /// Số dư lũy kế đến hết tháng đang xem.
  final int balance;

  /// Số khoản chuyển từ tháng trước đang chờ xác nhận.
  final int pendingCount;

  /// Tháng này không có khoản nào.
  final bool isEmpty;

  /// Có khoản, không còn gì phải trả và không còn gì chờ xác nhận.
  final bool allSettled;

  /// Dư sau khi trừ số còn phải trả.
  int get afterOwed => balance - owed;
}

final fixedExpensesSummaryProvider = Provider<AsyncValue<FixedExpensesSummary>>(
  (ref) {
    final ym = ref.watch(dashboardYearMonthProvider);
    final view = ref.watch(fixedExpensesMonthViewProvider(ym));
    final balance = ref.watch(dashboardBalanceProvider);

    if (view.hasError) {
      return AsyncError(view.error!, view.stackTrace ?? StackTrace.empty);
    }
    if (balance.hasError) {
      return AsyncError(balance.error!, balance.stackTrace ?? StackTrace.empty);
    }
    final v = view.asData?.value;
    final b = balance.asData?.value;
    if (v == null || b == null) return const AsyncLoading();
    return AsyncData(
      FixedExpensesSummary(
        owed: v.owed,
        balance: b,
        pendingCount: v.pendingCount,
        isEmpty: v.isEmpty,
        allSettled: v.allSettled,
      ),
    );
  },
);

/// Nhắc cuối tháng: số khoản của tháng hiện tại còn chưa tick.
class FixedExpensesReminder {
  const FixedExpensesReminder({required this.count, required this.amount});

  final int count;
  final int amount;
}

/// `null` khi chưa tới [fixedExpenseReminderDays] ngày cuối của tháng hiện tại
/// hoặc không còn khoản nào chưa tick.
final fixedExpensesReminderProvider = Provider<FixedExpensesReminder?>((ref) {
  final today = ref.watch(dashboardTodayProvider);
  final lastDay = DateTime(today.year, today.month + 1, 0).day;
  if (today.day <= lastDay - fixedExpenseReminderDays) return null;

  final view = ref
      .watch(fixedExpensesMonthViewProvider(yearMonthOf(today)))
      .asData
      ?.value;
  if (view == null) return null;
  final open = view.own.where((i) => i.status == FixedItemStatus.open).toList();
  if (open.isEmpty) return null;
  return FixedExpensesReminder(
    count: open.length,
    amount: open.fold(0, (s, i) => s + i.amount),
  );
});

/// Các thao tác ghi, để Widget không gọi repository trực tiếp. Lỗi nghiệp vụ
/// là [FixedExpenseException] với thông điệp tiếng Việt.
class FixedExpenseActions {
  FixedExpenseActions(this._repo, this._today);

  final FixedExpenseRepository _repo;
  final DateTime _today;

  Future<void> markPaid(FixedExpenseItem item, DateTime paidDate) =>
      _repo.markPaid(
        fixedExpenseId: item.fixedExpenseId,
        originYearMonth: item.originYearMonth,
        paidDate: paidDate,
        today: _today,
      );

  Future<void> markUnpaid(FixedExpenseItem item) => _repo.markUnpaid(
    fixedExpenseId: item.fixedExpenseId,
    originYearMonth: item.originYearMonth,
  );

  /// Tháng xác nhận "không cần trả nữa" là tháng của hôm nay.
  Future<void> markWaived(FixedExpenseItem item) => _repo.markWaived(
    fixedExpenseId: item.fixedExpenseId,
    originYearMonth: item.originYearMonth,
    resolvedYearMonth: yearMonthOf(_today),
  );

  Future<void> undo(FixedExpenseItem item) => _repo.undo(
    fixedExpenseId: item.fixedExpenseId,
    originYearMonth: item.originYearMonth,
  );

  Future<void> add({
    required String name,
    required int categoryId,
    required int amount,
    required String startYearMonth,
  }) => _repo.add(
    name: name,
    categoryId: categoryId,
    amount: amount,
    startYearMonth: startYearMonth,
  );

  Future<void> update(
    int id, {
    required String name,
    required int categoryId,
    required int amount,
  }) => _repo.update(id, name: name, categoryId: categoryId, amount: amount);

  /// Ngừng áp dụng từ tháng [viewYearMonth] trở đi: tháng cuối còn áp dụng là
  /// tháng liền trước. Các tháng cũ và giao dịch đã trả giữ nguyên.
  Future<void> stopFrom(int id, String viewYearMonth) => _repo.stop(
    id,
    yearMonthOf(addMonths(firstDayOfYearMonth(viewYearMonth), -1)),
  );

  Future<void> delete(int id) => _repo.delete(id);
}

final fixedExpenseActionsProvider = Provider<FixedExpenseActions>(
  (ref) => FixedExpenseActions(
    ref.watch(fixedExpenseRepositoryProvider),
    ref.watch(dashboardTodayProvider),
  ),
);
