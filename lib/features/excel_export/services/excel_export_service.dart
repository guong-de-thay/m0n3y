import 'dart:io';

import 'package:excel/excel.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/year_month.dart';
import '../../../data/database/app_database.dart';
import '../../../data/models/transaction_models.dart';

/// Lỗi báo thẳng cho người dùng bằng tiếng Việt.
class ExportException implements Exception {
  const ExportException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Xuất giao dịch ra `.xlsx`, mỗi tháng một Sheet tên `MM-YYYY`.
///
/// Gom nhóm theo `transaction_date` (I3), không theo `created_at`. Số tiền
/// ghi dạng số nguyên (I1) để Excel `SUM` được ngay.
class ExcelExportService {
  const ExcelExportService();

  static const headers = [
    'STT',
    'Ngày',
    'Loại',
    'Danh mục',
    'Số tiền (VNĐ)',
    'Ghi chú',
    'Đáng chú ý',
  ];

  /// Bố cục Sheet (chỉ số dòng/cột tính từ 0): dòng 1 tiêu đề, dòng 2 tổng kết,
  /// dòng 4 tiêu đề bảng, dòng 5 trở đi là dữ liệu.
  static const _titleRow = 0;
  static const _summaryRow = 1;
  static const _headerRow = 3;
  static const _firstDataRow = 4;

  /// Độ rộng từng cột theo thứ tự [headers]. Cột Ngày/Loại/Số tiền đủ chỗ cho
  /// số tiền dài (kể cả số âm ở ô Chênh lệch) mà không bị `####`.
  static const _columnWidths = <double>[7, 14, 14, 22, 18, 40, 14];

  static final _dateFormat = DateFormat('dd/MM/yyyy');

  static final _boldStyle = CellStyle(bold: true);
  static final _headerStyle = CellStyle(
    bold: true,
    horizontalAlign: HorizontalAlign.Center,
    backgroundColorHex: ExcelColor.fromHexString('#DDEBF7'),
  );
  static final _labelStyle = CellStyle(
    bold: true,
    horizontalAlign: HorizontalAlign.Right,
  );

  /// `#,##0`: Excel tự đổi dấu phân cách theo vùng của máy (1.250.000 ở máy
  /// tiếng Việt) mà ô vẫn là số.
  static final _moneyStyle = CellStyle(numberFormat: NumFormat.standard_3);

  /// Chống CSV/Excel Formula Injection: chuỗi bắt đầu bằng `= + - @ \t \r`
  /// được thêm `'` ở đầu.
  static String sanitize(String value) {
    if (value.isEmpty) return value;
    const triggers = ['=', '+', '-', '@', '\t', '\r'];
    return triggers.contains(value[0]) ? "'$value" : value;
  }

  /// Tên Sheet `MM-YYYY` từ `year_month` dạng `YYYY-MM`.
  static String sheetNameOf(DateTime date) {
    final ym = yearMonthOf(date); // YYYY-MM
    return '${ym.substring(5)}-${ym.substring(0, 4)}';
  }

  /// Dựng nội dung file. Danh sách rỗng → ném [ExportException].
  List<int> build(List<TransactionWithCategory> items) {
    if (items.isEmpty) {
      throw const ExportException('Chưa có giao dịch nào để xuất.');
    }

    final sorted = [...items]
      ..sort((a, b) {
        final c = a.transaction.transactionDate.compareTo(
          b.transaction.transactionDate,
        );
        return c != 0 ? c : a.transaction.id.compareTo(b.transaction.id);
      });

    // Map giữ thứ tự chèn nên các Sheet đi từ tháng cũ đến tháng mới.
    final byMonth = <String, List<TransactionWithCategory>>{};
    for (final t in sorted) {
      byMonth
          .putIfAbsent(sheetNameOf(t.transaction.transactionDate), () => [])
          .add(t);
    }

    final excel = Excel.createExcel();

    for (final entry in byMonth.entries) {
      final name = entry.key;
      final list = entry.value;
      final sheet = excel[name];

      var income = 0;
      var expense = 0;
      for (final t in list) {
        if (t.transaction.type == TxType.income) {
          income += t.transaction.amount;
        } else {
          expense += t.transaction.amount;
        }
      }

      for (var c = 0; c < _columnWidths.length; c++) {
        sheet.setColumnWidth(c, _columnWidths[c]);
      }

      _put(
        sheet,
        0,
        _titleRow,
        TextCellValue('BÁO CÁO THU CHI THÁNG ${name.replaceFirst('-', '/')}'),
        _boldStyle,
      );

      // Dòng 2: mỗi nhãn một ô, mỗi số một ô (số nguyên thật, I1) để người
      // dùng tham chiếu/SUM được thay vì một chuỗi dài dồn trong một ô.
      _putSummary(sheet, 1, 'Tổng Thu', income);
      _putSummary(sheet, 3, 'Tổng Chi', expense);
      _putSummary(sheet, 5, 'Chênh lệch (Dư)', income - expense);

      for (var c = 0; c < headers.length; c++) {
        _put(sheet, c, _headerRow, TextCellValue(headers[c]), _headerStyle);
      }

      for (var i = 0; i < list.length; i++) {
        final t = list[i];
        final tx = t.transaction;
        final row = _firstDataRow + i;
        _put(sheet, 0, row, IntCellValue(i + 1));
        _put(
          sheet,
          1,
          row,
          TextCellValue(_dateFormat.format(tx.transactionDate)),
        );
        _put(
          sheet,
          2,
          row,
          TextCellValue(tx.type == TxType.income ? 'Thu' : 'Chi'),
        );
        _put(sheet, 3, row, TextCellValue(sanitize(t.category.name)));
        _put(sheet, 4, row, IntCellValue(tx.amount), _moneyStyle);
        _put(sheet, 5, row, TextCellValue(sanitize(tx.note)));
        _put(sheet, 6, row, TextCellValue(tx.isNotable ? '*' : ''));
      }
    }

    // Xóa Sheet mặc định nếu thừa (không trùng tên tháng nào).
    final defaultName = excel.getDefaultSheet();
    if (defaultName != null && !byMonth.containsKey(defaultName)) {
      excel.delete(defaultName);
    }

    final bytes = excel.encode();
    if (bytes == null) {
      throw const ExportException('Không tạo được nội dung file Excel.');
    }
    return bytes;
  }

  /// Ghi ra [path]. Bắt lỗi file đang mở/bị khóa thay vì để app crash.
  Future<void> exportToFile(
    List<TransactionWithCategory> items,
    String path,
  ) async {
    final bytes = build(items);
    try {
      await File(path).writeAsBytes(bytes, flush: true);
    } on FileSystemException {
      throw const ExportException(
        'Không ghi được file Excel. File có thể đang được mở trong Excel '
        'hoặc thư mục không cho phép ghi, hãy đóng file rồi thử lại.',
      );
    }
  }

  static void _put(
    Sheet sheet,
    int column,
    int row,
    CellValue value, [
    CellStyle? style,
  ]) {
    final cell = sheet.cell(
      CellIndex.indexByColumnRow(columnIndex: column, rowIndex: row),
    );
    cell.value = value;
    if (style != null) cell.cellStyle = style;
  }

  /// Nhãn ở cột [labelColumn], số ở cột kế bên, cùng dòng tổng kết.
  static void _putSummary(
    Sheet sheet,
    int labelColumn,
    String label,
    int amount,
  ) {
    _put(sheet, labelColumn, _summaryRow, TextCellValue(label), _labelStyle);
    _put(
      sheet,
      labelColumn + 1,
      _summaryRow,
      IntCellValue(amount),
      _moneyStyle,
    );
  }
}
