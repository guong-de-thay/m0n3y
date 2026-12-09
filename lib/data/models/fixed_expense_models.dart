import '../database/app_database.dart';

/// Lỗi nghiệp vụ của chi tiêu cố định, thông điệp là tiếng Việt thân thiện để
/// UI hiển thị thẳng cho người dùng.
class FixedExpenseException implements Exception {
  const FixedExpenseException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Một khoản chi cố định (khoản mẫu) kèm danh mục (kết quả join cho UI).
class FixedExpenseWithCategory {
  const FixedExpenseWithCategory(this.expense, this.category);

  final FixedExpenseRow expense;
  final CategoryRow category;
}
