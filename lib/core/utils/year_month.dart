/// Chuỗi gom nhóm `YYYY-MM` tính từ `transaction_date` (bất biến I3).
String yearMonthOf(DateTime date) =>
    '${date.year}-${date.month.toString().padLeft(2, '0')}';

/// Chỉ giữ phần ngày (00:00 giờ địa phương) để lịch/bộ lọc so khớp đúng ngày.
DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

/// Ngày mùng 1 của tháng chứa [date].
DateTime firstDayOfMonth(DateTime date) => DateTime(date.year, date.month);

/// `YYYY-MM` hợp lệ (tháng 01-12).
bool isYearMonth(String value) =>
    RegExp(r'^\d{4}-(0[1-9]|1[0-2])$').hasMatch(value);

/// Ngày mùng 1 của tháng có dạng `YYYY-MM`. Sai định dạng → [ArgumentError].
DateTime firstDayOfYearMonth(String yearMonth) {
  if (!isYearMonth(yearMonth)) {
    throw ArgumentError.value(yearMonth, 'yearMonth', 'Phải có dạng YYYY-MM');
  }
  return DateTime(
    int.parse(yearMonth.substring(0, 4)),
    int.parse(yearMonth.substring(5, 7)),
  );
}

/// Ngày mùng 1 của tháng cách tháng chứa [date] đúng [months] tháng
/// (âm là lùi về trước; tự xử lý giáp năm).
DateTime addMonths(DateTime date, int months) =>
    DateTime(date.year, date.month + months);
