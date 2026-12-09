import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:m0n3y/data/database/app_database.dart';
import 'package:m0n3y/data/models/transaction_models.dart';
import 'package:m0n3y/data/providers/data_providers.dart';
import 'package:m0n3y/features/dashboard/providers/dashboard_provider.dart';
import 'package:m0n3y/features/fixed_expenses/domain/fixed_expense_month_view.dart';
import 'package:m0n3y/features/fixed_expenses/providers/fixed_expenses_provider.dart';

/// Quy tắc chuyển tháng của chi tiêu cố định (docs/thiet-ke-chi-tieu-co-dinh.md
/// mục 5.2): ví dụ Tiền nhà 5.000.000 của tháng 12/2026 chưa tick, sang tháng
/// 1/2027 người dùng chọn Đã trả / Chưa trả / Không cần trả nữa.
void main() {
  late AppDatabase db;
  late ProviderContainer container;
  final subs = <ProviderSubscription<Object?>>[];

  setUp(() => db = AppDatabase.inMemory());
  tearDown(() async {
    for (final s in subs) {
      s.close();
    }
    subs.clear();
    container.dispose();
    await db.close();
  });

  void useToday(DateTime today) {
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        dashboardTodayProvider.overrideWithValue(today),
      ],
    );
    // Giữ listener để Riverpod 3 không tạm dừng các StreamProvider.
    for (final p in <ProviderListenable<Object?>>[
      fixedExpensesProvider,
      fixedEntriesProvider,
      dashboardBalanceProvider,
    ]) {
      subs.add(container.listen(p, (_, _) {}));
    }
  }

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 30));

  Future<FixedExpensesMonthView> view(String ym) async {
    await container.read(fixedExpensesProvider.future);
    await container.read(fixedEntriesProvider.future);
    await settle();
    return container.read(fixedExpensesMonthViewProvider(ym)).requireValue;
  }

  FixedExpenseActions acts() => container.read(fixedExpenseActionsProvider);

  Future<int> expenseCat() =>
      db.categoriesDao.getOrCreateByName(name: 'Nhà cửa', type: TxType.expense);

  /// Tiền nhà: chỉ áp dụng tháng 12/2026 (đã ngừng từ 01/2027) để tách riêng
  /// hành vi "chuyển tháng" khỏi việc khoản lặp lại hàng tháng.
  Future<int> rentOfDecember() async {
    final id = await db.fixedExpensesDao.insertFixedExpense(
      name: 'Tiền nhà',
      categoryId: await expenseCat(),
      amount: 5000000,
      startYearMonth: '2026-12',
    );
    await db.fixedExpensesDao.endFixedExpense(id, '2026-12');
    return id;
  }

  Future<int> internetFrom(String start) async =>
      db.fixedExpensesDao.insertFixedExpense(
        name: 'Internet',
        categoryId: await expenseCat(),
        amount: 300000,
        startYearMonth: start,
      );

  Future<void> salary20m() async {
    await db.transactionsDao.insertTransaction(
      NewTransaction(
        transactionDate: DateTime(2026, 12, 1),
        type: TxType.income,
        categoryId: await db.categoriesDao.getOrCreateByName(
          name: 'Lương',
          type: TxType.income,
        ),
        amount: 20000000,
      ),
    );
  }

  Future<int> balanceUntil(String ym) async =>
      (await db.transactionsDao.watchTotalsUntil(ym).first).balance;

  Future<int> expenseOf(String ym) async =>
      (await db.transactionsDao.watchMonthTotals(ym).first).expense;

  group('Sang tháng sau (hôm nay 10/01/2027)', () {
    setUp(() => useToday(DateTime(2027, 1, 10)));

    test(
      'khoản chưa tick của tháng 12 chờ xác nhận, chưa tính vào Còn phải trả',
      () async {
        await rentOfDecember();
        await internetFrom('2027-01');
        await salary20m();

        final jan = await view('2027-01');
        expect(jan.carried, hasLength(1));
        expect(jan.carried.single.name, 'Tiền nhà');
        expect(jan.carried.single.originYearMonth, '2026-12');
        expect(jan.carried.single.status, FixedItemStatus.pending);
        expect(jan.own.single.name, 'Internet');
        expect(jan.own.single.status, FixedItemStatus.open);
        expect(jan.owed, 300000); // chỉ khoản Internet của tháng 1
        expect(jan.pendingCount, 1);
        expect(jan.allSettled, isFalse);
      },
    );

    test('Đã trả: số dư thực trừ ở tháng 1, Chi tháng 12 không đổi', () async {
      await rentOfDecember();
      await internetFrom('2027-01');
      await salary20m();

      final pending = (await view('2027-01')).carried.single;
      await acts().markPaid(pending, DateTime(2027, 1, 8));

      final jan = await view('2027-01');
      expect(jan.carried.single.status, FixedItemStatus.paid);
      expect(jan.carried.single.resolvedYearMonth, '2027-01');
      expect(jan.owed, 300000, reason: 'Còn phải trả không đổi');
      expect(jan.pendingCount, 0);
      expect(await balanceUntil('2027-01'), 15000000); // 20tr - 5tr
      expect(await expenseOf('2027-01'), 5000000);
      expect(await expenseOf('2026-12'), 0);

      final dec = await view('2026-12');
      expect(dec.own.single.status, FixedItemStatus.paid);
      expect(dec.own.single.resolvedYearMonth, '2027-01');
      expect(dec.owed, 0);
    });

    test(
      'Chưa trả: số dư giữ nguyên, Còn phải trả tăng thêm 5.000.000',
      () async {
        await rentOfDecember();
        await internetFrom('2027-01');
        await salary20m();

        final pending = (await view('2027-01')).carried.single;
        await acts().markUnpaid(pending);

        final jan = await view('2027-01');
        expect(jan.carried.single.status, FixedItemStatus.unpaid);
        expect(jan.owed, 5300000);
        expect(jan.pendingCount, 0);
        expect(await balanceUntil('2027-01'), 20000000);

        // Thẻ KPI: dư sau khi trừ = số dư - còn phải trả.
        await container.read(dashboardBalanceProvider.future);
        final summary = container
            .read(fixedExpensesSummaryProvider)
            .requireValue;
        expect(summary.owed, 5300000);
        expect(summary.balance, 20000000);
        expect(summary.afterOwed, 14700000);
      },
    );

    test('Chưa trả được giữ lại ở mọi tháng sau đến khi tick đã trả', () async {
      await rentOfDecember();
      await internetFrom('2027-01');
      await salary20m();

      await acts().markUnpaid((await view('2027-01')).carried.single);

      final feb = await view('2027-02');
      expect(feb.carried.single.status, FixedItemStatus.unpaid);
      expect(feb.owed, 5300000); // + Internet tháng 2
      final mar = await view('2027-03');
      expect(mar.carried.single.status, FixedItemStatus.unpaid);

      await acts().markPaid(mar.carried.single, DateTime(2027, 1, 9));

      expect((await view('2027-02')).carried, isEmpty);
      expect((await view('2027-02')).owed, 300000);
      // Hiện mờ ở đúng tháng xác nhận (01/2027) và ở tháng gốc.
      expect(
        (await view('2027-01')).carried.single.status,
        FixedItemStatus.paid,
      );
      expect((await view('2026-12')).own.single.status, FixedItemStatus.paid);
    });

    test('Không cần trả nữa: số dư và Còn phải trả không đổi', () async {
      await rentOfDecember();
      await internetFrom('2027-01');
      await salary20m();

      await acts().markWaived((await view('2027-01')).carried.single);

      final jan = await view('2027-01');
      expect(jan.carried.single.status, FixedItemStatus.waived);
      expect(jan.carried.single.resolvedYearMonth, '2027-01');
      expect(jan.owed, 300000);
      expect(jan.pendingCount, 0);
      expect(await balanceUntil('2027-01'), 20000000);
      expect((await view('2026-12')).own.single.status, FixedItemStatus.waived);
      expect((await view('2027-02')).carried, isEmpty);
    });

    test(
      'hoàn tác Đã trả: khoản quay về chờ xác nhận, giao dịch bị xóa',
      () async {
        await rentOfDecember();
        await salary20m();

        await acts().markPaid(
          (await view('2027-01')).carried.single,
          DateTime(2027, 1, 8),
        );
        await acts().undo((await view('2027-01')).carried.single);

        final jan = await view('2027-01');
        expect(jan.carried.single.status, FixedItemStatus.pending);
        expect(await balanceUntil('2027-01'), 20000000);
      },
    );

    test(
      'I5: xóa giao dịch ở màn Transactions thì khoản tự hết tick',
      () async {
        await rentOfDecember();
        await acts().markPaid(
          (await view('2027-01')).carried.single,
          DateTime(2027, 1, 8),
        );
        final txId =
            (await db.transactionsDao.getAllForExport()).single.transaction.id;

        await db.transactionsDao.deleteTransaction(txId);

        final jan = await view('2027-01');
        expect(jan.carried.single.status, FixedItemStatus.pending);
      },
    );
  });

  group('Phạm vi hiển thị', () {
    test('tháng gốc đang chạy chưa chuyển sang tháng sau', () async {
      useToday(DateTime(2026, 12, 15));
      await internetFrom('2026-12');

      final dec = await view('2026-12');
      expect(dec.own.single.status, FixedItemStatus.open);
      expect(dec.owed, 300000);

      final jan = await view('2027-01');
      expect(jan.carried, isEmpty);
      expect(jan.own.single.status, FixedItemStatus.open);
    });

    test('khoản bắt đầu sau tháng đang xem thì không hiện', () async {
      useToday(DateTime(2027, 1, 10));
      await internetFrom('2027-01');

      final dec = await view('2026-12');
      expect(dec.isEmpty, isTrue);
      expect(dec.owed, 0);
    });

    test('không có khoản nào: thẻ KPI ở trạng thái "chưa thiết lập"', () async {
      useToday(DateTime(2027, 1, 10));
      await container.read(dashboardBalanceProvider.future);
      await view('2027-01');
      final s = container.read(fixedExpensesSummaryProvider).requireValue;
      expect(s.isEmpty, isTrue);
      expect(s.allSettled, isFalse);
    });

    test('trả hết khoản của tháng: allSettled, Còn phải trả bằng 0', () async {
      useToday(DateTime(2027, 1, 10));
      await internetFrom('2027-01');
      await acts().markPaid(
        (await view('2027-01')).own.single,
        DateTime(2027, 1, 5),
      );

      final jan = await view('2027-01');
      expect(jan.own.single.status, FixedItemStatus.paid);
      expect(jan.owed, 0);
      expect(jan.allSettled, isTrue);
      expect(jan.ownTotal, 300000);
      expect(jan.ownPaid, 300000);
    });

    test(
      'còn khoản chờ xác nhận thì chưa được coi là đã thanh toán hết',
      () async {
        useToday(DateTime(2027, 1, 10));
        await rentOfDecember();
        final jan = await view('2027-01');
        expect(jan.owed, 0);
        expect(jan.pendingCount, 1);
        expect(jan.allSettled, isFalse);
      },
    );

    test('tháng chưa tới: khoản của tháng đó là open và được tính', () async {
      useToday(DateTime(2027, 1, 10));
      await internetFrom('2027-01');
      final mar = await view('2027-03');
      expect(mar.own.single.status, FixedItemStatus.open);
      expect(mar.owed, 300000);
    });
  });

  group('Nhắc cuối tháng', () {
    test('hiện trong 3 ngày cuối tháng khi còn khoản chưa tick', () async {
      useToday(DateTime(2026, 12, 29));
      await internetFrom('2026-12');
      await view('2026-12');

      final r = container.read(fixedExpensesReminderProvider);
      expect(r, isNotNull);
      expect(r!.count, 1);
      expect(r.amount, 300000);
    });

    test('chưa tới 3 ngày cuối thì không nhắc', () async {
      useToday(DateTime(2026, 12, 28));
      await internetFrom('2026-12');
      await view('2026-12');
      expect(container.read(fixedExpensesReminderProvider), isNull);
    });

    test('ngày cuối tháng vẫn nhắc, tick hết thì thôi', () async {
      useToday(DateTime(2026, 12, 31));
      await internetFrom('2026-12');
      await view('2026-12');
      expect(container.read(fixedExpensesReminderProvider), isNotNull);

      await acts().markPaid(
        (await view('2026-12')).own.single,
        DateTime(2026, 12, 30),
      );
      await view('2026-12');
      expect(container.read(fixedExpensesReminderProvider), isNull);
    });
  });

  group('Thao tác khoản mẫu qua Actions', () {
    test('ngừng áp dụng từ tháng đang xem: các tháng trước vẫn còn', () async {
      useToday(DateTime(2027, 1, 10));
      final id = await internetFrom('2026-11');

      await acts().stopFrom(id, '2027-01');

      expect((await view('2026-12')).own, hasLength(1));
      expect((await view('2027-01')).own, isEmpty);
    });
  });
}
