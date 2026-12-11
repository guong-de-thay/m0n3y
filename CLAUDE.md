# CLAUDE.md — Quy tắc cho AI Agent khi làm việc trong dự án `m0n3y`

Ứng dụng quản lý thu chi cá nhân, Flutter Windows Desktop, offline-first.
Đặc tả đầy đủ: `IMPLEMENTATION_PLAN.md`. Quy chế nhóm: `REQUIREMENTS.md`.

## 1. Kiến trúc & phân tầng (một chiều)

```
SQLite (Drift) → DAO → Repository → Riverpod (StreamProvider / AsyncNotifier) → Widget
```

- `lib/data/` — Drift tables, DAO, repository. **Chỉ nơi này được đụng DB.**
- `lib/features/<tên>/{domain,providers,presentation,services}/` — theo feature.
- `lib/core/` — dùng chung: constants, theme, utils, widgets.
- `presentation` chỉ gọi `providers`; `providers` gọi `repositories/services`.
- **Tuyệt đối không** viết SQL / gọi DAO / `AppDatabase` trực tiếp trong Widget.
- Không dùng `setState` cho dữ liệu toàn cục; dùng Riverpod. Danh sách/tổng hợp
  phải đi qua `Stream` của Drift (`watch`) để UI tự cập nhật (I5).
- Mọi truy vấn dùng Drift type-safe API, **không nối chuỗi SQL**.
- Không hard-code đường dẫn của một máy cụ thể (ví dụ `C:\Users\...`).

## 2. Bất biến dữ liệu (không được vi phạm)

| # | Bất biến |
|---|---|
| I1 | Tiền là `int` (VNĐ) ở DB, Model và mọi phép cộng/trừ. Cấm `double`/`float`. |
| I2 | Chỉ xóa dòng trong `pending_transactions.csv` **sau khi** `COMMIT` DB thành công. Dòng lỗi phải được giữ lại. |
| I3 | Mọi báo cáo (Dashboard, Calendar, tên Sheet Excel `MM-YYYY`) tính theo `transaction_date`, **không** theo `created_at` / `DateTime.now()`. |
| I4 | Danh mục khớp qua `normalized_name = name.trim().toLowerCase()` + `type`; không tạo trùng. |
| I5 | UI tự cập nhật sau sync / thêm / sửa / xóa, không cần khởi động lại. |

Quy ước khác:
- Ngày hiển thị, đọc CSV, xuất Excel: `dd/MM/yyyy` (parse fallback `yyyy-MM-dd`).
- `year_month` (`YYYY-MM`) do `TransactionsDao` tự tính; **không** tự điền ở nơi khác.
- Hiển thị tiền: `1.250.000 ₫`.

## 3. Bảo mật

- Chuỗi `Note`/`Category` khi ghi Excel/CSV bắt đầu bằng `= + - @ \t \r` → thêm `'` ở đầu.
- Giới hạn kích thước file CSV trước khi đọc; bắt lỗi file bị khóa / sai UTF-8 và
  báo bằng tiếng Việt thân thiện, không để app crash.

## 4. Lệnh kiểm tra (chạy trước mỗi PR)

```powershell
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
# Sau khi sửa bảng Drift:
dart run build_runner build
```

Chạy với dữ liệu mẫu: `flutter run -d windows --dart-define=SEED_MOCK=true`.

Đóng gói bộ cài và bản zip vào `dist/` (cần Inno Setup 6.5+):
`.\scripts\build-release.ps1`. Phát hành: đẩy tag `v*` lên `main`, xem README mục 5.3.
Không đổi `CompanyName`/`ProductName` trong `windows/runner/Runner.rc` (tên thư mục
dữ liệu) và `AppId` trong `installer/m0n3y.iss`.

## 5. Git & quy tắc commit (bắt buộc)

- Làm việc trên repo gốc; **không push thẳng `main`**, không `git push --force`
  lên `main`/`develop`. Nhánh tính năng tách từ `develop`: `feat/…`, `fix/…`,
  `docs/…`, `test/…`.
- Conventional Commits, mô tả tiếng Việt có dấu ≤ 72 ký tự:
  `feat(sync): tự động tạo danh mục mới khi đồng bộ CSV`.
  `type`: feat, fix, refactor, test, docs, style, chore.
  `scope`: db, sync, excel, dashboard, calendar, transactions, core.
- Mỗi commit một thay đổi logic; commit ngay khi test xanh.
- **TUYỆT ĐỐI KHÔNG** thêm dấu vết AI vào commit/PR/code: không `Co-Authored-By`,
  không "Generated with…", không `@claude`, không icon 🤖. Người commit chịu 100%
  trách nhiệm. Kiểm tra: `git log --format=%B -n 5`.
