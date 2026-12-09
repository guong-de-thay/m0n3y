import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/year_month.dart';
import '../../fixed_expenses/presentation/fixed_expenses_tab.dart';
import '../../fixed_expenses/presentation/widgets/fixed_expense_reminder_banner.dart';
import '../../icloud_sync/presentation/csv_path_dialog.dart';
import '../providers/dashboard_provider.dart';
import 'widgets/balance_kpi_cards.dart';
import 'widgets/cashflow_chart_card.dart';
import 'widgets/visual_notes_board.dart';

/// Màn hình Dashboard: bộ chọn tháng dùng chung và hai tab.
/// - Tổng quan: các thẻ KPI, biểu đồ cột Thu–Chi, PieChart cơ cấu chi và
///   Visual Notes.
/// - Chi tiêu cố định: các khoản phải trả hàng tháng, tick đã trả.
///
/// Mọi số liệu đi qua Stream (I5). Biểu ngữ nhắc cuối tháng nằm trên thanh tab
/// nên thấy được ở cả hai tab.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 2,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DashboardHeader(),
            FixedExpenseReminderBanner(),
            SizedBox(height: 8),
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                Tab(text: 'Tổng quan'),
                Tab(text: 'Chi tiêu cố định'),
              ],
            ),
            Expanded(
              child: TabBarView(children: [_OverviewTab(), FixedExpensesTab()]),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.only(top: 16, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BalanceKpiCards(),
          SizedBox(height: 16),
          SizedBox(
            height: 320,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 3, child: CashflowBarChartCard()),
                SizedBox(width: 16),
                Expanded(flex: 2, child: ExpenseBreakdownCard()),
              ],
            ),
          ),
          SizedBox(height: 16),
          VisualNotesBoard(),
        ],
      ),
    );
  }
}

class _DashboardHeader extends ConsumerWidget {
  const _DashboardHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final month = ref.watch(dashboardMonthProvider);
    final today = ref.watch(dashboardTodayProvider);
    final notifier = ref.read(dashboardMonthProvider.notifier);
    final isCurrentMonth = month == firstDayOfMonth(today);

    return Row(
      children: [
        IconButton(
          tooltip: 'Tháng trước',
          onPressed: notifier.previousMonth,
          icon: const Icon(Icons.chevron_left),
        ),
        SizedBox(
          width: 148,
          child: Text(
            'Tháng ${formatMonthLabel(yearMonthOf(month))}',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        IconButton(
          tooltip: 'Tháng sau',
          onPressed: notifier.nextMonth,
          icon: const Icon(Icons.chevron_right),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          onPressed: isCurrentMonth ? null : notifier.goToCurrentMonth,
          child: const Text('Tháng này'),
        ),
        const Spacer(),
        OutlinedButton.icon(
          onPressed: () => showCsvPathDialog(context),
          icon: const Icon(Icons.settings_outlined, size: 18),
          label: const Text('Cấu hình file CSV'),
        ),
      ],
    );
  }
}
