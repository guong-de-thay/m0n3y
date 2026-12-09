import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/constants/default_categories.dart';
import 'daos/categories_dao.dart';
import 'daos/fixed_expenses_dao.dart';
import 'daos/transactions_dao.dart';

part 'app_database.g.dart';

/// Loại giao dịch / danh mục. Lưu DB dạng text: `income` | `expense`.
enum TxType { income, expense }

/// Nguồn giao dịch. Lưu DB dạng text:
/// `manual` | `icloud_csv` | `receipt_ocr` | `fixed_expense`.
enum TxSource {
  manual('manual'),
  icloudCsv('icloud_csv'),
  receiptOcr('receipt_ocr'),
  fixedExpense('fixed_expense');

  const TxSource(this.dbValue);
  final String dbValue;
}

/// Trạng thái một khoản chi cố định trong một tháng gốc. Lưu DB dạng text:
/// `paid` (đã trả, có giao dịch Chi) | `unpaid` (đã chọn "Chưa trả") |
/// `waived` (không cần trả nữa). Chưa có dòng nào = chưa xử lý.
enum FixedEntryStatus { paid, unpaid, waived }

/// Trạng thái một phiên sync. Lưu DB: `success` | `partial` | `failed`.
enum SyncStatus { success, partial, failed }

class TxSourceConverter extends TypeConverter<TxSource, String> {
  const TxSourceConverter();

  @override
  TxSource fromSql(String fromDb) =>
      TxSource.values.firstWhere((s) => s.dbValue == fromDb);

  @override
  String toSql(TxSource value) => value.dbValue;
}

@DataClassName('CategoryRow')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();

  /// `name.trim().toLowerCase()` — khóa so khớp khi sync CSV (bất biến I4).
  TextColumn get normalizedName => text()();
  TextColumn get type => textEnum<TxType>()();
  IntColumn get colorHex => integer()();
  TextColumn get iconName => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {normalizedName, type},
  ];
}

@DataClassName('SyncBatchRow')
class SyncBatches extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get syncedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get totalRows => integer().withDefault(const Constant(0))();
  IntColumn get importedRows => integer().withDefault(const Constant(0))();
  TextColumn get status => textEnum<SyncStatus>()();
  TextColumn get errorLog => text().nullable()();
}

@DataClassName('TransactionRow')
@TableIndex.sql(
  'CREATE INDEX idx_transactions_date ON transactions (transaction_date DESC)',
)
@TableIndex(name: 'idx_transactions_ym_type', columns: {#yearMonth, #type})
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Ngày thực tế phát sinh (hỗ trợ backdate). Mọi báo cáo tính theo cột này.
  DateTimeColumn get transactionDate => dateTime()();

  /// `YYYY-MM`, do [TransactionsDao] tự tính từ `transactionDate`.
  TextColumn get yearMonth => text()();
  TextColumn get type => textEnum<TxType>()();
  IntColumn get categoryId => integer().references(Categories, #id)();

  /// VNĐ, INTEGER — TUYỆT ĐỐI KHÔNG dùng Real (bất biến I1).
  IntColumn get amount => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  BoolColumn get isNotable => boolean().withDefault(const Constant(false))();
  TextColumn get source => text().map(const TxSourceConverter())();
  IntColumn get syncBatchId =>
      integer().nullable().references(SyncBatches, #id)();

  // Dự phòng cho giai đoạn 2 (OCR hóa đơn).
  TextColumn get merchantName => text().nullable()();
  TextColumn get receiptImagePath => text().nullable()();
  TextColumn get externalRef => text().nullable()();

  /// Thời điểm bản ghi được lưu vào DB (KHÔNG dùng cho báo cáo).
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Khoản chi cố định hàng tháng (khoản mẫu): nhập một lần, mỗi tháng tick đã trả.
@DataClassName('FixedExpenseRow')
class FixedExpenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get categoryId => integer().references(Categories, #id)();

  /// VNĐ, INTEGER — TUYỆT ĐỐI KHÔNG dùng Real (bất biến I1).
  IntColumn get amount => integer()();

  /// `YYYY-MM` tháng đầu tiên áp dụng (mặc định là tháng tạo).
  TextColumn get startYearMonth => text()();

  /// `YYYY-MM` tháng cuối còn áp dụng; `null` là đang dùng.
  TextColumn get endYearMonth => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Trạng thái của một khoản trong một tháng gốc. Một khoản chỉ có tối đa một
/// dòng cho mỗi tháng gốc.
@DataClassName('FixedExpenseEntryRow')
class FixedExpenseEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get fixedExpenseId =>
      integer().references(FixedExpenses, #id, onDelete: KeyAction.cascade)();

  /// `YYYY-MM` tháng gốc của khoản.
  TextColumn get yearMonth => text()();
  TextColumn get status => textEnum<FixedEntryStatus>()();

  /// `YYYY-MM` tháng xác nhận đã trả hoặc không cần trả; `null` khi `unpaid`.
  TextColumn get resolvedYearMonth => text().nullable()();

  /// Giao dịch Chi đã tạo khi `paid`. Xóa giao dịch thì dòng này tự xóa theo,
  /// khoản quay về trạng thái chưa xử lý.
  IntColumn get transactionId => integer().nullable().references(
    Transactions,
    #id,
    onDelete: KeyAction.cascade,
  )();

  @override
  List<Set<Column>> get uniqueKeys => [
    {fixedExpenseId, yearMonth},
  ];
}

@DriftDatabase(
  tables: [
    Categories,
    Transactions,
    SyncBatches,
    FixedExpenses,
    FixedExpenseEntries,
  ],
  daos: [CategoriesDao, TransactionsDao, FixedExpensesDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// DB thật: file `m0n3y.sqlite` trong thư mục dữ liệu ứng dụng của user.
  factory AppDatabase.persistent() => AppDatabase(_openConnection());

  /// DB trong RAM, dùng cho test.
  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedDefaultCategories();
    },
    onUpgrade: (m, from, to) async {
      // v1 → v2: thêm chi tiêu cố định. Không đụng bảng/dữ liệu cũ.
      if (from < 2) {
        await m.createTable(fixedExpenses);
        await m.createTable(fixedExpenseEntries);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _seedDefaultCategories() async {
    final now = DateTime.now();
    Future<void> seed(List<DefaultCategory> items, TxType type) async {
      for (final c in items) {
        await into(categories).insert(
          CategoriesCompanion.insert(
            name: c.name,
            normalizedName: CategoriesDao.normalize(c.name),
            type: type,
            colorHex: c.colorHex,
            iconName: c.iconName,
            isDefault: const Value(true),
            createdAt: Value(now),
          ),
        );
      }
    }

    await seed(defaultExpenseCategories, TxType.expense);
    await seed(defaultIncomeCategories, TxType.income);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, 'm0n3y.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
