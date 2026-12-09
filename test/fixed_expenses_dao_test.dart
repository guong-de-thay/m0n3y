import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m0n3y/data/database/app_database.dart';
import 'package:m0n3y/data/models/fixed_expense_models.dart';
import 'package:m0n3y/data/models/transaction_models.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.inMemory());
  tearDown(() => db.close());

  final today = DateTime(2026, 12, 9);

  Future<int> rent({String start = '2026-11', int amount = 5000000}) async {
    final catId = await db.categoriesDao.getOrCreateByName(
      name: 'Nhà cửa',
      type: TxType.expense,
    );
    return db.fixedExpensesDao.insertFixedExpense(
      name: 'Tiền nhà',
      categoryId: catId,
      amount: amount,
      startYearMonth: start,
    );
  }

  Future<List<TransactionWithCategory>> allTx() =>
      db.transactionsDao.getAllForExport();

  Future<List<FixedExpenseEntryRow>> entries() =>
      db.fixedExpensesDao.getEntries();

  Matcher throwsFixed(String text) => throwsA(
    isA<FixedExpenseException>().having(
      (e) => e.message,
      'message',
      contains(text),
    ),
  );

  group('Khoản mẫu', () {
    test('thêm khoản: tiền là int, tên được cắt khoảng trắng', () async {
      final id = await rent();
      final all = await db.fixedExpensesDao.getAll();
      expect(all, hasLength(1));
      expect(all.single.expense.id, id);
      expect(all.single.expense.amount, 5000000);
      expect(all.single.expense.endYearMonth, isNull);
      expect(all.single.category.name, 'Nhà cửa');
    });

    test('từ chối tên rỗng và số tiền <= 0', () async {
      final catId = await db.categoriesDao.getOrCreateByName(
        name: 'Khác',
        type: TxType.expense,
      );
      expect(
        () => db.fixedExpensesDao.insertFixedExpense(
          name: '  ',
          categoryId: catId,
          amount: 1000,
          startYearMonth: '2026-12',
        ),
        throwsFixed('tên'),
      );
      expect(
        () => db.fixedExpensesDao.insertFixedExpense(
          name: 'Internet',
          categoryId: catId,
          amount: 0,
          startYearMonth: '2026-12',
        ),
        throwsFixed('lớn hơn 0'),
      );
    });

    test('sửa khoản và ngừng áp dụng', () async {
      final id = await rent();
      final catId = await db.categoriesDao.getOrCreateByName(
        name: 'Khác',
        type: TxType.expense,
      );
      await db.fixedExpensesDao.updateFixedExpense(
        id,
        name: 'Thuê phòng',
        categoryId: catId,
        amount: 5500000,
      );
      await db.fixedExpensesDao.endFixedExpense(id, '2026-12');
      final row = (await db.fixedExpensesDao.getAll()).single.expense;
      expect(row.name, 'Thuê phòng');
      expect(row.amount, 5500000);
      expect(row.endYearMonth, '2026-12');
    });

    test('xóa khoản: xóa dòng trạng thái, giữ giao dịch đã tạo', () async {
      final id = await rent();
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 5),
        today: today,
      );
      await db.fixedExpensesDao.deleteFixedExpense(id);
      expect(await db.fixedExpensesDao.getAll(), isEmpty);
      expect(await entries(), isEmpty);
      expect(await allTx(), hasLength(1));
    });
  });

  group('Đã trả', () {
    test('tạo giao dịch Chi thật và dòng trạng thái paid', () async {
      final id = await rent();
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 5, 15, 30),
        today: today,
      );

      final tx = (await allTx()).single.transaction;
      expect(tx.type, TxType.expense);
      expect(tx.amount, 5000000);
      expect(tx.note, 'Tiền nhà');
      expect(tx.source, TxSource.fixedExpense);
      expect(tx.transactionDate, DateTime(2026, 12, 5));
      expect(tx.yearMonth, '2026-12'); // do TransactionsDao tự tính

      final e = (await entries()).single;
      expect(e.status, FixedEntryStatus.paid);
      expect(e.yearMonth, '2026-12');
      expect(e.resolvedYearMonth, '2026-12');
      expect(e.transactionId, tx.id);
    });

    test(
      'số dư thực trừ ở tháng ngày thanh toán, không phải tháng gốc',
      () async {
        final id = await rent(start: '2026-11');
        // Khoản của tháng 11, trả ngày 3/12 (tháng xác nhận khác tháng gốc).
        await db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2026-11',
          paidDate: DateTime(2026, 12, 3),
          today: today,
        );
        final nov = await db.transactionsDao.watchMonthTotals('2026-11').first;
        final dec = await db.transactionsDao.watchMonthTotals('2026-12').first;
        expect(nov.expense, 0);
        expect(dec.expense, 5000000);
        expect((await entries()).single.resolvedYearMonth, '2026-12');
      },
    );

    test('từ chối ngày sau hôm nay, không ghi gì', () async {
      final id = await rent();
      await expectLater(
        db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2026-12',
          paidDate: DateTime(2026, 12, 10),
          today: today,
        ),
        throwsFixed('sau hôm nay'),
      );
      expect(await allTx(), isEmpty);
      expect(await entries(), isEmpty);
    });

    test('từ chối ngày trước mùng 1 của tháng gốc, không ghi gì', () async {
      final id = await rent(start: '2026-11');
      await expectLater(
        db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2026-12',
          paidDate: DateTime(2026, 11, 30),
          today: today,
        ),
        throwsFixed('01/12/2026'),
      );
      expect(await allTx(), isEmpty);
      expect(await entries(), isEmpty);
    });

    test('cho phép đúng mùng 1 của tháng gốc và đúng hôm nay', () async {
      final id = await rent();
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 1),
        today: today,
      );
      await db.fixedExpensesDao.undo(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
      );
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: today,
        today: today,
      );
      expect(await allTx(), hasLength(1));
    });

    test('trả hai lần bị từ chối, không tạo giao dịch thứ hai', () async {
      final id = await rent();
      Future<void> pay() => db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 5),
        today: today,
      );
      await pay();
      await expectLater(pay(), throwsFixed('đã được xử lý'));
      expect(await allTx(), hasLength(1));
      expect(await entries(), hasLength(1));
    });

    test('khoản không áp dụng ở tháng đó bị từ chối', () async {
      final id = await rent(start: '2026-12');
      await expectLater(
        db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2026-11',
          paidDate: DateTime(2026, 11, 20),
          today: today,
        ),
        throwsFixed('không áp dụng'),
      );
      await db.fixedExpensesDao.endFixedExpense(id, '2026-12');
      await expectLater(
        db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2027-01',
          paidDate: DateTime(2027, 1, 5),
          today: DateTime(2027, 1, 10),
        ),
        throwsFixed('không áp dụng'),
      );
    });

    test('khoản không tồn tại báo lỗi tiếng Việt', () async {
      await expectLater(
        db.fixedExpensesDao.markPaid(
          fixedExpenseId: 999,
          originYearMonth: '2026-12',
          paidDate: DateTime(2026, 12, 1),
          today: today,
        ),
        throwsFixed('Không tìm thấy'),
      );
    });
  });

  group('Chưa trả và không cần trả nữa', () {
    test('"Chưa trả" ghi unpaid, chưa có giao dịch', () async {
      final id = await rent();
      await db.fixedExpensesDao.markUnpaid(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
      );
      final e = (await entries()).single;
      expect(e.status, FixedEntryStatus.unpaid);
      expect(e.resolvedYearMonth, isNull);
      expect(e.transactionId, isNull);
      expect(await allTx(), isEmpty);
    });

    test('unpaid → paid cập nhật đúng dòng cũ, không tạo dòng mới', () async {
      final id = await rent();
      await db.fixedExpensesDao.markUnpaid(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
      );
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
        paidDate: DateTime(2026, 12, 8),
        today: today,
      );
      final e = (await entries()).single;
      expect(e.status, FixedEntryStatus.paid);
      expect(e.resolvedYearMonth, '2026-12');
      expect(await allTx(), hasLength(1));
    });

    test('"Không cần trả nữa" ghi waived, không tạo giao dịch', () async {
      final id = await rent();
      await db.fixedExpensesDao.markWaived(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
        resolvedYearMonth: '2026-12',
      );
      final e = (await entries()).single;
      expect(e.status, FixedEntryStatus.waived);
      expect(e.resolvedYearMonth, '2026-12');
      expect(await allTx(), isEmpty);
    });

    test('waived rồi thì không trả được nếu chưa hoàn tác', () async {
      final id = await rent();
      await db.fixedExpensesDao.markWaived(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
        resolvedYearMonth: '2026-12',
      );
      await expectLater(
        db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2026-11',
          paidDate: DateTime(2026, 12, 8),
          today: today,
        ),
        throwsFixed('đã được xử lý'),
      );
    });

    test('"Chưa trả" khi đã có trạng thái thì bị từ chối', () async {
      final id = await rent();
      await db.fixedExpensesDao.markUnpaid(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
      );
      await expectLater(
        db.fixedExpensesDao.markUnpaid(
          fixedExpenseId: id,
          originYearMonth: '2026-11',
        ),
        throwsFixed('đã được xử lý'),
      );
    });
  });

  group('Hoàn tác và xóa giao dịch', () {
    test('hoàn tác paid xóa luôn giao dịch Chi đã tạo', () async {
      final id = await rent();
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 5),
        today: today,
      );
      await db.fixedExpensesDao.undo(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
      );
      expect(await allTx(), isEmpty);
      expect(await entries(), isEmpty);
    });

    test('hoàn tác waived chỉ xóa dòng trạng thái', () async {
      final id = await rent();
      await db.fixedExpensesDao.markWaived(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
        resolvedYearMonth: '2026-12',
      );
      await db.fixedExpensesDao.undo(
        fixedExpenseId: id,
        originYearMonth: '2026-11',
      );
      expect(await entries(), isEmpty);
    });

    test('hoàn tác khi chưa có dòng nào thì không làm gì', () async {
      final id = await rent();
      await db.fixedExpensesDao.undo(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
      );
      expect(await entries(), isEmpty);
    });

    test(
      'xóa giao dịch ở màn Transactions: khoản tự quay về chưa xử lý',
      () async {
        final id = await rent();
        await db.fixedExpensesDao.markPaid(
          fixedExpenseId: id,
          originYearMonth: '2026-12',
          paidDate: DateTime(2026, 12, 5),
          today: today,
        );
        final txId = (await allTx()).single.transaction.id;

        await db.transactionsDao.deleteTransaction(txId);

        expect(await entries(), isEmpty);
        expect(await db.fixedExpensesDao.getAll(), hasLength(1));
      },
    );

    test('I5: stream trạng thái tự phát khi giao dịch bị xóa', () async {
      final id = await rent();
      await db.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 5),
        today: today,
      );
      final txId = (await allTx()).single.transaction.id;

      final seen = <int>[];
      final sub = db.fixedExpensesDao.watchEntries().listen(
        (rows) => seen.add(rows.length),
      );
      await pumpEventQueue();
      await db.transactionsDao.deleteTransaction(txId);
      await pumpEventQueue();
      await sub.cancel();

      expect(seen.first, 1);
      expect(seen.last, 0);
    });
  });

  group('Migration v1 → v2', () {
    test('giữ nguyên dữ liệu cũ và tạo hai bảng mới', () async {
      // `db` của setUp đã mở một DB khác trong RAM; hai DB này độc lập nên
      // tắt cảnh báo "nhiều instance" của drift cho riêng test này.
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
      addTearDown(
        () => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false,
      );
      final nov1 = DateTime(2026, 11, 1).millisecondsSinceEpoch ~/ 1000;
      final legacy = AppDatabase(
        NativeDatabase.memory(
          setup: (raw) {
            raw.execute('''
              CREATE TABLE categories (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                normalized_name TEXT NOT NULL,
                type TEXT NOT NULL,
                color_hex INTEGER NOT NULL,
                icon_name TEXT NOT NULL,
                is_default INTEGER NOT NULL DEFAULT 0,
                created_at INTEGER NOT NULL DEFAULT (strftime('%s', CURRENT_TIMESTAMP)),
                UNIQUE (normalized_name, type)
              )''');
            raw.execute('''
              CREATE TABLE sync_batches (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                synced_at INTEGER NOT NULL DEFAULT (strftime('%s', CURRENT_TIMESTAMP)),
                total_rows INTEGER NOT NULL DEFAULT 0,
                imported_rows INTEGER NOT NULL DEFAULT 0,
                status TEXT NOT NULL,
                error_log TEXT NULL
              )''');
            raw.execute('''
              CREATE TABLE transactions (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                transaction_date INTEGER NOT NULL,
                year_month TEXT NOT NULL,
                type TEXT NOT NULL,
                category_id INTEGER NOT NULL REFERENCES categories (id),
                amount INTEGER NOT NULL,
                note TEXT NOT NULL DEFAULT '',
                is_notable INTEGER NOT NULL DEFAULT 0,
                source TEXT NOT NULL,
                sync_batch_id INTEGER NULL REFERENCES sync_batches (id),
                merchant_name TEXT NULL,
                receipt_image_path TEXT NULL,
                external_ref TEXT NULL,
                created_at INTEGER NOT NULL DEFAULT (strftime('%s', CURRENT_TIMESTAMP))
              )''');
            raw.execute(
              "INSERT INTO categories (name, normalized_name, type, color_hex, icon_name) "
              "VALUES ('Ăn uống', 'ăn uống', 'expense', 4294198070, 'restaurant')",
            );
            raw.execute(
              'INSERT INTO transactions (transaction_date, year_month, type, '
              "category_id, amount, note, source) VALUES ($nov1, '2026-11', "
              "'expense', 1, 65000, 'Phở', 'manual')",
            );
            raw.execute('PRAGMA user_version = 1');
          },
        ),
      );
      addTearDown(legacy.close);

      // Dữ liệu v1 vẫn đọc được qua DAO của schema mới.
      final old = await legacy.transactionsDao.getAllForExport();
      expect(old, hasLength(1));
      expect(old.single.transaction.amount, 65000);
      expect(old.single.category.name, 'Ăn uống');

      // Hai bảng mới đã được tạo và dùng được ngay.
      expect(await legacy.fixedExpensesDao.getAll(), isEmpty);
      final catId = old.single.category.id;
      final id = await legacy.fixedExpensesDao.insertFixedExpense(
        name: 'Internet',
        categoryId: catId,
        amount: 300000,
        startYearMonth: '2026-12',
      );
      await legacy.fixedExpensesDao.markPaid(
        fixedExpenseId: id,
        originYearMonth: '2026-12',
        paidDate: DateTime(2026, 12, 2),
        today: DateTime(2026, 12, 9),
      );
      expect(await legacy.transactionsDao.getAllForExport(), hasLength(2));

      final version = await legacy
          .customSelect('PRAGMA user_version')
          .map((r) => r.read<int>('user_version'))
          .getSingle();
      expect(version, 2);
    });
  });
}