- Không commit: `build/`, `.dart_tool/`, `.env`, `*.sqlite`, `*.db`, `*.xlsx` sinh ra khi chạy thử.
- **File cục bộ không thuộc dự án thì cho vào `.gitignore`, không commit.** Gồm:
  file sinh ra để tối ưu cho máy/công cụ của riêng một người (cache, đồ thị
  `graphify-out/`, cấu hình/bộ nhớ của AI agent như `.claude/`, `.agents/`, ghi chú
  bàn giao `HANDOFF.md`…). Tiêu chí: người clone repo không cần nó để build,
  chạy, test hay hiểu dự án. Khi tạo/phát hiện file như vậy (thấy trong
  `git status` ở dạng `??`), thêm vào `.gitignore` trong cùng phiên, rồi mới commit.
- Mở PR vào `develop` theo `.github/pull_request_template.md`, cần ≥ 1 người review khác.

## 6. Cách giao việc cho AI

- Giao việc nhỏ, có biên giới rõ (một file/module + test), không "viết cả app".
- Gặp lỗi: tự đọc log, ghi phán đoán nguyên nhân trước rồi mới nhờ AI sửa.
- Tự đọc lại bằng mắt các hàm lõi (sync, export, tính tổng) để kiểm tra I1–I5.
- **Chưa rõ thì hỏi lại người dùng, không tự đoán.** Áp dụng khi chưa chắc về
  hướng làm, phạm vi việc, nghiệp vụ, phần nào thuộc ai (mục 7), hoặc khi spec
  (`IMPLEMENTATION_PLAN.md`, `REQUIREMENTS.md`) không nói / nói mâu thuẫn. Dừng và
  hỏi ngắn gọn trước khi code; nếu được, kèm 2–3 phương án và nêu phương án đề xuất.
  Việc tự kiểm chứng được bằng code, `git log` hoặc tài liệu thì tự tra, không hỏi.

## 7. Phân công thư mục (tránh conflict)

| Vai trò | Thư mục |
|---|---|
| Dev | `lib/data/**`, `lib/features/icloud_sync/**`, `lib/features/excel_export/**` |
| Tester | `lib/core/widgets/**`, `lib/features/transactions/**`, `lib/features/calendar_view/**` |
| PO | `lib/core/theme/**`, `lib/core/utils/**`, `lib/features/dashboard/**` |

Muốn đổi schema (`app_database.dart`) hoặc interface DAO/Repository: báo Dev,
sửa trong một PR riêng và chạy lại `build_runner`.

## 8. Ghi chú môi trường

- `window_manager` được ghim `^0.5.x`. Bản 0.7 phụ thuộc `nativeapi` cần trình
  biên dịch C++ ngay cả khi `flutter test`/`analyze`, và đổi API.
- Build Windows cần Visual Studio (workload "Desktop development with C++") và
  bật Developer Mode (symlink) trong Windows Settings.

## 9. Trạng thái hiện tại (cập nhật cuối mỗi phiên làm việc)

Đây là bản chụp tiến độ để phiên mới không phải khám phá lại repo. Nếu mâu thuẫn
với code/`git log`, tin code và `git log`, rồi sửa mục này.

Cập nhật ngày 09/12/2026.

- Nhánh đang làm: `feat/chi-tieu-co-dinh`, tách từ `develop`, 5 commit, chưa mở PR.
  Hiện chỉ một người làm; không cần chia vai khi làm việc, nhưng giữ nguyên tiêu chí
  3 người trong các file thống kê/nghiệm thu.
