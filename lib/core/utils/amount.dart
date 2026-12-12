/// Quy tắc số tiền dùng chung cho form nhập tay và nhập CSV.
library;

import 'formatters.dart';

/// Mức trần một khoản: 1.000 tỷ VNĐ, chặn nhập nhầm và tràn số khi cộng dồn.
const maxAmount = 1000000000000;

/// `validator` cho ô số tiền: trả về thông báo lỗi, hoặc `null` nếu hợp lệ.
String? validateAmount(String? value) {
  final raw = value?.trim() ?? '';
  if (raw.isEmpty) return 'Vui lòng nhập số tiền.';
  // BigInt: chuỗi dài quá int 64-bit vẫn phải được báo là quá lớn.
  final parsed = BigInt.tryParse(raw);
  if (parsed == null || parsed <= BigInt.zero) {
    return 'Số tiền phải là số nguyên dương lớn hơn 0.';
  }
  if (parsed > BigInt.from(maxAmount)) {
    return 'Số tiền tối đa là ${formatVnd(maxAmount)}.';
  }
  return null;
}
