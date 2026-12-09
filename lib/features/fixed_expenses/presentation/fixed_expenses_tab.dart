import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/year_month.dart';
import '../../../data/models/fixed_expense_models.dart';
import '../../dashboard/providers/dashboard_provider.dart';
import '../domain/fixed_expense_month_view.dart';
import '../providers/fixed_expenses_provider.dart';
import 'widgets/fixed_expense_form_dialog.dart';

/// Tab "Chi tiêu cố định" của Dashboard: các khoản của tháng đang xem, mục
/// "Chuyển từ tháng trước" cho khoản chưa xử lý, tick đã trả. Mọi số liệu đi
/// qua Stream của Drift nên tự cập nhật (I5).
class FixedExpensesTab extends ConsumerWidget {
  const FixedExpensesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ym = ref.watch(dashboardYearMonthProvider);
    final view = ref.watch(fixedExpensesMonthViewProvider(ym));

    return view.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => Center(
        child: Text(
          'Không tải được danh sách khoản chi cố định.',
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
      data: (data) => _TabContent(view: data),
    );
  }
}

// ------------------------------------------------------------------ Hành động

SnackBar _snack(String text) => SnackBar(
  content: Text(text),
  duration: const Duration(seconds: 6),
  backgroundColor: const Color(0xFFB3261E),
);

/// Chạy một thao tác ghi; lỗi nghiệp vụ hiện đúng thông điệp tiếng Việt, lỗi
/// lạ chỉ báo chung, app không crash.
Future<void> _run(BuildContext context, Future<void> Function() action) async {
  try {
    await action();
  } on FixedExpenseException catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(_snack(e.message));
  } catch (_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        _snack('Không thực hiện được thao tác. Vui lòng thử lại.'),
      );
  }
}

/// Ngày mặc định trong hộp thoại hỏi ngày: cuối tháng đang xem, kẹp trong
/// khoảng [mùng 1 tháng gốc, hôm nay].
DateTime _defaultPayDate(String viewYm, DateTime today, String originYm) {
  final lastOfView = DateTime(
    firstDayOfYearMonth(viewYm).year,
    firstDayOfYearMonth(viewYm).month + 1,
    0,
  );
  var d = lastOfView.isAfter(today) ? today : lastOfView;
  final first = firstDayOfYearMonth(originYm);
  if (d.isBefore(first)) d = first;
  return d;
}

/// "Đã trả": ở tháng hiện tại lấy hôm nay, không hỏi; ở tháng khác hỏi ngày
/// thanh toán (không trước mùng 1 tháng gốc, không sau hôm nay).
Future<void> _pay(
  BuildContext context,
  WidgetRef ref,
  FixedExpenseItem item,
  String viewYm,
) async {
  final today = ref.read(dashboardTodayProvider);
  DateTime? date;
  if (viewYm == yearMonthOf(today)) {
    date = today;
  } else {
    date = await showDatePicker(
      context: context,
      initialDate: _defaultPayDate(viewYm, today, item.originYearMonth),
      firstDate: firstDayOfYearMonth(item.originYearMonth),
      lastDate: today,
      helpText: 'Bạn thanh toán vào ngày nào?',
    );
    if (date == null) return;
  }
  if (!context.mounted) return;
  final paidDate = date;
  await _run(
    context,
    () => ref.read(fixedExpenseActionsProvider).markPaid(item, paidDate),
  );
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Hủy'),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(
                  backgroundColor: Theme.of(dialogContext).colorScheme.error,
                  foregroundColor: Theme.of(dialogContext).colorScheme.onError,
                )
              : null,
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}

Future<void> _undo(
  BuildContext context,
  WidgetRef ref,
  FixedExpenseItem item,
) async {
  if (item.status == FixedItemStatus.paid) {
    final ok = await _confirm(
      context,
      title: 'Bỏ đánh dấu đã trả?',
      message:
          'Giao dịch chi ${formatVnd(item.amount)} "${item.name}" đã ghi khi '
          'bạn tick sẽ bị xóa, và số dư thực được cộng lại.',
      confirmLabel: 'Bỏ đánh dấu',
      destructive: true,
    );
    if (!ok || !context.mounted) return;
  }
  await _run(context, () => ref.read(fixedExpenseActionsProvider).undo(item));
}

// ---------------------------------------------------------------- Nội dung

class _TabContent extends ConsumerWidget {
  const _TabContent({required this.view});