- **Đã có trên `develop`** (đã gộp PR #1–#12, gồm #9 test CSV, #11 số dư lũy kế,
  #12 Dashboard):
  - `lib/data/`: schema Drift, `CategoriesDao`, `TransactionsDao`,
    `TransactionRepository`, `SettingsRepository`, `SyncRepository`
    (ghi lô CSV trong một transaction), `mock_data.dart`, `data_providers.dart`.
  - `lib/features/icloud_sync/`, `lib/features/excel_export/`: service,
    controller, `SyncFeedbackListener`, `ExportFeedbackListener`.
  - `lib/core/widgets/`: `DesktopShell`, `TopActionBar`; `lib/core/theme/`
    (`AppTheme`, `AppColors`); `lib/core/utils/formatters.dart`.
  - `lib/features/transactions/`, `lib/features/calendar_view/`,
    `lib/features/dashboard/` (bộ chọn tháng, KPI, biểu đồ cột, PieChart, Visual Notes).
  - CI GitHub Actions: format, analyze, test trên Ubuntu cho mọi PR.
  - Tài liệu: README mục 3 và 4, `docs/BAO_CAO_NGHIEM_THU.md`, `docs/ban-do-du-an.html`.
- **Trên nhánh `feat/chi-tieu-co-dinh`** (184 test xanh, thiết kế ở
  `docs/thiet-ke-chi-tieu-co-dinh.md`): chi tiêu cố định hàng tháng.
  - DB: schema **v2** (bảng `fixed_expenses`, `fixed_expense_entries`, có `onUpgrade`
    từ v1), `FixedExpensesDao`, `FixedExpenseRepository`, `TxSource.fixedExpense`.
    Tick "Đã trả" ghi một giao dịch Chi thật + một dòng trạng thái (nguyên tử); xóa
    giao dịch đó ở màn Transactions thì khoản tự về chưa tick (FK cascade).
  - Quy tắc chuyển tháng thuần ở `fixed_expenses/domain/fixed_expense_month_view.dart`:
    khoản chưa tick của tháng trước hiện "Bạn đã trả chưa?" (Đã trả / Chưa trả /
    Không cần trả nữa); "Chưa trả" giữ đến khi xử lý; khoản chờ xác nhận chưa tính vào
    "Còn phải trả". Ngày thanh toán không trước mùng 1 tháng gốc, không sau hôm nay.
  - UI: Dashboard có 2 tab (Tổng quan | Chi tiêu cố định), thẻ KPI thứ 4 "Còn phải trả"
    ngang thẻ Số dư, biểu ngữ nhắc 3 ngày cuối tháng. Mock data có 2 khoản từ 11/2026.
  - Chưa làm (đã ghi ở mục 10 của tài liệu thiết kế): sửa ngày/tháng tự do, ảnh chụp
    số tiền theo từng tháng gốc (hiện khoản chuyển tháng lấy số tiền hiện tại của khoản mẫu),
    thông báo Windows ngoài app. `dashboardTodayProvider` tính một lần nên app mở qua
    nửa đêm sẽ lệch ngày đến khi khởi động lại.
  - **Trước khi chạy bản này trên DB thật, sao lưu `m0n3y.sqlite`**: lần mở đầu sẽ nâng
    schema v1 lên v2, không có đường quay lại.
- **PR đang mở:** #13 `feat/noi-sync-export` (nối nút Sync/Xuất Excel vào `DesktopShell`
  và bọc `SyncFeedbackListener`/`ExportFeedbackListener` ở `lib/app.dart`). Trước khi
  gộp #13, nút Sync/Xuất Excel trên `develop` vẫn chỉ hiện "Sắp có". `main` mới có tài liệu.
- **Việc tiếp theo:** (1) review và gộp #13; (2) mở PR cho `feat/chi-tieu-co-dinh`
  vào `develop`; (3) sửa bố cục Excel: dòng 2 tổng kết đang dồn trong một ô, dòng 4 chưa
  đặt độ rộng cột và định dạng số tiền (làm riêng, một nhánh `fix/` khác);
  (4) chuyển `transaction_formatters.dart` sang `core/utils/formatters.dart`;
  (5) chạy tay Golden Path (kể cả mở xlsx bằng Excel thật), điền mục 7 báo cáo
  nghiệm thu và README mục 6; (6) cân nhắc chuẩn hóa `\r\n` thành `\n` trong ghi chú
  khi sync CSV; (7) PR `develop` → `main`, gắn tag `v1.0.0-mvp`.
- Đồng bộ local với remote sau mỗi PR đã gộp: `git fetch --prune`,
  `git fetch origin develop:develop`, rồi `git branch -d <nhánh đã gộp>`.
- Chạy `flutter` trên máy này: `D:\flutter\bin` chưa nằm trong PATH của shell,
  thêm vào PATH trước khi chạy lệnh mục 4. Máy đã bật Developer Mode và cài
  workload C++ của Visual Studio, nên `flutter run -d windows` chạy được.
- Xem giao diện khi không mở được app (mục 10): viết một test tạm. Test này nạp font
  Roboto và MaterialIcons bằng `FontLoader` từ
  `<flutter>/bin/cache/artifacts/material_fonts`, chụp `RepaintBoundary.toImage()`
  ra PNG rồi mở ảnh xem. Đóng DB ở `tearDown`, không đóng trong `runAsync`, vì
  đóng trong `runAsync` làm test treo; ghi file PNG cũng phải bọc trong `runAsync`.
  Xóa test tạm, không commit.
- Quy trình kết phiên: chạy mục 4, commit theo mục 5, rồi cập nhật mục này.
- Tiếp tục đúng mạch: `claude -c`; chọn phiên cũ: `claude -r`.

## 10. Kiểm tra kết quả cần render

Với bất kỳ thứ gì chỉ đánh giá đúng khi nhìn kết quả đã render
(giao diện, đồ thị, sơ đồ, tài liệu, slide, email HTML, v.v.):

- Không kết luận "xong" hay "trông ổn" chỉ dựa trên việc đọc code.
- Hãy render ra và xem kết quả thực tế bằng công cụ sẵn có
  (trình duyệt/MCP chụp màn hình, hoặc chuyển sang ảnh rồi đọc ảnh đó).
- So với yêu cầu ban đầu, tự sửa nếu lệch, rồi xem lại sau khi sửa.
- Nếu không có cách nào để xem kết quả render, nói rõ là chưa kiểm tra bằng mắt
  được và nêu điều gì cần người dùng xem giúp. Không đoán.
- Chỉ áp dụng khi thay đổi ảnh hưởng đến hiển thị. Bỏ qua với thay đổi logic,
  backend hoặc cấu hình thuần túy, để tiết kiệm token.
