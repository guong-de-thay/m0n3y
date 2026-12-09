import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../fixed_expenses/providers/fixed_expenses_provider.dart';
import '../../providers/dashboard_provider.dart';

/// 4 thẻ KPI: Số dư lũy kế, Còn phải trả (chi cố định), Thu tháng, Chi tháng
/// (VNĐ, int — I1). Hai thẻ đầu cùng cỡ và ngang hàng.
class BalanceKpiCards extends ConsumerWidget {
  const BalanceKpiCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monthLabel = formatMonthLabel(ref.watch(dashboardYearMonthProvider));
    final balance = ref.watch(dashboardBalanceProvider);
    final totals = ref.watch(dashboardMonthTotalsProvider);
    final theme = Theme.of(context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _KpiCard(
              key: const ValueKey('kpi_balance'),
              icon: Icons.account_balance_wallet_outlined,
              accent: theme.colorScheme.primary,
              title: 'Số dư',
              value: balance.whenData((v) => v),
              valueColor: (v) =>
                  v < 0 ? AppColors.expense : theme.colorScheme.onSurface,
              subtitle: (_) => 'Lũy kế đến hết tháng $monthLabel',
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(child: _OwedKpiCard(key: ValueKey('kpi_owed'))),
          const SizedBox(width: 16),
          Expanded(
            child: _KpiCard(
              key: const ValueKey('kpi_income'),
              icon: Icons.arrow_downward,
              accent: AppColors.income,
              title: 'Thu tháng $monthLabel',
              value: totals.whenData((t) => t.income),
              valueColor: (_) => AppColors.income,
              subtitle: (_) => 'Tổng các khoản thu trong tháng',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _KpiCard(
              key: const ValueKey('kpi_expense'),
              icon: Icons.arrow_upward,
              accent: AppColors.expense,
              title: 'Chi tháng $monthLabel',
              value: totals.whenData((t) => t.expense),
              valueColor: (_) => AppColors.expense,
              subtitle: (_) {
                final diff = totals.asData?.value.balance ?? 0;
                final sign = diff > 0 ? '+' : '';
                return 'Thu − Chi trong tháng: $sign${formatVnd(diff)}';
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Khung chung của một thẻ KPI: biểu tượng + tiêu đề, rồi nội dung.
class _KpiFrame extends StatelessWidget {
  const _KpiFrame({
    required this.icon,
    required this.accent,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

Widget _loadingValue() => const SizedBox(
  height: 32,
  child: Align(
    alignment: Alignment.centerLeft,
    child: SizedBox.square(
      dimension: 20,
      child: CircularProgressIndicator(strokeWidth: 2),
    ),
  ),
);

Widget _errorValue(BuildContext context) => Text(
  'Không tải được số liệu',
  style: TextStyle(color: Theme.of(context).colorScheme.error),
);

/// Số tiền to, in đậm, co lại vừa thẻ.
Widget _bigAmount(BuildContext context, int v, Color color) {
  final theme = Theme.of(context);
  return FittedBox(
    fit: BoxFit.scaleDown,
    alignment: Alignment.centerLeft,
    child: Text(
      formatVnd(v),
      style: theme.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: color,
      ),
    ),
  );
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    required this.value,
    required this.valueColor,
    required this.subtitle,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final AsyncValue<int> value;
  final Color Function(int value) valueColor;
  final String Function(int value) subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _KpiFrame(
      icon: icon,
      accent: accent,
      title: title,
      child: value.when(
        loading: _loadingValue,
        error: (_, _) => _errorValue(context),
        data: (v) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _bigAmount(context, v, valueColor(v)),
            const SizedBox(height: 4),
            Text(
              subtitle(v),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Thẻ "Còn phải trả": tổng các khoản chi cố định chưa trả của tháng đang xem
/// (số to), kèm số dư sau khi trừ (dòng phụ). Khi đã trả hết thì hiện chữ
/// "Đã thanh toán các khoản chi cố định".
class _OwedKpiCard extends ConsumerWidget {
  const _OwedKpiCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(fixedExpensesSummaryProvider);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return _KpiFrame(
      icon: Icons.event_repeat_outlined,
      accent: summary.asData?.value.allSettled ?? false
          ? AppColors.income
          : AppColors.notable,
      title: 'Còn phải trả',
      child: summary.when(
        loading: _loadingValue,
        error: (_, _) => _errorValue(context),
        data: (s) {
          if (s.isEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chưa thiết lập',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Thêm ở tab Chi tiêu cố định',
                  style: muted,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            );
          }
          if (s.allSettled) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle,
                  size: 22,
                  color: AppColors.income,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Đã thanh toán các khoản chi cố định',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.income,
                    ),
                  ),
                ),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _bigAmount(
                context,
                s.owed,
                s.owed > 0 ? AppColors.expense : theme.colorScheme.onSurface,
              ),
              const SizedBox(height: 4),
              Text(
                'Dư sau khi trừ: ${formatVnd(s.afterOwed)}',
                style: muted?.copyWith(
                  color: s.afterOwed < 0
                      ? AppColors.expense
                      : theme.colorScheme.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              if (s.pendingCount > 0) ...[
                const SizedBox(height: 2),
                Text(
                  '${s.pendingCount} khoản chờ bạn xác nhận',
                  style: muted?.copyWith(
                    color: AppColors.notable,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
