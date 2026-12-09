import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../data/database/app_database.dart';
import '../../../../data/models/fixed_expense_models.dart';
import '../../../../data/providers/data_providers.dart';
import '../../providers/fixed_expenses_provider.dart';

/// Hộp thoại thêm mới ([initial] là `null`) hoặc sửa một khoản chi cố định.
///
/// [startYearMonth] chỉ dùng khi thêm mới: tháng đầu tiên khoản được áp dụng.
Future<bool?> showFixedExpenseFormDialog(
  BuildContext context, {
  required String startYearMonth,
  FixedExpenseWithCategory? initial,
}) {
  return showDialog<bool>(
    context: context,
    builder: (_) => FixedExpenseFormDialog(
      startYearMonth: startYearMonth,
      initial: initial,
    ),
  );
}

class FixedExpenseFormDialog extends ConsumerStatefulWidget {
  const FixedExpenseFormDialog({
    super.key,
    required this.startYearMonth,
    this.initial,
  });

  final String startYearMonth;
  final FixedExpenseWithCategory? initial;

  @override
  ConsumerState<FixedExpenseFormDialog> createState() =>
      _FixedExpenseFormDialogState();
}

class _FixedExpenseFormDialogState
    extends ConsumerState<FixedExpenseFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  int? _categoryId;
  bool _isSaving = false;
  String? _submitError;

  bool get _isEditing => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final fe = widget.initial?.expense;
    _nameController = TextEditingController(text: fe?.name ?? '');
    _amountController = TextEditingController(
      text: fe == null ? '' : fe.amount.toString(),
    );
    _categoryId = fe?.categoryId;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  int? _resolveCategoryId(List<CategoryRow> categories) {
    if (categories.isEmpty) return null;
    if (_categoryId != null && categories.any((c) => c.id == _categoryId)) {
      return _categoryId;
    }
    return categories.first.id;
  }

  Future<void> _submit(List<CategoryRow> categories) async {
    setState(() => _submitError = null);
    if (!_formKey.currentState!.validate()) return;

    final categoryId = _resolveCategoryId(categories);
    if (categoryId == null) {
      setState(() => _submitError = 'Vui lòng chọn danh mục.');
      return;
    }
    final amount = int.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) {
      setState(() => _submitError = 'Số tiền phải lớn hơn 0.');
      return;
    }

    setState(() => _isSaving = true);
    try {
      final actions = ref.read(fixedExpenseActionsProvider);
      final name = _nameController.text.trim();
      if (_isEditing) {
        await actions.update(
          widget.initial!.expense.id,
          name: name,
          categoryId: categoryId,
          amount: amount,
        );
      } else {
        await actions.add(
          name: name,
          categoryId: categoryId,
          amount: amount,
          startYearMonth: widget.startYearMonth,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on FixedExpenseException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _submitError = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _submitError = 'Không thể lưu khoản chi cố định. Vui lòng thử lại.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categoriesAsync = ref.watch(categoriesProvider(TxType.expense));
    final categories = categoriesAsync.asData?.value ?? const <CategoryRow>[];
    final effectiveCategoryId = _resolveCategoryId(categories);

    return AlertDialog(
      title: Text(
        _isEditing ? 'Sửa khoản chi cố định' : 'Thêm khoản chi cố định',
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  key: const ValueKey('fixed_name_field'),
                  controller: _nameController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Tên khoản',
                    hintText: 'Ví dụ: Tiền nhà, Internet',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value?.trim().isEmpty ?? true)
                      ? 'Vui lòng nhập tên khoản.'
                      : null,
                ),
                const SizedBox(height: 16),
                if (categoriesAsync.isLoading)
                  const LinearProgressIndicator()
                else if (categoriesAsync.hasError)
                  Text(
                    'Không tải được danh sách danh mục.',
                    style: TextStyle(color: theme.colorScheme.error),
                  )
                else
                  InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Danh mục',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: effectiveCategoryId,
                        isExpanded: true,
                        items: [
                          for (final cat in categories)
                            DropdownMenuItem<int>(
                              value: cat.id,
                              child: Row(
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: Color(cat.colorHex),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(cat.name),
                                ],
                              ),
                            ),
                        ],
                        onChanged: _isSaving
                            ? null
                            : (value) => setState(() => _categoryId = value),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('fixed_amount_field'),
                  controller: _amountController,
                  enabled: !_isSaving,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Số tiền mỗi tháng (VNĐ)',
                    hintText: 'Ví dụ: 5000000',
                    suffixText: '₫',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final raw = value?.trim() ?? '';
                    if (raw.isEmpty) return 'Vui lòng nhập số tiền.';
                    final parsed = int.tryParse(raw);
                    if (parsed == null || parsed <= 0) {
                      return 'Số tiền phải là số nguyên dương lớn hơn 0.';
                    }
                    return null;
                  },
                ),
                if (!_isEditing) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Áp dụng từ tháng ${formatMonthLabel(widget.startYearMonth)}.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
                if (_submitError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _submitError!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Hủy'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : () => _submit(categories),
          child: Text(_isSaving ? 'Đang lưu...' : 'Lưu'),
        ),
      ],
    );
  }
}
