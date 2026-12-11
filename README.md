# `m0n3y` — Quản lý tài chính cá nhân (Windows Desktop)

Ứng dụng quản lý thu chi offline-first trên Windows Desktop, kết hợp đồng bộ nhanh từ iPhone qua file CSV trên iCloud Drive.

- **Nền tảng:** Flutter Windows Desktop
- **State:** Riverpod (`flutter_riverpod`)
- **Database:** SQLite qua Drift ORM

---

## 1. Giới thiệu dự án

Repository do **Hà Tiến Triệu ([@trieuwu](https://github.com/trieuwu))** khởi tạo với vai trò **Khách hàng / Mentor**.

Đây là dự án thực hành 2 ngày (48 giờ) cho nhóm 3 người nhằm luyện hai việc:
1. Dùng công cụ AI (Claude Code, Antigravity, Cursor...) có kiểm soát: chia nhỏ việc, kiểm tra lại code và test thay vì bấm nhận mù quáng.
2. Làm việc theo quy trình thực tế trên cùng một repo: phân vai **PO – Dev – Tester**, quản lý nhánh Git, vẽ luồng hệ thống, giữ toàn vẹn dữ liệu/bảo mật và nghiệm thu.

### Tài liệu dự án

| Tài liệu | Mục đích |
| :--- | :--- |
| [**`REQUIREMENTS.md`**](REQUIREMENTS.md) | Đề bài và quy chế làm việc: vai trò, quy trình Git, cách dùng AI có kỷ luật, yêu cầu sơ đồ, bảo mật và tiêu chí nghiệm thu. |
| [**`IMPLEMENTATION_PLAN.md`**](IMPLEMENTATION_PLAN.md) | Đặc tả kỹ thuật: bài toán nghiệp vụ, Tech Stack, lược đồ SQLite (Drift), cấu trúc thư mục và kế hoạch chia việc. |
| [**`.github/pull_request_template.md`**](.github/pull_request_template.md) | Mẫu Pull Request cần điền khi mở PR. |

---

## 2. Thành viên và phân công

> Lưu ý: Chia vai `PO` – `Dev` – `Tester` chỉ để rõ người phụ trách từng đầu việc điều phối; cả 3 thành viên đều trực tiếp code một phân hệ (~1/3 khối lượng) và được đánh giá qua lịch sử commit thực tế.

| Vai trò (Role) | Họ và Tên | GitHub | Nhánh làm việc chính | Phân hệ kỹ thuật phụ trách |
| :--- | :--- | :--- | :--- | :--- |
| **Project Sponsor / Mentor** | Hà Tiến Triệu | [@trieuwu](https://github.com/trieuwu) | `main` | Thiết lập bài toán, review kiến trúc & nghiệm thu sản phẩm |
| **PO (Product Owner)** | Nguyễn Tú Anh | [@nguyentuanh-fw](https://github.com/nguyentuanh-fw) | `feat/dashboard-va-bieu-do` | Quản lý phạm vi MVP, luồng nghiệp vụ, tài liệu hóa & phân hệ Dashboard, biểu đồ, theme (`lib/features/dashboard/`, `lib/core/theme/`, `lib/core/utils/`) |
| **Dev (Lead Developer)** | Phùng Hải Đăng | [@TemuBroCode](https://github.com/TemuBroCode) | `feat/dong-bo-csv-va-excel` | Kiến trúc cốt lõi, Database/Core Services, review tích hợp & phân hệ Database, đồng bộ CSV iCloud, xuất Excel (`lib/data/`, `lib/features/icloud_sync/`, `lib/features/excel_export/`) |
| **Tester (QA / QC Lead)** | Đàm Thuận Khải | [@tkai-better](https://github.com/tkai-better) | `feat/giao-dich-va-lich` | Thiết kế Test Cases, kiểm thử biên/bảo mật, CI/Test tự động & phân hệ khung ứng dụng, Giao dịch, Lịch chi tiêu (`lib/core/widgets/`, `lib/features/transactions/`, `lib/features/calendar_view/`) |

---

## 3. Trạng thái tính năng

- **`ĐÃ CÓ`**: Đã chạy ổn định và có kiểm thử trên nhánh `develop` / `main`.
- **`SẼ LÀM`**: Nằm trong phạm vi MVP và đang triển khai.
- **`HƯỚNG`**: Định hướng mở rộng giai đoạn sau, đã chừa sẵn cột trong schema.

| Hạng mục / Tính năng | Mô tả & Bất biến kỹ thuật | Trạng thái |
| :--- | :--- | :---: |
| **Tầng Cơ sở dữ liệu SQLite (Drift ORM)** | Lưu trữ `categories`, `transactions`, `sync_batches`, `fixed_expenses`, `fixed_expense_entries` (schema v2). Tiền tệ lưu kiểu `INTEGER` (VNĐ) để không sai số dấu phẩy động. | `ĐÃ CÓ` |
| **Đồng bộ CSV từ iCloud Drive (`CsvSyncService`)** | Đọc `pending_transactions.csv` chuẩn ngày `dd/MM/yyyy`, hỗ trợ lùi ngày (`transaction_date`), tự tạo danh mục mới, xóa dòng đã nhập sau khi commit DB. Đường dẫn file xem/đổi qua hộp thoại "Cấu hình file CSV" trên Dashboard; nút "Sync iCloud CSV" trên `TopActionBar` đã nối vào `syncControllerProvider` (PR #13). | `ĐÃ CÓ` |
| **Màn hình Tổng quan (`Dashboard`)** | Bộ chọn tháng; 4 thẻ KPI (Số dư lũy kế đến hết tháng đang xem, Còn phải trả của chi tiêu cố định, Thu tháng, Chi tháng); biểu đồ cột Thu–Chi 6 tháng và PieChart cơ cấu chi theo danh mục (`fl_chart`); bảng **Visual Notes** (khoản chi từ 500.000 ₫ có ghi chú, hoặc giao dịch đánh dấu `*`, `!`, `#note`, "Đáng chú ý"). | `ĐÃ CÓ` |
| **Chi tiêu cố định hàng tháng (tab trong `Dashboard`)** | Nhập trước các khoản phải trả mỗi tháng (tiền nhà, Internet…); tick "Đã trả" thì ghi một giao dịch Chi thật nên Số dư, Calendar, Transactions và Excel tự đúng. Thẻ **Còn phải trả** (ngang thẻ Số dư) hiện số còn nợ và "Dư sau khi trừ", đủ thì hiện "Đã thanh toán các khoản chi cố định". Khoản chưa tick sang tháng sau được hỏi lại (Đã trả / Chưa trả / Không cần trả nữa), "Chưa trả" giữ đến khi xử lý; nhắc trong 3 ngày cuối tháng. Thiết kế: `docs/thiet-ke-chi-tieu-co-dinh.md`. | `ĐÃ CÓ` |
| **Màn hình Lịch chi tiêu (`Calendar View`)** | Bố cục 2 panel màn hình ngang: Lưới lịch tháng bên trái hiển thị `+Thu / -Chi` từng ngày + Panel chi tiết giao dịch của ngày đang chọn bên phải. | `ĐÃ CÓ` |
| **Màn hình Quản lý Giao dịch (`Transactions`)** | Bảng dữ liệu Desktop, bộ lọc đa chiều (khoảng ngày tự đảo khi chọn ngược, danh mục, loại thu/chi, từ khóa ghi chú) và hộp thoại Thêm / Sửa / Xóa giao dịch. | `ĐÃ CÓ` |
| **Xuất Báo cáo Excel (`ExcelExportService`)** | Xuất file `.xlsx` tự động tách từng Sheet theo tháng (`MM-YYYY`), tách ô tổng kết nhãn và số (`#,##0`), đặt độ rộng cột và chống Formula Injection (PR #14); nút "Xuất Excel" trên `TopActionBar` đã nối vào `exportControllerProvider` (PR #13). | `ĐÃ CÓ` |
| **Đọc ảnh chụp màn hình tài khoản / hóa đơn (OCR/Vision)** | Tải ảnh chụp màn hình tài khoản hoặc hóa đơn lên → đọc số tiền, ngày, nội dung → cho duyệt lại rồi lưu vào DB (Issue #17). | `HƯỚNG` |

---

## 4. Kiến trúc và các luồng hệ thống

### 4.1. Sơ đồ Kiến trúc Tổng thể
Dữ liệu đi một chiều: Drift phát lại Stream mỗi khi bảng đổi, các tầng chuyển nó lên đến Widget (đường liền); người dùng thao tác thì lệnh ghi đi xuống từng tầng (đường đứt). Widget không bao giờ chạm trực tiếp vào DAO hay database. `CsvSyncService` đọc file CSV rồi ghi vào database qua `SyncRepository`; `ExcelExportService` nhận dữ liệu từ `ExportController` (lấy qua Repository) và tạo file `.xlsx`.

```mermaid
flowchart BT
    DB[("SQLite qua Drift<br/>categories · transactions · sync_batches")]
    DAO["DAO<br/>TransactionsDao · CategoriesDao"]
    REPO["Repository<br/>TransactionRepository · SettingsRepository · SyncRepository"]
    PROV["Riverpod<br/>StreamProvider · SyncController · ExportController"]
    UI["Desktop UI Widgets<br/>Dashboard · Calendar · Transactions"]

    CSV[/"pending_transactions.csv<br/>(iCloud Drive)"/]
    SYNC["CsvSyncService"]
    XSVC["ExcelExportService"]
    XLSX[/"file .xlsx<br/>mỗi tháng một Sheet MM-YYYY"/]

    DB -->|"watch() Stream"| DAO
    DAO -->|"Stream"| REPO
    REPO -->|"Stream"| PROV
    PROV -->|"AsyncValue"| UI

    UI -.->|"thêm / sửa / xóa"| PROV
    PROV -.->|"add / update / delete"| REPO
    REPO -.->|"insert / delete"| DAO
    DAO -.->|"ghi"| DB

    CSV -->|"đọc"| SYNC
    SYNC -->|"importRows (một transaction)"| REPO
    PROV -->|"nút Sync"| SYNC
    PROV -->|"nút Export"| XSVC
    XSVC -->|"ghi"| XLSX
```

### 4.2. Luồng Hoạt động Người dùng (User Flow) & Luồng Xử lý Dữ liệu (Data Sequence Flow)
**Hành trình người dùng, từ lúc chi tiêu trên iPhone đến báo cáo cuối tháng:**

```mermaid
flowchart LR
    A["Chi tiêu trên iPhone"] --> B["Ghi một dòng vào<br/>pending_transactions.csv"]
    B --> C["iCloud tự đưa file về PC"]
    C --> D["Bấm Sync iCloud CSV"]
    D --> E{"Dòng hợp lệ?"}
    E -->|"hợp lệ"| F["Lưu vào SQLite"]
    E -->|"sai định dạng"| G["Giữ lại trong file<br/>và báo dòng lỗi"]
    F --> H["Dashboard và Calendar<br/>tự cập nhật"]
    H --> I["Tra cứu, sửa, xóa<br/>ở bảng Transactions"]
    I --> H
    I --> J["Cuối tháng: Export Excel<br/>mỗi tháng một Sheet"]
```

**Luồng Sync CSV, kể cả khi gặp lỗi.** Điểm cốt lõi là thứ tự: file CSV chỉ được ghi lại sau khi database đã COMMIT.

```mermaid
sequenceDiagram
    actor U as Người dùng
    participant C as SyncController
    participant S as CsvSyncService
    participant F as File CSV
    participant R as SyncRepository
    participant D as SQLite

    U->>C: Bấm Sync iCloud CSV (chọn file nếu chưa có)
    C->>S: sync(path)
    S->>F: kiểm tra tồn tại, tối đa 5 MB, giải mã UTF-8
    alt file không có, quá lớn, bị khóa hoặc sai UTF-8
        S-->>C: SyncException (tiếng Việt)
        C-->>U: SnackBar báo lỗi, file giữ nguyên
    else đọc được
        S->>S: parse từng dòng (ngày, loại, danh mục, số tiền, ghi chú)
        Note over S: dòng sai vào danh sách lỗi, dòng đúng vào danh sách hợp lệ
        alt không có dòng hợp lệ nào
            S-->>C: SyncResult 0 dòng kèm danh sách lỗi
            Note over F: file không bị đổi
        else có dòng hợp lệ
            S->>R: importRows(dòng hợp lệ, errorLog)
            R->>D: BEGIN transaction
            R->>D: tạo bản ghi sync_batches
            loop mỗi danh mục chưa gặp
                R->>D: tìm theo normalized_name và loại, chưa có thì tạo
            end
            R->>D: insertMany giao dịch
            alt database lỗi giữa chừng
                D-->>R: lỗi, ROLLBACK
                R-->>S: ném lỗi
                S-->>C: SyncException
                Note over F: file CSV giữ nguyên từng byte
            else thành công
                R->>D: COMMIT
                R-->>S: số dòng đã nhập, danh mục mới
                S->>F: đọc lại file, bỏ đúng các dòng đã nhập, giữ header, dòng lỗi và dòng mới
                S->>F: ghi file tạm rồi đổi tên
                S-->>C: SyncResult
                C-->>U: SnackBar tóm tắt và Xem chi tiết dòng lỗi
            end
        end
    end
    Note over D,U: Stream của Drift phát lại nên Dashboard, Calendar, Transactions tự cập nhật (I5)
```

Nếu database đã lưu xong nhưng file CSV bị khóa nên không dọn được, `SyncResult` mang một cảnh báo để người dùng xóa tay các dòng đã nhập, tránh nhập trùng.

### 4.3. Quyết định kỹ thuật và bảo mật

| Quyết định kỹ thuật / Bảo mật | Lý do lựa chọn | Cách kiểm chứng |
| :--- | :--- | :--- |
| Tiền là `int` (VNĐ) ở database, model và mọi phép cộng trừ (I1) | Số thực gây sai số dấu phẩy động làm lệch tổng | `database_test.dart` (nhóm I1), `csv_sync_test.dart` (nhóm I1) |
| Ghi cả lô dòng CSV trong một `db.transaction` (`SyncRepository.importRows`) | Lỗi giữa chừng thì không còn giao dịch nào bị lưu nửa vời | `csv_sync_test.dart`: "DB lỗi → rollback, file CSV giữ nguyên từng byte" |
| Chỉ dọn file CSV sau khi COMMIT, giữ dòng lỗi, ghi file tạm rồi đổi tên (I2) | Không mất dữ liệu khi lỗi hoặc tắt máy giữa chừng, file không bao giờ ở trạng thái ghi dở | `csv_sync_test.dart` (nhóm I2) |
| Dọn file bằng cách đọc lại file rồi bỏ đúng các dòng đã nhập | iPhone có thể thêm dòng mới qua iCloud ngay lúc đang sync, không được xóa nhầm | `csv_sync_test.dart`: "dòng iPhone thêm vào giữa lúc sync không bị mất" |
| Mọi báo cáo, Sheet Excel tính theo `transaction_date`, không theo `created_at` (I3) | Khoản nhập bù cho tháng trước vẫn rơi đúng tháng | `database_test.dart` (nhóm I3), `acceptance_flow_test.dart` (giao dịch 28/10 vào Sheet `10-2026`) |
| Danh mục khớp qua `normalized_name` (viết thường, cắt khoảng trắng) cộng loại, ràng buộc duy nhất (I4) | "Ăn uống", "ăn uống " và "ĂN UỐNG" là cùng một danh mục, không tạo trùng | `database_test.dart` (nhóm I4), `csv_sync_test.dart` (nhóm I4) |
| Giao diện nhận dữ liệu qua `Stream` của Drift (`watch()`), không dùng `setState` cho dữ liệu toàn cục (I5) | Màn hình tự cập nhật sau sync, thêm, sửa, xóa, không cần khởi động lại | `database_test.dart` (nhóm I5); widget test `transactions_screen_test.dart`, `calendar_screen_test.dart`, `dashboard_screen_test.dart` (thêm/sửa/xóa xong màn hình đổi ngay) |
| Biểu đồ `fl_chart` cần số `double`: chỉ gọi `toDouble()` đúng lúc đưa vào biểu đồ để vẽ; tổng tiền, số dư và phần trăm vẫn tính bằng `int` (I1) | Thư viện vẽ dùng số thực, nhưng mọi con số hiển thị phải chính xác tuyệt đối | `dashboard_provider_test.dart` (tổng tháng, số dư lũy kế, cơ cấu chi); SUM chạy trong SQLite trên cột INTEGER |
| Thẻ "Số dư" là số dư lũy kế đến hết tháng đang xem (`watchTotalsUntil`), lọc theo `year_month` (I3) | Lùi về tháng cũ thì thấy đúng số dư tại thời điểm đó, khoản nhập bù vẫn tính đúng tháng | `database_test.dart` ("số dư lũy kế…"), `dashboard_provider_test.dart` |
| Chống Formula Injection: chuỗi Ghi chú, Danh mục bắt đầu bằng `=`, `+`, `-`, `@`, tab hoặc CR thì thêm `'` ở đầu khi ghi Excel | Excel có thể chạy chuỗi đó như công thức | `excel_export_test.dart` (chống Formula Injection, `sanitize`), `acceptance_flow_test.dart` (`=SUM(A1)` thành `'=SUM(A1)`) |
| Giới hạn file CSV 5 MB, giải mã UTF-8 chặt, bắt lỗi file khóa hoặc không tồn tại và báo tiếng Việt | App không crash khi gặp file hỏng hoặc quá lớn | `csv_sync_test.dart` (nhóm "Lỗi file - báo tiếng Việt, không crash") |

---

## 5. Hướng dẫn cài đặt và chạy thử

### 5.1. Tải và cài đặt (người dùng)

Cần Windows 10/11 64-bit. Không cần cài Flutter hay Visual Studio.

1. Vào [trang Releases](https://github.com/guong-de-thay/m0n3y/releases), tải file `m0n3y-<phiên bản>-setup.exe`.
2. Chạy file vừa tải. Bộ cài chưa được ký số nên Windows SmartScreen có thể chặn: bấm **Thông tin thêm** (*More info*) rồi **Vẫn chạy** (*Run anyway*).
3. App được cài cho riêng tài khoản đang đăng nhập tại `%LOCALAPPDATA%\Programs\m0n3y`, không cần quyền admin. Bộ cài tạo lối tắt trong Start Menu và ngoài Desktop (có thể bỏ tick).

- **Nâng cấp:** chạy bộ cài của bản mới, đè lên bản cũ.
- **Gỡ cài đặt:** Settings > Apps > m0n3y, hoặc mục *Gỡ cài đặt m0n3y* trong Start Menu.
- **Dữ liệu:** nằm ở `%APPDATA%\vn.m0n3y\m0n3y\m0n3y.sqlite`, tách khỏi thư mục cài. Nâng cấp hoặc gỡ app không xóa dữ liệu.
- **Bản portable:** `m0n3y-<phiên bản>-portable-win-x64.zip` chỉ cần giải nén rồi chạy `m0n3y.exe`, không tạo lối tắt. Bản này dùng chung dữ liệu với bản cài.

### 5.2. Chạy từ mã nguồn (người phát triển)

**Chuẩn bị máy Windows (một lần):**
- Flutter SDK bản stable (nhóm dùng 3.50.1). Kiểm tra bằng `flutter doctor`: mục *Visual Studio - develop Windows apps* phải có dấu ✓.
- Visual Studio (bản Community là đủ) cài workload **Desktop development with C++**, gồm MSVC build tools x64/x86, C++ CMake tools for Windows và Windows 10/11 SDK. Thiếu workload này thì `flutter run -d windows` không build được.
- Bật **Developer Mode** trong Windows Settings (`start ms-settings:developers`). Flutter cần quyền tạo symlink để build các plugin.

```powershell
# 1. Cài đặt dependencies
flutter pub get

# 2. Sinh mã nguồn Drift Database (nếu cần)
dart run build_runner build --delete-conflicting-outputs

# 3. Kiểm tra định dạng, kiểm tra tĩnh & chạy bộ kiểm thử tự động
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test

# 4. Khởi chạy ứng dụng trên Windows Desktop
flutter run -d windows

# 4b. Chạy kèm dữ liệu mẫu (29 giao dịch tháng 10 và 11/2026) để xem ngay Dashboard, Lịch, Giao dịch
flutter run -d windows --dart-define=SEED_MOCK=true
```

Dữ liệu được lưu trong file `m0n3y.sqlite` ở thư mục dữ liệu ứng dụng của người dùng (AppData). Dữ liệu mẫu chỉ được nạp khi database còn trống.

### 5.3. Đóng gói và phát hành

Đóng gói thử trên máy (cần thêm Inno Setup 6.5 trở lên: `winget install JRSoftware.InnoSetup`):

```powershell
.\scripts\build-release.ps1   # kết quả nằm trong dist\
```

Phát hành bản mới:

1. Tăng `version` trong `pubspec.yaml`, đưa lên `main` qua PR.
2. Gắn tag trên `main` rồi đẩy lên: `git tag v1.0.0` và `git push origin v1.0.0`.
3. Workflow `.github/workflows/release.yml` chạy test, build bộ cài và bản zip, rồi tạo GitHub Release. Tag có hậu tố (ví dụ `v1.0.0-mvp`) được đánh dấu là bản thử (pre-release). Phần số của tag phải trùng `version` trong `pubspec.yaml`.

---

## 6. Nhật ký Kiểm thử & Hạn chế Hiện tại (Do Tester & PO hoàn thiện)

### 6.1. Kết quả Kiểm thử
`<!-- Tester cập nhật danh sách các bài test đã vượt qua, các kịch bản biên (edge cases) đã test -->`

### 6.2. Hạn chế & Hướng Cải tiến
`<!-- Nhóm thẳng thắn ghi nhận các điểm còn hạn chế của bản MVP sau 2 ngày và đề xuất hướng xử lý -->`

---

## 7. Nhận xét & Nghiệm thu của Khách hàng / Mentor

<!-- KHU VỰC NÀY DÀNH RIÊNG CHO HÀ TIẾN TRIỆU (@trieuwu) — ĐỘI NGŨ PHÁT TRIỂN KHÔNG CHỈNH SỬA MỤC NÀY -->

- **Đánh giá Quy trình Git & Quản lý nhánh**: *(Chờ nghiệm thu)*
- **Đánh giá Kỹ năng Điều phối AI Agents & Chất lượng Code**: *(Chờ nghiệm thu)*
- **Đánh giá Sản phẩm Demo (MVP) & Xử lý tình huống biên/bảo mật**: *(Chờ nghiệm thu)*
