import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m0n3y/data/database/app_database.dart';
import 'package:m0n3y/data/models/transaction_models.dart';
import 'package:m0n3y/data/providers/data_providers.dart';
import 'package:m0n3y/features/dashboard/presentation/dashboard_screen.dart';
import 'package:m0n3y/features/dashboard/providers/dashboard_provider.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Tab Chi tiêu cố định', () {
    late AppDatabase db;
    late ProviderContainer container;

    setUp(() => db = AppDatabase.inMemory());

    tearDown(() async {
      container.dispose();
      await db.close();
    });

    Future<void> flush(WidgetTester tester) async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 80)),
      );
      await tester.pumpAndSettle();
    }

    Future<void> pumpDashboard(WidgetTester tester, DateTime today) async {
      container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          dashboardTodayProvider.overrideWithValue(today),
        ],
      );
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: Scaffold(body: DashboardScreen())),
        ),
      );
      await flush(tester);
    }

    Future<void> openFixedTab(WidgetTester tester) async {
      await tester.tap(find.text('Chi tiêu cố định').first);
      await flush(tester);
    }

    Future<int> addExpense(
      WidgetTester tester, {
      String name = 'Internet',
      int amount = 300000,
      required String start,
      String? end,
    }) async {
      return (await tester.runAsync(() async {
        final catId = await db.categoriesDao.getOrCreateByName(
          name: 'Hóa đơn & Tiện ích',
          type: TxType.expense,
        );
        final id = await db.fixedExpensesDao.insertFixedExpense(
          name: name,
          categoryId: catId,
          amount: amount,
          startYearMonth: start,
        );
        if (end != null) await db.fixedExpensesDao.endFixedExpense(id, end);
        return id;
      }))!;
    }

    Future<List<TransactionWithCategory>> allTx(WidgetTester tester) async =>
        (await tester.runAsync(() => db.transactionsDao.getAllForExport()))!;

    Finder check(int id, String origin) =>
        find.byKey(ValueKey('fixed_check_${id}_$origin'));

    Finder owed() => find.descendant(
      of: find.byKey(const ValueKey('fixed_summary_owed')),
      matching: find.byType(Text),
    );

    String owedText(WidgetTester tester) =>
        tester.widgetList<Text>(owed()).map((t) => t.data).last!;

    testWidgets('thêm khoản qua hộp thoại, tiền lưu dạng int', (tester) async {
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      expect(find.textContaining('Chưa có khoản chi cố định'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('fixed_add_button')));
      await flush(tester);
      expect(find.text('Áp dụng từ tháng 12/2026.'), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('fixed_name_field')),
        'Tiền nhà',
      );
      await tester.enterText(
        find.byKey(const ValueKey('fixed_amount_field')),
        '5000000',
      );
      await tester.tap(find.text('Lưu'));
      await flush(tester);

      expect(find.text('Tiền nhà'), findsOneWidget);
      expect(find.text('5.000.000 ₫'), findsWidgets);
      expect(owedText(tester), '5.000.000 ₫');
      final saved = (await tester.runAsync(
        () => db.fixedExpensesDao.getAll(),
      ))!;
      expect(saved.single.expense.amount, 5000000);
      expect(saved.single.expense.startYearMonth, '2026-12');
    });

    testWidgets('form chặn số tiền vượt mức trần, nhận đúng mức trần', (
      tester,
    ) async {
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      await tester.tap(find.byKey(const ValueKey('fixed_add_button')));
      await flush(tester);
      await tester.enterText(
        find.byKey(const ValueKey('fixed_name_field')),
        'Tiền nhà',
      );
      final amountField = find.byKey(const ValueKey('fixed_amount_field'));

      await tester.enterText(amountField, '1000000000001');
      await tester.tap(find.text('Lưu'));
      await flush(tester);
      expect(
        find.text('Số tiền tối đa là 1.000.000.000.000 ₫.'),
        findsOneWidget,
      );

      await tester.enterText(amountField, '1000000000000');
      await tester.tap(find.text('Lưu'));
      await flush(tester);

      final saved = (await tester.runAsync(
        () => db.fixedExpensesDao.getAll(),
      ))!;
      expect(saved.single.expense.amount, 1000000000000);
      expect(tester.takeException(), isNull);
    });

    testWidgets('form từ chối tên rỗng và số tiền rỗng', (tester) async {
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      await tester.tap(find.byKey(const ValueKey('fixed_add_button')));
      await flush(tester);

      await tester.tap(find.text('Lưu'));
      await flush(tester);

      expect(find.text('Vui lòng nhập tên khoản.'), findsOneWidget);
      expect(find.text('Vui lòng nhập số tiền.'), findsOneWidget);
      final saved = (await tester.runAsync(
        () => db.fixedExpensesDao.getAll(),
      ))!;
      expect(saved, isEmpty);
    });

    testWidgets('tick ở tháng hiện tại: trả ngay hôm nay, không hỏi ngày', (
      tester,
    ) async {
      final id = await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      expect(owedText(tester), '300.000 ₫');

      await tester.tap(check(id, '2026-12'));
      await flush(tester);

      expect(find.byType(DatePickerDialog), findsNothing);
      expect(find.textContaining('Đã thanh toán'), findsOneWidget);
      expect(owedText(tester), '0 ₫');
      final tx = (await allTx(tester)).single.transaction;
      expect(tx.amount, 300000);
      expect(tx.source, TxSource.fixedExpense);
      expect(tx.transactionDate, DateTime(2026, 12, 15));
    });

    testWidgets('bỏ tick: hỏi xác nhận rồi xóa giao dịch đã tạo', (
      tester,
    ) async {
      final id = await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      await tester.tap(check(id, '2026-12'));
      await flush(tester);

      await tester.tap(check(id, '2026-12'));
      await flush(tester);
      expect(find.text('Bỏ đánh dấu đã trả?'), findsOneWidget);
      await tester.tap(find.text('Bỏ đánh dấu'));
      await flush(tester);

      expect(find.textContaining('Chưa thanh toán'), findsOneWidget);
      expect(owedText(tester), '300.000 ₫');
      expect(await allTx(tester), isEmpty);
    });

    testWidgets('khoản chưa tick của tháng trước hiện câu hỏi 3 nút', (
      tester,
    ) async {
      await addExpense(
        tester,
        name: 'Tiền nhà',
        amount: 5000000,
        start: '2026-12',
        end: '2026-12',
      );
      await pumpDashboard(tester, DateTime(2027, 1, 10));
      await openFixedTab(tester);

      expect(find.text('Chuyển từ tháng trước'), findsOneWidget);
      expect(find.text('1 khoản đang chờ bạn xác nhận'), findsOneWidget);
      expect(find.text('Tiền nhà · từ tháng 12/2026'), findsOneWidget);
      expect(find.text('Bạn đã trả chưa?'), findsOneWidget);
      expect(find.text('Đã trả'), findsWidgets);
      expect(find.text('Chưa trả'), findsOneWidget);
      expect(find.text('Không cần trả nữa'), findsOneWidget);
      expect(owedText(tester), '0 ₫', reason: 'khoản chờ xác nhận chưa tính');
    });

    testWidgets('"Chưa trả": Còn phải trả tăng, khoản được giữ lại', (
      tester,
    ) async {
      await addExpense(
        tester,
        name: 'Tiền nhà',
        amount: 5000000,
        start: '2026-12',
        end: '2026-12',
      );
      await pumpDashboard(tester, DateTime(2027, 1, 10));
      await openFixedTab(tester);

      await tester.tap(find.text('Chưa trả'));
      await flush(tester);

      expect(find.text('Bạn đã trả chưa?'), findsNothing);
      expect(
        find.textContaining('Từ tháng 12/2026 · Chưa trả'),
        findsOneWidget,
      );
      expect(owedText(tester), '5.000.000 ₫');
      expect(await allTx(tester), isEmpty);
    });

    testWidgets('"Đã trả" ở tháng hiện tại: ghi hôm nay, không hỏi ngày', (
      tester,
    ) async {
      await addExpense(
        tester,
        name: 'Tiền nhà',
        amount: 5000000,
        start: '2026-12',
        end: '2026-12',
      );
      await pumpDashboard(tester, DateTime(2027, 1, 10));
      await openFixedTab(tester);

      await tester.tap(find.widgetWithText(FilledButton, 'Đã trả'));
      await flush(tester);

      expect(find.byType(DatePickerDialog), findsNothing);
      expect(
        find.textContaining('Từ tháng 12/2026 · Đã xử lý ở tháng 01/2027'),
        findsOneWidget,
      );
      expect(owedText(tester), '0 ₫');
      expect(
        (await allTx(tester)).single.transaction.transactionDate,
        DateTime(2027, 1, 10),
      );
    });

    testWidgets('"Không cần trả nữa" rồi hoàn tác', (tester) async {
      await addExpense(
        tester,
        name: 'Tiền nhà',
        amount: 5000000,
        start: '2026-12',
        end: '2026-12',
      );
      await pumpDashboard(tester, DateTime(2027, 1, 10));
      await openFixedTab(tester);

      await tester.tap(find.text('Không cần trả nữa'));
      await flush(tester);
      expect(
        find.textContaining('Không cần trả (đã xử lý ở tháng 01/2027)'),
        findsOneWidget,
      );
      expect(owedText(tester), '0 ₫');
      expect(await allTx(tester), isEmpty);

      await tester.tap(find.text('Hoàn tác'));
      await flush(tester);
      expect(find.text('Bạn đã trả chưa?'), findsOneWidget);
    });

    testWidgets(
      'xem tháng khác: tick hỏi ngày thanh toán, mặc định cuối tháng',
      (tester) async {
        final id = await addExpense(
          tester,
          name: 'Tiền nhà',
          amount: 5000000,
          start: '2026-12',
          end: '2026-12',
        );
        await pumpDashboard(tester, DateTime(2027, 1, 10));
        await openFixedTab(tester);

        await tester.tap(find.byTooltip('Tháng trước'));
        await flush(tester);
        await tester.tap(check(id, '2026-12'));
        await flush(tester);

        expect(find.text('Bạn thanh toán vào ngày nào?'), findsOneWidget);
        await tester.tap(find.text('OK'));
        await flush(tester);

        final tx = (await allTx(tester)).single.transaction;
        expect(tx.transactionDate, DateTime(2026, 12, 31));
        expect(tx.yearMonth, '2026-12', reason: 'Chi ghi vào tháng được chọn');
      },
    );

    testWidgets('hủy hộp thoại ngày thì không ghi gì', (tester) async {
      final id = await addExpense(tester, start: '2026-12', end: '2026-12');
      await pumpDashboard(tester, DateTime(2027, 1, 10));
      await openFixedTab(tester);
      await tester.tap(find.byTooltip('Tháng trước'));
      await flush(tester);

      await tester.tap(check(id, '2026-12'));
      await flush(tester);
      await tester.tap(find.text('Cancel'));
      await flush(tester);

      expect(await allTx(tester), isEmpty);
    });

    testWidgets('tháng chưa tới: ô tick bị khóa', (tester) async {
      final id = await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      await tester.tap(find.byTooltip('Tháng sau'));
      await flush(tester);

      final box = tester.widget<Checkbox>(check(id, '2027-01'));
      expect(box.onChanged, isNull);
    });

    testWidgets('nhắc cuối tháng: hiện trong 3 ngày cuối, nút Xem mở tab', (
      tester,
    ) async {
      final id = await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 29));

      expect(
        find.byKey(const ValueKey('fixed_reminder_banner')),
        findsOneWidget,
      );
      expect(
        find.textContaining(
          'Còn 1 khoản chi cố định chưa thanh toán (300.000 ₫)',
        ),
        findsOneWidget,
      );
      expect(find.text('Bạn đã trả chưa?'), findsNothing);

      await tester.tap(find.text('Xem'));
      await flush(tester);
      expect(find.byKey(const ValueKey('fixed_add_button')), findsOneWidget);

      await tester.tap(check(id, '2026-12'));
      await flush(tester);
      expect(find.byKey(const ValueKey('fixed_reminder_banner')), findsNothing);
    });

    testWidgets('chưa tới 3 ngày cuối thì không có biểu ngữ', (tester) async {
      await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 20));
      expect(find.byKey(const ValueKey('fixed_reminder_banner')), findsNothing);
    });

    testWidgets('xóa khoản: hỏi xác nhận, giao dịch đã trả vẫn còn', (
      tester,
    ) async {
      final id = await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 15));
      await openFixedTab(tester);
      await tester.tap(check(id, '2026-12'));
      await flush(tester);

      await tester.tap(find.byKey(ValueKey('fixed_menu_$id')));
      await flush(tester);
      await tester.tap(find.text('Xóa khoản'));
      await flush(tester);
      expect(find.text('Xóa khoản chi cố định?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Xóa'));
      await flush(tester);

      expect(find.text('Internet'), findsNothing);
      expect(await allTx(tester), hasLength(1));
    });

    // ---------------------------------------------------------- Thẻ KPI

    Finder inKpi(String key, String text) => find.descendant(
      of: find.byKey(ValueKey(key)),
      matching: find.text(text),
    );

    Future<void> addIncome(WidgetTester tester, DateTime date, int amount) =>
        tester.runAsync(() async {
          final catId = await db.categoriesDao.getOrCreateByName(
            name: 'Lương',
            type: TxType.income,
          );
          await db.transactionsDao.insertTransaction(
            NewTransaction(
              transactionDate: date,
              type: TxType.income,
              categoryId: catId,
              amount: amount,
            ),
          );
        });

    testWidgets('thẻ Còn phải trả: chưa có khoản nào thì "Chưa thiết lập"', (
      tester,
    ) async {
      await pumpDashboard(tester, DateTime(2026, 12, 15));

      expect(inKpi('kpi_owed', 'Còn phải trả'), findsOneWidget);
      expect(inKpi('kpi_owed', 'Chưa thiết lập'), findsOneWidget);
      expect(inKpi('kpi_owed', 'Thêm ở tab Chi tiêu cố định'), findsOneWidget);
    });

    testWidgets(
      'thẻ Còn phải trả: số còn nợ và dư sau khi trừ, số dư thực giữ nguyên',
      (tester) async {
        await addIncome(tester, DateTime(2026, 12, 1), 1000000);
        await addExpense(tester, amount: 300000, start: '2026-12');
        await pumpDashboard(tester, DateTime(2026, 12, 15));

        expect(inKpi('kpi_owed', '300.000 ₫'), findsOneWidget);
        expect(inKpi('kpi_owed', 'Dư sau khi trừ: 700.000 ₫'), findsOneWidget);
        expect(
          inKpi('kpi_balance', '1.000.000 ₫'),
          findsOneWidget,
          reason: 'số dư thực chưa trừ khoản chưa tick',
        );
      },
    );

    testWidgets('thẻ Còn phải trả: dư sau khi trừ âm vẫn hiện số âm', (
      tester,
    ) async {
      await addIncome(tester, DateTime(2026, 12, 1), 100000);
      await addExpense(tester, amount: 300000, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 15));

      expect(inKpi('kpi_owed', 'Dư sau khi trừ: -200.000 ₫'), findsOneWidget);
    });

    testWidgets(
      'tick đã trả hết: thẻ hiện "Đã thanh toán các khoản chi cố định", số dư thực giảm',
      (tester) async {
        await addIncome(tester, DateTime(2026, 12, 1), 1000000);
        final id = await addExpense(tester, amount: 300000, start: '2026-12');
        await pumpDashboard(tester, DateTime(2026, 12, 15));
        expect(inKpi('kpi_balance', '1.000.000 ₫'), findsOneWidget);

        await openFixedTab(tester);
        await tester.tap(check(id, '2026-12'));
        await flush(tester);
        await tester.tap(find.text('Tổng quan'));
        await flush(tester);

        expect(
          inKpi('kpi_owed', 'Đã thanh toán các khoản chi cố định'),
          findsOneWidget,
        );
        expect(inKpi('kpi_balance', '700.000 ₫'), findsOneWidget);
      },
    );

    testWidgets('thẻ Còn phải trả: báo số khoản chờ xác nhận ở tháng sau', (
      tester,
    ) async {
      await addExpense(
        tester,
        amount: 300000,
        start: '2026-12',
        end: '2026-12',
      );
      await pumpDashboard(tester, DateTime(2027, 1, 10));

      expect(inKpi('kpi_owed', '0 ₫'), findsOneWidget);
      expect(inKpi('kpi_owed', '1 khoản chờ bạn xác nhận'), findsOneWidget);
    });

    testWidgets('thẻ Còn phải trả cùng cỡ và ngang hàng thẻ Số dư', (
      tester,
    ) async {
      await addExpense(tester, start: '2026-12');
      await pumpDashboard(tester, DateTime(2026, 12, 15));

      final balance = tester.getRect(find.byKey(const ValueKey('kpi_balance')));
      final owedRect = tester.getRect(find.byKey(const ValueKey('kpi_owed')));
      expect(owedRect.width, balance.width);
      expect(owedRect.height, balance.height);
      expect(owedRect.top, balance.top);
    });
  });
}
