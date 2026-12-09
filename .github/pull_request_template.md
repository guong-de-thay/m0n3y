## 1. Mục tiêu PR

<!-- PR này làm việc gì? Liên kết tới mục liên quan trong IMPLEMENTATION_PLAN.md / REQUIREMENTS.md hoặc số Issue nếu có. -->

- **Người thực hiện**: <!-- Họ tên & vai trò (PO / Dev / Tester) -->
- **Phân hệ (`scope`)**: <!-- db | sync | excel | dashboard | calendar | transactions | core | docs -->

## 2. Tóm tắt thay đổi

- 
- 

## 3. Kiểm tra thực tế

<!-- PR giao diện: kèm ảnh chụp màn hình. PR logic / DB / Sync / Excel: dán kết quả chạy test hoặc ca kiểm thử đã chạy. -->

```text
# Dán kết quả chạy `flutter analyze` và `flutter test` tại đây
```

## 4. Checklist trước khi merge

- [ ] **Git**: đã kiểm tra `git log`, không có `Co-Authored-By` hay dấu vết công cụ AI, commit message đúng chuẩn Conventional Commits tiếng Việt.
- [ ] **Không có file rác**: không commit `build/`, `.dart_tool/`, `.env`, hoặc file `.sqlite` / `.db` cá nhân.
- [ ] **Chất lượng code**: `dart format`, `flutter analyze` (0 lỗi) và `flutter test` đều pass.
- [ ] **Dữ liệu & bảo mật**:
  - [ ] Số tiền lưu và tính bằng kiểu số nguyên (`int`), không dùng `double`/`float`.
  - [ ] Báo cáo, lịch và Sheet Excel tính theo `transaction_date`, không dùng `created_at`.
  - [ ] Đọc/ghi file có `try/catch` rõ ràng và chống Formula Injection khi xuất Excel.
- [ ] **Review chéo**: đã có ít nhất 1 thành viên khác trong nhóm đọc code và kiểm tra.
