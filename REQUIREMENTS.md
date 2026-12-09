# Đề bài và quy chế làm việc: Dự án `m0n3y`

Repository này do **Hà Tiến Triệu ([@trieuwu](https://github.com/trieuwu))** thiết lập. Nhóm 3 bạn làm việc trực tiếp trên repo gốc này trong **2 ngày (48 giờ)** để hiện thực đặc tả tại [`IMPLEMENTATION_PLAN.md`](IMPLEMENTATION_PLAN.md) thành ứng dụng Windows Desktop hoàn chỉnh, kèm tài liệu kiến trúc rõ ràng để bàn giao.

Tài liệu này quy định cách chia vai, kỷ luật Git, cách dùng AI có kiểm soát, yêu cầu sơ đồ hệ thống và tiêu chuẩn bảo mật. Đọc kỹ trước khi bắt đầu code.

---

## 1. Tổ chức nhóm và 3 vai trò (`PO` – `Dev` – `Tester`)

Nhóm nhỏ 3 người nên không tách riêng người chỉ quản lý hay chỉ chờ test:

> [!IMPORTANT]
> **Nguyên tắc phân việc**:
> - Mỗi người đảm nhận đồng thời: **(1) một vai trò điều phối (`PO` / `Dev` / `Tester`)** và **(2) trực tiếp code khoảng 1/3 khối lượng sản phẩm**.
> - Ai xong phần của mình sớm thì hỗ trợ viết test, rà UI hoặc xử lý lỗi cùng hai bạn còn lại.
> - Khi nghiệm thu sẽ kiểm tra lịch sử `git log` trên `lib/` và `test/`. Cả 3 thành viên cần có đóng góp code tính năng/sửa lỗi/test thực chất, không chỉ sửa file `.md`.

Trước khi bắt đầu, 3 bạn trao đổi nhanh (khoảng 15 phút) để nhận vai trò và phân hệ dưới đây rồi điền tên vào [`README.md`](README.md):

| Vai trò & Phân hệ | Trách nhiệm Điều phối Chéo (20% thời gian) | Trách nhiệm Trực tiếp Lập trình — Hands-on Coding (80% thời gian) |
| :--- | :--- | :--- |
| **1. PO + Core Coder #3**<br>*(Product Owner & Dashboard/Analytics Dev)* | - Là đầu mối giao tiếp với Khách hàng (`@trieuwu`) để chốt nghiệp vụ và ưu tiên tính năng MVP (*Golden Path*).<br>- Tổng hợp tài liệu kiến trúc trên [`README.md`](README.md) và dẫn dắt kịch bản Demo. | - **Trực tiếp code toàn bộ phân hệ Dashboard & Cấu hình (`lib/features/dashboard/`, `lib/core/theme/`, `lib/core/utils/`)**:<br>  + 3 thẻ KPI số dư, Thu/Chi tháng + Bộ chọn tháng.<br>  + Biểu đồ dòng tiền & PieChart danh mục bằng `fl_chart`.<br>  + Bảng **Visual Notes** (tự động lọc chi tiêu lớn + ghi chú gắn dấu `*`).<br>  + Hộp thoại cấu hình đường dẫn file CSV iCloud. |
| **2. Dev + Core Coder #1**<br>*(Lead Architect & Data/I-O Engine Dev)* | - Khởi tạo project Flutter Windows, chốt **Database Schema & Interfaces** trong 2 giờ đầu để 2 bạn kia có chỗ bám vào code song song.<br>- Quản lý nhánh tích hợp (`develop`), xử lý conflict và thiết lập file quy tắc AI Agent (`CLAUDE.md`). | - **Trực tiếp code toàn bộ tầng Database & Đồng bộ I/O (`lib/data/`, `lib/features/icloud_sync/`, `lib/features/excel_export/`)**:<br>  + Thiết kế bảng Drift SQLite, DAOs, Seed Categories & Mock Data ban đầu.<br>  + Thuật toán `CsvSyncService` (đọc CSV `dd/MM/yyyy`, lùi ngày, tự tạo danh mục, xóa trắng file an toàn).<br>  + Thuật toán `ExcelExportService` (xuất `.xlsx` tách Sheet theo `MM-YYYY`, chống Formula Injection). |
| **3. Tester + Core Coder #2**<br>*(QA/Security Lead & Transactions/Calendar Dev)* | - Thiết kế bộ dữ liệu CSV mẫu (gồm cả dữ liệu chuẩn và dữ liệu bẫy/lỗi biên) để cả nhóm test.<br>- Soi code, chạy test và kiểm tra Checklist Bảo mật (Mục 5) trên mọi PR trước khi gộp vào `develop`. | - **Trực tiếp code toàn bộ Khung App, Bảng Giao dịch & Lịch chi tiêu (`lib/core/widgets/`, `lib/features/transactions/`, `lib/features/calendar_view/`)**:<br>  + Khung màn hình ngang `DesktopShell` (`NavigationRail` + `TopActionBar`).<br>  + Màn hình **Transactions**: Bảng dữ liệu Desktop, thanh Filter đa chiều (ngày, danh mục, loại, từ khóa), Form Thêm/Sửa/Xóa.<br>  + Màn hình **Calendar View**: Lưới lịch tháng hiện `+Thu / -Chi` từng ngày + Panel chi tiết giao dịch ngày bên phải. |

---

## 2. Quy chuẩn Git, Quản lý Nhánh & Kỷ luật Commit

Các bạn làm việc **trực tiếp trên repository gốc này** (không fork, không tạo repo mới). Điểm kỹ thuật (Technical Score) sẽ được chấm rất gắt dựa trên lịch sử Git: lịch sử commit phải đọc được như một nhật ký kỹ thuật rõ ràng, minh bạch.

### 2.1. Chiến lược Nhánh (Branching Strategy)

```mermaid
gitGraph
    commit id: "init: setup repo ban dau"
    branch develop
    checkout develop
    commit id: "chore(core): khoi tao khung flutter & drift schema"
    branch feat/dong-bo-csv-va-excel
    branch feat/giao-dich-va-lich
    branch feat/dashboard-va-bieu-do
    checkout feat/dong-bo-csv-va-excel
    commit id: "feat(db): dinh nghia bang categories va transactions"
    commit id: "feat(sync): xu ly parse dd/MM/yyyy va backdate"
    checkout develop
    merge feat/dong-bo-csv-va-excel
    checkout feat/giao-dich-va-lich
    commit id: "feat(ui): dung desktop shell va man hinh lich"
    checkout develop
    merge feat/giao-dich-va-lich
    checkout feat/dashboard-va-bieu-do
    commit id: "feat(dashboard): bieu do fl_chart va visual notes"
    checkout develop
    merge feat/dashboard-va-bieu-do
    checkout main
    merge develop tag: "v1.0.0-mvp"
```

| Tên nhánh | Mục đích & Quy tắc bảo vệ | Ví dụ |
| :--- | :--- | :--- |
| **`main`** | Nhánh sản phẩm ổn định để bàn giao cho Khách hàng. **Tuyệt đối không push thẳng lên `main`**. Chỉ được gộp từ `develop` qua Pull Request khi đã test toàn diện. | `main` |
| **`develop`** | Nhánh tích hợp chung của cả nhóm. Sau 2 giờ đầu tiên khởi tạo khung project, toàn bộ nhánh tính năng phải tách ra từ `develop` và mở PR gộp về `develop`. | `develop` |
| **`feat/<mo-ta>`** | Nhánh phát triển tính năng mới (tên nhánh dùng tiếng Việt không dấu hoặc tiếng Anh, nối bằng gạch ngang `-`). | `feat/dong-bo-csv`, `feat/man-hinh-lich` |
| **`fix/<mo-ta>`** | Nhánh sửa lỗi phát sinh trong quá trình test. | `fix/loi-parse-ngay-csv` |
| **`docs/<mo-ta>`** | Nhánh cập nhật tài liệu, sơ đồ kiến trúc, báo cáo kiểm thử. | `docs/cap-nhat-kien-truc-mvp` |
| **`test/<mo-ta>`** | Nhánh bổ sung Unit Test / Widget Test / Dữ liệu kiểm thử. | `test/kiem-thu-xuat-excel` |

### 2.2. Quy chuẩn Viết Commit Message (Conventional Commits)

Mỗi commit chỉ chứa **một thay đổi có ý nghĩa logic rõ ràng** (không gom cả chục tính năng vào 1 commit kiểu `"update code"` hay `"fix bug"`).

**Cấu trúc bắt buộc**:
```text
<type>(<scope>): <mô tả ngắn gọn bằng tiếng Việt có dấu, không quá 72 ký tự>

<thân commit (tùy chọn): giải thích VÌ SAO thay đổi, cách xử lý bài toán biên nếu có>
```

- **`type` hợp lệ**: `feat` (tính năng mới), `fix` (sửa lỗi), `refactor` (tái cấu trúc code), `test` (thêm/sửa test), `docs` (tài liệu), `style` (format/UI nhỏ), `chore` (cấu hình, dependencies).
- **`scope` gợi ý**: `db`, `sync`, `excel`, `dashboard`, `calendar`, `transactions`, `core`.
- **Ví dụ đúng chuẩn**:
  - `feat(sync): tự động tạo danh mục mới khi đồng bộ file CSV từ iCloud`
  - `fix(db): đổi kiểu lưu số tiền sang integer để tránh sai số làm tròn`
  - `docs(readme): bổ sung sơ đồ luồng xử lý chống mất dữ liệu khi sync`

### 2.3. Quy tắc về dấu vết công cụ AI và file rác

> [!CAUTION]
> **Vi phạm các điều dưới đây sẽ phải dọn lại lịch sử Git**:
> 1. **Không để lại dòng ghi nhận tác giả của AI** ở bất kỳ đâu: không `Co-Authored-By: Claude...`, `Co-Authored-By: Cursor...`, `Generated with Claude Code`, `@claude`, `@antigravity`, hay các biểu tượng robot trong commit message, tiêu đề PR, mô tả PR hoặc comment code. Người commit chịu trách nhiệm về từng dòng code đẩy lên.
>    - *Kiểm tra trước khi push*: chạy `git log --format=%B -n 5` để chắc chắn không có dòng `Co-Authored-By` nào bị chèn vào.
> 2. **Không commit file tạm hoặc cấu hình cá nhân**:
>    - Không commit `build/`, `.dart_tool/`, `.env`, hoặc file database `.sqlite` / `.db` sinh ra lúc chạy thử.
>    - Không `git push --force` lên `main` hoặc `develop`.

### 2.4. Quy trình Pull Request (PR) & Review Chéo
1. Trước khi mở PR, lập trình viên bắt buộc phải tự chạy:
   ```powershell
   dart format --output=none --set-exit-if-changed .
   flutter analyze
   flutter test
   ```
2. Mở Pull Request trên GitHub vào nhánh `develop`, điền đầy đủ các mục trong mẫu [`.github/pull_request_template.md`](.github/pull_request_template.md) (kèm ảnh chụp màn hình nếu là PR giao diện, hoặc kết quả test nếu là PR logic).
3. Ít nhất **1 thành viên khác trong nhóm** (ưu tiên `Tester` hoặc `Dev`) phải vào đọc code, chạy thử và bấm **Approve** trước khi Merge (chọn kiểu **"Create a merge commit"** để giữ nguyên lịch sử commit chi tiết).

---

## 3. Cách dùng AI Agents có kiểm soát

Mục tiêu của bài tập là dùng các công cụ AI (Claude Code, Antigravity, Cursor, GitHub Copilot...) có kỷ luật và tự kiểm soát được code sinh ra, tránh bấm nhận toàn bộ mà không đọc lại.

### 3.1. File quy tắc cho AI Agent
- Ở đầu dự án, nhóm tạo file quy tắc dùng chung (`CLAUDE.md` hoặc `AGENTS.md` ở thư mục gốc) tóm tắt ngắn gọn:
  1. Kiến trúc thư mục và quy tắc phân tầng (`presentation` chỉ gọi `providers`, `providers` gọi `repositories/services`, không viết SQL trực tiếp trong Widget).
  2. Các bất biến dữ liệu (tiền tệ là `int`, ngày hiển thị là `dd/MM/yyyy`, mọi báo cáo tính theo `transaction_date`).
  3. Các lệnh kiểm tra (`flutter analyze`, `flutter test`) và quy tắc commit không gắn `Co-Authored-By`.
- Nhờ có file này, mỗi phiên làm việc mới công cụ AI sẽ bám theo đúng chuẩn của nhóm.

### 3.2. Quy trình 4 bước khi làm việc với AI
1. **Chia nhỏ phạm vi giao việc**:
   - *Tránh*: yêu cầu code cả ứng dụng một lượt theo `IMPLEMENTATION_PLAN.md` (dễ sinh code chồng chéo, khó gỡ lỗi).
   - *Nên*: giao gọn theo từng tầng/module, ví dụ viết `app_database.dart`, `categories_dao.dart` kèm unit test cho `getOrCreateByName()`.
2. **Đọc hiểu và chạy kiểm tra lại**:
   - Sau mỗi module, chạy `flutter analyze` và `flutter test`.
   - Khi gặp lỗi: tự đọc log lỗi và ghi nhận phán đoán nguyên nhân trước, rồi mới đưa log cho AI sửa.
3. **Kiểm tra kỹ ranh giới nghiệp vụ**:
   - AI hay nhầm các chi tiết đặc thù (như dùng `DateTime.now()` thay vì `transaction_date` khi xuất Excel, hoặc xóa CSV trước khi DB commit xong). Cần tự đọc lại các hàm lõi này bằng mắt.
4. **Commit nhỏ ngay khi test xanh**:
   - Xong mỗi phần nhỏ và test pass → commit ngay để dễ quay lại nếu bước sau phát sinh lỗi.

---

## 4. Tự chốt phạm vi MVP và vẽ luồng hệ thống

Nhóm trình bày trực tiếp vào [`README.md`](README.md) (hoặc tách file trong `docs/` và dẫn link từ `README.md`) hai phần sau:

### 4.1. Phạm vi MVP
- Xác định rõ luồng chính cần chạy ổn định hoàn toàn khi demo.
- Phân rõ tính năng thuộc nhóm đã làm / đang làm (`ĐÃ CÓ`, `SẼ LÀM`) và nhóm mở rộng về sau (`HƯỚNG`, như bóc tách ảnh hóa đơn ở Mục 8 của [`IMPLEMENTATION_PLAN.md`](IMPLEMENTATION_PLAN.md)).

### 4.2. Sơ đồ kỹ thuật (Mermaid)
Tài liệu cần có tối thiểu **3 sơ đồ Mermaid** kèm giải thích ngắn:
1. **Sơ đồ kiến trúc phân tầng**:
   - Thể hiện luồng dữ liệu một chiều từ `SQLite (Drift)` → `DAOs / Repositories` → `Riverpod StreamProviders / AsyncNotifiers` → `Desktop UI Widgets`, cùng vị trí của `CsvSyncService` và `ExcelExportService`.
2. **Sơ đồ luồng người dùng**:
   - Mô tả từ lúc phát sinh chi tiêu trên iPhone → đồng bộ trên PC → xem trên Dashboard / Calendar → tra cứu & chỉnh sửa trên Transactions → xuất Excel cuối tháng.
3. **Sơ đồ tuần tự luồng Sync CSV và xử lý lỗi (`sequenceDiagram` hoặc `flowchart TD`)**:
   - Thể hiện các bước khi bấm `"Sync iCloud CSV"`: mở file → kiểm tra định dạng → tách dòng hợp lệ và dòng lỗi → mở DB Transaction → tìm/tạo Category → insert giao dịch → chỉ dọn file CSV sau khi commit thành công (giữ lại dòng lỗi).

---

## 5. Yêu cầu về Bảo mật & Toàn vẹn Dữ liệu (Security & Data Integrity)

Dù là ứng dụng Desktop Offline-first, đây là **phần mềm tài chính**, nên tính toàn vẹn dữ liệu và an toàn khi xử lý file bên ngoài là tiêu chí chấm điểm quan trọng:

### 5.1. Năm Bất biến Toàn vẹn Dữ liệu (Data Invariants I1–I5)
Code của nhóm phải đảm bảo 5 bất biến này luôn đúng trong mọi tình huống:
- **Bất biến I1 (Chính xác tiền tệ tuyệt đối)**: Mọi số tiền trong DB, trong Model và khi cộng tổng đều là số nguyên `int` (đơn vị VNĐ). Không một phép cộng/trừ số dư nào được đi qua kiểu `double` / `float`.
- **Bất biến I2 (Toàn vẹn Giao dịch Đồng bộ — Atomicity)**: File `pending_transactions.csv` **chỉ được phép xóa trắng những dòng đã được `COMMIT` thành công vào SQLite**. Nếu quá trình ghi DB bị lỗi giữa chừng (ví dụ ổ cứng đầy, DB bị khóa) hoặc một dòng CSV bị sai cú pháp (ví dụ cột số tiền ghi chữ `"abc"`), ứng dụng tuyệt đối không được làm mất dữ liệu chưa lưu của người dùng!
- **Bất biến I3 (Nhất quán Thời gian Thực tế — Backdate Consistency)**: Mọi báo cáo tháng trên Dashboard, ô ngày trên Calendar View và tên Sheet khi xuất Excel (`MM-YYYY`) đều phải tính theo `transaction_date` (ngày thực tế phát sinh giao dịch), không bao giờ tính nhầm theo `created_at` (ngày bấm nút Sync).
- **Bất biến I4 (Không trùng lặp Danh mục)**: Khi đồng bộ CSV nhiều lần với các cách viết hoa/thường hoặc thừa khoảng trắng khác nhau (ví dụ: `"Ăn uống"`, `"ăn uống "`, `"ĂN UỐNG"`), hệ thống phải quy về cùng một danh mục duy nhất thông qua `normalized_name`.
- **Bất biến I5 (Phản ứng Giao diện Thời gian thực — Reactive UI)**: Ngay sau khi Sync CSV hoặc Thêm/Sửa/Xóa một giao dịch, số dư trên Dashboard, lưới Lịch và bảng Giao dịch phải tự động cập nhật thông qua Reactive Stream mà không yêu cầu người dùng tắt mở lại ứng dụng.

### 5.2. Các Yêu cầu Bảo mật Bắt buộc (Security Checklist)
Nhóm phải cài đặt và giải thích trong tài liệu cách phòng chống 3 nguy cơ bảo mật sau:
1. **Chống Tấn công CSV / Excel Formula Injection (Cực kỳ quan trọng)**:
   - Khi đọc nội dung từ CSV (đặc biệt là cột `Ghi chú` hoặc `Danh mục`) và khi xuất ra file `.xlsx`, nếu chuỗi bắt đầu bằng các ký tự kích hoạt công thức của Excel như `=`, `+`, `-`, `@` (ví dụ kẻ xấu hoặc lỗi nhập liệu chèn `=CMD|' /C calc'!A0` hoặc `=SUM(...)`), khi mở bằng Microsoft Excel có thể dẫn đến thực thi lệnh độc hại hoặc làm hỏng cấu trúc bảng tính.
   - **Cách xử lý bắt buộc**: Khi ghi chuỗi văn bản (`Note`, `Category`) ra ô Excel (hoặc khi sanitize chuỗi ghi chú), nếu chuỗi bắt đầu bằng `=`, `+`, `-`, `@`, `\t`, `\r`, phải thêm ký tự nháy đơn `'` ở đầu hoặc làm sạch theo chuẩn an toàn.
2. **Bảo vệ Ứng dụng trước File Đầu vào Độc hại hoặc Hỏng (Input Validation & Resilience)**:
   - Kiểm tra kích thước file CSV trước khi đọc (ví dụ cảnh báo hoặc chặn nếu người dùng chọn nhầm một file nặng hàng trăm MB không phải file giao dịch, tránh làm tràn RAM / treo cứng ứng dụng).
   - Bắt lỗi (`try/catch`) an toàn khi file CSV đang bị khóa bởi tiến trình khác (ví dụ đang mở file trên Excel lúc bấm Sync) hoặc file sai bảng mã UTF-8 → hiển thị thông báo tiếng Việt rõ ràng thay vì crash ứng dụng.
3. **An toàn Truy vấn SQL & Quyền Riêng tư Cục bộ**:
   - Mọi truy vấn SQL phải đi qua cơ chế Parameterized Queries / Type-safe API của **Drift ORM** (tuyệt đối không nối chuỗi SQL kiểu `"SELECT * FROM transactions WHERE note LIKE '%$keyword%'"`).
   - Không ghi cứng (hard-code) đường dẫn thư mục cá nhân của một máy cụ thể (như `C:\Users\TenRieng\...`) vào trong source code.

---

## 6. Tiêu chí Đánh giá & Nghiệm thu Sau 2 Ngày

Buổi nghiệm thu với Khách hàng (`@trieuwu`) sẽ chấm điểm theo 4 nhóm tiêu chí sau:

| Hạng mục Đánh giá | Trọng số | Nội dung Kiểm tra Cụ thể |
| :--- | :---: | :--- |
| **1. Sản phẩm Chạy thực tế (MVP & Edge Cases)** | **35%** | - Giao diện Windows Desktop màn hình ngang mượt mà, đủ 3 màn hình (`Dashboard`, `Calendar`, `Transactions`).<br>- Bấm **Sync iCloud CSV** với bộ dữ liệu test (có lùi ngày về tháng trước, danh mục mới, ghi chú gắn `*`, 1 dòng sai số tiền) → xử lý ổn định, không crash, không mất dữ liệu.<br>- Bấm **Export Excel** ra đúng file `.xlsx` tách nhiều Sheet theo từng `MM-YYYY`. |
| **2. Kiến trúc Code, Bảo mật & Kiểm thử** | **25%** | - Phân tầng thư mục đúng chuẩn, sử dụng Riverpod + Drift Reactive Streams đúng cách.<br>- Đảm bảo đủ 5 bất biến I1–I5 và các biện pháp bảo mật ở Mục 5 (chống Excel Formula Injection, bắt lỗi khóa file, lưu tiền kiểu `int`).<br>- `flutter analyze` không có lỗi (0 errors) và có Unit Tests chạy pass (`flutter test`). |
| **3. Quản lý Git & Điều phối AI Agents** | **20%** | - Lịch sử nhánh (`main`, `develop`, `feat/...`) sạch đẹp, commit tuân thủ đúng Conventional Commits tiếng Việt.<br>- **Tuyệt đối không có dấu vết `Co-Authored-By` của AI** và không commit file rác.<br>- Có sử dụng PR Template và review chéo giữa các thành viên; có file cấu hình hướng dẫn AI Agent (`CLAUDE.md` / `AGENTS.md`). |
| **4. Tài liệu hóa & Bảo vệ Sản phẩm (Pitching & Docs)** | **20%** | - File [`README.md`](README.md) được trình bày chuyên nghiệp, đầy đủ thông tin nhóm (PO, Dev, Tester), bảng trạng thái tính năng, hướng dẫn cài đặt và ít nhất 3 sơ đồ `mermaid` rõ ràng.<br>- Cả 3 thành viên đều hiểu rõ luồng chạy của hệ thống và trả lời được câu hỏi chất vấn kỹ thuật từ Khách hàng. |

---

Mọi thắc mắc về yêu cầu nghiệp vụ trong quá trình làm, **PO** của nhóm tổng hợp và trao đổi trực tiếp với **Hà Tiến Triệu ([@trieuwu](https://github.com/trieuwu))**.
