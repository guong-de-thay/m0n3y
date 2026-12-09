import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../providers/fixed_expenses_provider.dart';

/// Biểu ngữ nhắc cuối tháng: còn khoản chi cố định chưa tick khi tháng sắp hết.
/// Đặt bên dưới `DefaultTabController` của Dashboard; nút "Xem" chuyển sang tab
/// Chi tiêu cố định (tab số 2).
class FixedExpenseReminderBanner extends ConsumerWidget {
  const FixedExpenseReminderBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminder = ref.watch(fixedExpensesReminderProvider);
    if (reminder == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Container(
        key: const ValueKey('fixed_reminder_banner'),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.notable.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.notable.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            const Icon(Icons.notifications_active_outlined, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Còn ${reminder.count} khoản chi cố định chưa thanh toán '
                '(${formatVnd(reminder.amount)}) và tháng sắp kết thúc. '
                'Bạn đã thanh toán chưa?',
                style: theme.textTheme.bodyMedium,
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () => DefaultTabController.of(context).animateTo(1),
              child: const Text('Xem'),
            ),
          ],
        ),
      ),
    );
  }
}