  final FixedExpensesMonthView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final today = ref.watch(dashboardTodayProvider);
    final currentYm = yearMonthOf(today);
    final startYm = view.yearMonth.compareTo(currentYm) > 0
        ? view.yearMonth
        : currentYm;
    final monthLabel = formatMonthLabel(view.yearMonth);

    return ListView(
      padding: const EdgeInsets.only(top: 16, bottom: 24),
      children: [
        _SummaryCard(view: view, monthLabel: monthLabel),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            key: const ValueKey('fixed_add_button'),
            onPressed: () =>
                showFixedExpenseFormDialog(context, startYearMonth: startYm),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Thêm khoản cố định'),
          ),
        ),
        if (view.carried.isNotEmpty) ...[
          const SizedBox(height: 24),
          _SectionTitle(
            'Chuyển từ tháng trước',
            subtitle: view.pendingCount > 0
                ? '${view.pendingCount} khoản đang chờ bạn xác nhận'
                : null,
          ),
          for (final item in view.carried)
            item.status == FixedItemStatus.pending
                ? _PendingCard(item: item, viewYm: view.yearMonth)
                : _ItemTile(item: item, viewYm: view.yearMonth, carried: true),
        ],
        const SizedBox(height: 24),
        _SectionTitle('Tháng $monthLabel'),
        if (view.own.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Chưa có khoản chi cố định nào áp dụng cho tháng $monthLabel. '
              'Bấm "Thêm khoản cố định" để nhập các khoản bạn phải trả hàng tháng.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          for (final item in view.own)
            _ItemTile(item: item, viewYm: view.yearMonth, carried: false),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(width: 12),
            Text(
              subtitle!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.notable,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.view, required this.monthLabel});

  final FixedExpensesMonthView view;
  final String monthLabel;

  @override
  Widget build(BuildContext context) {
    Widget cell(String label, String value, {Color? color, Key? key}) {
      final theme = Theme.of(context);
      return Expanded(
        child: Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            cell('Tổng khoản tháng $monthLabel', formatVnd(view.ownTotal)),
            cell(
              'Đã trả',
              formatVnd(view.ownPaid),
              color: AppColors.income,
              key: const ValueKey('fixed_summary_paid'),
            ),
            cell(
              'Còn phải trả',
              formatVnd(view.owed),
              color: view.owed > 0 ? AppColors.expense : AppColors.income,
              key: const ValueKey('fixed_summary_owed'),
            ),
          ],
        ),
      ),
    );
  }
}

String _statusText(FixedExpenseItem item, {required bool carried}) {
  final resolved = item.resolvedYearMonth;
  final origin = formatMonthLabel(item.originYearMonth);
  final prefix = carried ? 'Từ tháng $origin · ' : '';
  switch (item.status) {
    case FixedItemStatus.open:
      return '${prefix}Chưa thanh toán';
    case FixedItemStatus.pending:
      return '${prefix}Chờ bạn xác nhận';
    case FixedItemStatus.unpaid:
      return carried
          ? '${prefix}Chưa trả'
          : 'Chưa trả (chuyển từ tháng $origin)';
    case FixedItemStatus.paid:
      if (resolved == null || (!carried && resolved == item.originYearMonth)) {
        return '$prefixĐã thanh toán';
      }
      return '$prefixĐã xử lý ở tháng ${formatMonthLabel(resolved)}';
    case FixedItemStatus.waived:
      return resolved == null
          ? '${prefix}Không cần trả'
          : '${prefix}Không cần trả (đã xử lý ở tháng '
                '${formatMonthLabel(resolved)})';
  }
}

/// Một dòng khoản: ô tick, tên, danh mục, trạng thái, số tiền, menu.
class _ItemTile extends ConsumerWidget {
  const _ItemTile({
    required this.item,
    required this.viewYm,
    required this.carried,
  });

  final FixedExpenseItem item;
  final String viewYm;
  final bool carried;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final today = ref.watch(dashboardTodayProvider);
    // Không thể trả tiền vào tương lai: khoản của tháng chưa tới bị khóa tick.
    final locked =
        !carried &&
        viewYm.compareTo(yearMonthOf(today)) > 0 &&
        !item.isResolved;
    final paid = item.status == FixedItemStatus.paid;
    final waived = item.status == FixedItemStatus.waived;
    final resolved = item.isResolved;
    final textColor = resolved ? theme.colorScheme.onSurfaceVariant : null;

