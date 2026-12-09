import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m0n3y/app.dart';
import 'package:m0n3y/data/database/app_database.dart';
import 'package:m0n3y/data/models/transaction_models.dart';
import 'package:m0n3y/data/providers/data_providers.dart';
import 'package:m0n3y/features/dashboard/providers/dashboard_provider.dart';
import 'package:m0n3y/features/excel_export/providers/export_controller.dart';
import 'package:m0n3y/features/icloud_sync/providers/sync_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Kiểm tra `M0n3yApp` đã nối nút Sync/Xuất Excel trên `TopActionBar` với
/// controller và SnackBar phản hồi (không còn "Sắp có").
void main() {
  late AppDatabase db;
  late ProviderContainer container;
  late Directory dir;
  String? pickPath;
  var saveCalls = 0;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    db = AppDatabase.inMemory();
    dir = await Directory.systemTemp.createTemp('m0n3y_wiring');
    pickPath = null;
    saveCalls = 0;
    container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appDatabaseProvider.overrideWithValue(db),
        dashboardTodayProvider.overrideWithValue(DateTime(2026, 11, 15)),
        pickCsvDialogProvider.overrideWithValue(() async => pickPath),
        saveFileDialogProvider.overrideWithValue((
          String name,
          Uint8List bytes,
        ) async {
          saveCalls++;
          return true;
        }),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
    await dir.delete(recursive: true);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const M0n3yApp()),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.pumpAndSettle();
  }

  /// Chờ việc async thật (file, DB) xong và SnackBar xuất hiện.
  Future<void> waitForSnackBar(WidgetTester tester) async {
    for (var i = 0; i < 50; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 40)),
      );
      await tester.pump();
      if (find.byType(SnackBar).evaluate().isNotEmpty) return;
    }
  }

  String writeCsv(String body) {
    final f = File('${dir.path}/pending.csv')
      ..writeAsStringSync('Ngày,Loại,Danh mục,Số tiền,Ghi chú\n$body');
    return f.path;
  }

  testWidgets('bấm Sync iCloud CSV: nhập dòng và báo kết quả', (tester) async {
    pickPath = writeCsv('13/11/2026,Chi,Ăn uống,65000,Phở\n');
    await pumpApp(tester);

    await tester.tap(find.text('Sync iCloud CSV'));
    await waitForSnackBar(tester);

    expect(find.text('Đã nhập 1/1 dòng'), findsOneWidget);
    expect(find.text('Sắp có'), findsNothing);
  });

  testWidgets('sync có dòng lỗi: "Xem chi tiết" mở được hộp thoại', (
    tester,
  ) async {
    pickPath = writeCsv(
      '13/11/2026,Chi,Ăn uống,65000,Phở\n'
      '14/11/2026,Chi,Ăn uống,abc,Sai tiền\n',
    );
    await pumpApp(tester);

    await tester.tap(find.text('Sync iCloud CSV'));
    await waitForSnackBar(tester);
    // Chờ SnackBar trượt vào hết màn hình rồi mới bấm được nút hành động.
    await tester.pump(const Duration(milliseconds: 750));

    await tester.tap(find.text('Xem chi tiết'));
    await tester.pumpAndSettle();

    expect(find.text('1 dòng chưa nhập được'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('bấm Xuất Excel: lưu file và báo tên file, số Sheet', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final repo = container.read(transactionRepositoryProvider);
      await repo.add(
        NewTransaction(
          transactionDate: DateTime(2026, 11, 3),
          type: TxType.expense,
          categoryId: await repo.getOrCreateCategory('Ăn uống', TxType.expense),
          amount: 1000,
        ),
      );
    });
    await pumpApp(tester);

    await tester.tap(find.text('Xuất Excel'));
    await waitForSnackBar(tester);

    expect(saveCalls, 1);
    expect(find.textContaining('1 Sheet theo tháng'), findsOneWidget);
    expect(find.text('Sắp có'), findsNothing);
  });
}
