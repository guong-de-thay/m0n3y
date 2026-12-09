import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'core/widgets/desktop_shell.dart';
import 'features/calendar_view/presentation/calendar_screen.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'features/excel_export/presentation/export_feedback.dart';
import 'features/excel_export/providers/export_controller.dart';
import 'features/icloud_sync/presentation/sync_feedback.dart';
import 'features/icloud_sync/providers/sync_controller.dart';
import 'features/transactions/presentation/transactions_screen.dart';

/// Khung ứng dụng chính: `AppTheme` và các màn hình gắn vào `DesktopShell`,
/// nút Sync/Xuất Excel nối với controller tương ứng.
class M0n3yApp extends ConsumerWidget {
  const M0n3yApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'm0n3y',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Listener đặt trong `home` (không dùng `builder`): cần nằm dưới
      // MaterialApp để có ScaffoldMessenger, và dưới Navigator để mở được
      // hộp thoại "Xem chi tiết" của SnackBar sync.
      home: SyncFeedbackListener(
        child: ExportFeedbackListener(
          child: DesktopShell(
            dashboard: const DashboardScreen(),
            calendar: const CalendarScreen(),
            transactions: const TransactionsScreen(),
            onSyncCsv: () => ref.read(syncControllerProvider.notifier).sync(),
            onExportExcel: () =>
                ref.read(exportControllerProvider.notifier).export(),
          ),
        ),
      ),
    );
  }
}