    final Widget leading = waived
        ? Icon(Icons.block, color: theme.colorScheme.onSurfaceVariant)
        : Tooltip(
            message: locked
                ? 'Chưa đến tháng này nên chưa thể ghi thanh toán.'
                : '',
            child: Checkbox(
              key: ValueKey(
                'fixed_check_${item.fixedExpenseId}_${item.originYearMonth}',
              ),
              value: paid,
              onChanged: locked
                  ? null
                  : (v) => v == true
                        ? _pay(context, ref, item, viewYm)
                        : _undo(context, ref, item),
            ),
          );

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: leading,
        title: Text(
          item.name,
          style: TextStyle(
            color: textColor,
            decoration: paid ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          '${item.expense.category.name} · ${_statusText(item, carried: carried)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (carried && item.status == FixedItemStatus.unpaid)
              TextButton(
                onPressed: () => _run(
                  context,
                  () => ref.read(fixedExpenseActionsProvider).markWaived(item),
                ),
                child: const Text('Không cần trả nữa'),
              ),
            if (waived)
              TextButton(
                onPressed: () => _undo(context, ref, item),
                child: const Text('Hoàn tác'),
              ),
            const SizedBox(width: 8),
            Text(
              formatVnd(item.amount),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
            if (!carried) _ItemMenu(item: item, viewYm: viewYm),
          ],
        ),
      ),
    );
  }
}

enum _MenuAction { edit, stop, delete }

class _ItemMenu extends ConsumerWidget {
  const _ItemMenu({required this.item, required this.viewYm});

  final FixedExpenseItem item;
  final String viewYm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<_MenuAction>(
      key: ValueKey('fixed_menu_${item.fixedExpenseId}'),
      tooltip: 'Tùy chọn',
      onSelected: (action) async {
        final actions = ref.read(fixedExpenseActionsProvider);
        switch (action) {
          case _MenuAction.edit:
            await showFixedExpenseFormDialog(
              context,
              startYearMonth: item.expense.expense.startYearMonth,
              initial: item.expense,
            );
          case _MenuAction.stop:
            final ok = await _confirm(
              context,
              title: 'Ngừng áp dụng khoản này?',
              message:
                  '"${item.name}" sẽ không còn xuất hiện từ tháng '
                  '${formatMonthLabel(viewYm)} trở đi. Các tháng trước và '
                  'giao dịch đã trả được giữ nguyên.',
              confirmLabel: 'Ngừng áp dụng',
            );
            if (!ok || !context.mounted) return;
            await _run(
              context,
              () => actions.stopFrom(item.fixedExpenseId, viewYm),
            );
          case _MenuAction.delete:
            final ok = await _confirm(
              context,
              title: 'Xóa khoản chi cố định?',
              message:
                  'Xóa "${item.name}" cùng trạng thái các tháng. Các giao dịch '
                  'đã trả vẫn được giữ trong lịch sử.',
              confirmLabel: 'Xóa',
              destructive: true,
            );
            if (!ok || !context.mounted) return;
            await _run(context, () => actions.delete(item.fixedExpenseId));
        }
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: _MenuAction.edit, child: Text('Sửa')),
        PopupMenuItem(
          value: _MenuAction.stop,
          child: Text('Ngừng áp dụng từ tháng này'),
        ),
        PopupMenuItem(value: _MenuAction.delete, child: Text('Xóa khoản')),
      ],
    );
  }
}

/// Khoản của tháng trước chưa được xác nhận: hỏi "Bạn đã trả chưa?".
class _PendingCard extends ConsumerWidget {
  const _PendingCard({required this.item, required this.viewYm});

  final FixedExpenseItem item;
  final String viewYm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final actions = ref.read(fixedExpenseActionsProvider);
    return Card(
      key: ValueKey(
        'fixed_pending_${item.fixedExpenseId}_${item.originYearMonth}',
      ),
      margin: const EdgeInsets.only(bottom: 8),
      color: AppColors.notable.withValues(alpha: 0.10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.help_outline, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${item.name} · từ tháng ${formatMonthLabel(item.originYearMonth)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  formatVnd(item.amount),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Bạn đã trả chưa?', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton(
                  onPressed: () => _pay(context, ref, item, viewYm),
                  child: const Text('Đã trả'),
                ),
                OutlinedButton(
                  onPressed: () =>
                      _run(context, () => actions.markUnpaid(item)),
                  child: const Text('Chưa trả'),
                ),
                TextButton(
                  onPressed: () =>
                      _run(context, () => actions.markWaived(item)),
                  child: const Text('Không cần trả nữa'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
