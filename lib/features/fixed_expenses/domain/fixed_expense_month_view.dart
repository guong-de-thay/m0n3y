import '../../../core/utils/year_month.dart';
import '../../../data/database/app_database.dart';
import '../../../data/models/fixed_expense_models.dart';

/// Trạng thái hiển thị của một khoản chi cố định trong một tháng gốc.
enum FixedItemStatus {
  /// Tháng gốc, chưa tick. Tính vào "Còn phải trả".
  open,

  /// Tháng gốc đã kết thúc, người dùng chưa trả lời "đã trả chưa?".
  /// Chưa tính vào "Còn phải trả", chỉ hiện nhắc.
  pending,

  /// Đã chọn "Chưa trả". Tính vào "Còn phải trả" ở mọi tháng sau.
  unpaid,

  /// Đã trả (đã có giao dịch Chi).
  paid,

  /// Không cần trả nữa.
  waived,
}

/// Một khoản chi cố định của một tháng gốc cụ thể.
class FixedExpenseItem {
  const FixedExpenseItem({
    required this.expense,
    required this.originYearMonth,
    required this.status,
    this.resolvedYearMonth,
    this.entryId,
    this.transactionId,
  });

  final FixedExpenseWithCategory expense;

  /// `YYYY-MM` tháng gốc của khoản.
  final String originYearMonth;
  final FixedItemStatus status;

  /// `YYYY-MM` tháng xác nhận đã trả / không cần trả (`null` khi chưa xử lý).
  final String? resolvedYearMonth;
  final int? entryId;
  final int? transactionId;

  int get fixedExpenseId => expense.expense.id;
  String get name => expense.expense.name;

  /// VNĐ, int (I1).
  int get amount => expense.expense.amount;

  /// Còn phải trả: tính vào số "Còn phải trả".
  bool get isOwed =>
      status == FixedItemStatus.open || status == FixedItemStatus.unpaid;

  bool get isResolved =>
      status == FixedItemStatus.paid || status == FixedItemStatus.waived;
}

/// Các khoản chi cố định hiện trong một tháng đang xem.
class FixedExpensesMonthView {
  const FixedExpensesMonthView({
    required this.yearMonth,
    required this.own,
    required this.carried,
  });

  /// Tháng đang xem, `YYYY-MM`.
  final String yearMonth;

  /// Khoản thuộc đúng tháng này ("Tháng này").
  final List<FixedExpenseItem> own;

  /// Khoản của các tháng trước còn chờ xử lý, hoặc vừa xử lý trong tháng này
  /// ("Chuyển từ tháng trước").
  final List<FixedExpenseItem> carried;

  Iterable<FixedExpenseItem> get all => [...own, ...carried];

  /// Tổng "Còn phải trả" của tháng (VNĐ, int). Khoản chờ xác nhận chưa tính.
  int get owed => all.where((i) => i.isOwed).fold(0, (s, i) => s + i.amount);

  /// Số khoản chuyển từ tháng trước đang chờ người dùng xác nhận.
  int get pendingCount =>
      carried.where((i) => i.status == FixedItemStatus.pending).length;

  bool get isEmpty => own.isEmpty && carried.isEmpty;

  /// Có khoản và không còn gì phải trả, không còn gì chờ xác nhận.
  bool get allSettled => !isEmpty && owed == 0 && pendingCount == 0;

  /// Tổng và tổng đã trả của các khoản thuộc tháng này.
  int get ownTotal => own.fold(0, (s, i) => s + i.amount);
  int get ownPaid => own
      .where((i) => i.status == FixedItemStatus.paid)
      .fold(0, (s, i) => s + i.amount);
}

String _nextYearMonth(String ym) =>
    yearMonthOf(addMonths(firstDayOfYearMonth(ym), 1));

/// Dựng danh sách khoản của tháng [viewYearMonth] từ khoản mẫu và dòng trạng
/// thái. [currentYearMonth] là tháng của hôm nay: chỉ tháng gốc đã kết thúc
/// (trước tháng này) mới được chuyển sang tháng sau.
///
/// Quy tắc (xem `docs/thiet-ke-chi-tieu-co-dinh.md` mục 5.2):
/// - Khoản của tháng đang xem: khoản mẫu áp dụng ở tháng đó.
/// - Khoản chuyển từ tháng trước: mọi tháng gốc đã kết thúc và trước tháng
///   đang xem mà chưa `paid`/`waived`. `paid`/`waived` chỉ hiện (mờ) ở đúng
///   tháng xác nhận.
FixedExpensesMonthView buildFixedExpensesMonthView({
  required List<FixedExpenseWithCategory> expenses,
  required List<FixedExpenseEntryRow> entries,
  required String viewYearMonth,
  required String currentYearMonth,
}) {
  final byKey = <(int, String), FixedExpenseEntryRow>{
    for (final e in entries) (e.fixedExpenseId, e.yearMonth): e,
  };

  FixedExpenseItem itemOf(
    FixedExpenseWithCategory fe,
    String origin,
    FixedExpenseEntryRow? entry,
  ) {
    final status = switch (entry?.status) {
      null => FixedItemStatus.open,
      FixedEntryStatus.unpaid => FixedItemStatus.unpaid,
      FixedEntryStatus.paid => FixedItemStatus.paid,
      FixedEntryStatus.waived => FixedItemStatus.waived,
    };
    return FixedExpenseItem(
      expense: fe,
      originYearMonth: origin,
      status: status,
      resolvedYearMonth: entry?.resolvedYearMonth,
      entryId: entry?.id,
      transactionId: entry?.transactionId,
    );
  }

  final own = <FixedExpenseItem>[];
  final carried = <FixedExpenseItem>[];

  for (final fe in expenses) {
    final t = fe.expense;
    bool activeIn(String ym) =>
        ym.compareTo(t.startYearMonth) >= 0 &&
        (t.endYearMonth == null || ym.compareTo(t.endYearMonth!) <= 0);

    if (activeIn(viewYearMonth)) {
      own.add(itemOf(fe, viewYearMonth, byKey[(t.id, viewYearMonth)]));
    }

    var origin = t.startYearMonth;
    while (origin.compareTo(currentYearMonth) < 0 &&
        origin.compareTo(viewYearMonth) < 0 &&
        activeIn(origin)) {
      final entry = byKey[(t.id, origin)];
      if (entry == null) {
        carried.add(
          FixedExpenseItem(
            expense: fe,
            originYearMonth: origin,
            status: FixedItemStatus.pending,
          ),
        );
      } else if (entry.status == FixedEntryStatus.unpaid ||
          entry.resolvedYearMonth == viewYearMonth) {
        carried.add(itemOf(fe, origin, entry));
      }
      origin = _nextYearMonth(origin);
    }
  }

  carried.sort((a, b) {
    final c = a.originYearMonth.compareTo(b.originYearMonth);
    return c != 0 ? c : a.fixedExpenseId.compareTo(b.fixedExpenseId);
  });

  return FixedExpensesMonthView(
    yearMonth: viewYearMonth,
    own: own,
    carried: carried,
  );
}
