# Thiết kế: Chi tiêu cố định hàng tháng

Ngày 09/12/2026. Bản 3 (thêm hỏi ngày thanh toán, nhắc cuối tháng và danh sách cải thiện sau). Trạng thái: **đã được người dùng duyệt ngày 09/12/2026 và đã triển khai** trên nhánh `feat/chi-tieu-co-dinh` (DB schema v2, quy tắc chuyển tháng, tab, thẻ KPI, nhắc cuối tháng).

## 1. Mục đích

Người dùng có những khoản phải trả đều đặn mỗi tháng (tiền nhà, internet, bảo hiểm…). Họ muốn nhập chúng một lần, mỗi tháng tick khoản nào đã trả, và luôn nhìn thấy hai con số riêng:

- **Số dư**: tiền thực còn lại, chỉ trừ các khoản đã trả.
- **Còn phải trả**: tổng các khoản cố định chưa trả. Kèm theo là **dư sau khi trừ** (số dư trừ số còn phải trả), cho biết số tiền thật sự tiêu được.

Khoản tháng này chưa trả thì sang tháng sau hiện lại để người dùng xác nhận. Chi phát sinh vẫn nhập tay như cũ.

## 2. Mục tiêu, ngoài phạm vi, điều phải tránh

**Mục tiêu**
- Tab "Chi tiêu cố định" trong Dashboard: danh sách khoản của tháng đang xem, tick/bỏ tick, thêm/sửa/ngừng/xóa khoản, và mục "Chuyển từ tháng trước" cho các khoản chưa xử lý.
- Thẻ KPI "Còn phải trả" ở hàng đầu tab Tổng quan, **cùng cỡ và ngang hàng với thẻ Số dư** (người dùng đã chọn: số to là số còn phải trả, dòng phụ là dư sau khi trừ). Khi không còn khoản nào phải trả, thẻ hiện "Đã thanh toán các khoản chi cố định".
- Quy tắc chuyển tháng ở mục 5.2.
- Nhắc người dùng khi tháng sắp kết thúc mà còn khoản chưa thanh toán (mục 5.2), để họ tick đúng tháng và không phải quay lại nhập ngày thanh toán của tháng trước.

**Ngoài phạm vi**
- Ngày đến hạn của từng khoản; thông báo của Windows (toast) khi app đang đóng. Chỉ có biểu ngữ nhắc trong app.
- Nhập ngày thanh toán tự do cho khoản chuyển tháng và tự chỉnh chi tiêu của tháng gốc: xem mục 10.
- Số tiền khác nhau theo từng tháng (điện, nước). Khoản có số tiền cố định; tháng nào khác thì sửa giao dịch sau khi trả.
- Bỏ qua riêng một tháng đang chạy. Muốn bỏ thì để sang tháng sau rồi chọn "Không cần trả nữa".
- Sửa bố cục file Excel: việc riêng, làm ở nhánh khác.

**Điều phải tránh**
- Làm lệch số giữa Dashboard, Calendar, Transactions và Excel.
- Mất dữ liệu của DB hiện có khi nâng schema.
- Dùng `double` cho tiền (I1), tính theo `created_at` thay vì `transaction_date` (I3).
- Để khoản bị quên im lặng: khoản chờ xác nhận phải luôn có dấu hiệu nhìn thấy.

## 3. Ràng buộc

- Giữ I1–I5 và phân tầng DB → DAO → Repository → Riverpod → Widget (`CLAUDE.md` mục 1, 2).
- DB thật đang ở `schemaVersion = 1`, migration hiện chỉ có `onCreate`, nên phải thêm `onUpgrade`.
- `PRAGMA foreign_keys = ON` đã bật trong `beforeOpen`, nên xóa dây chuyền (cascade) dùng được.
- Cửa sổ nhỏ nhất 1200px: hàng KPI 4 thẻ còn khoảng 230px mỗi thẻ.

## 4. Các cách làm

> Cách chọn dưới đây là **lựa chọn của tôi**, người dùng chưa xác nhận. Duyệt tài liệu này là duyệt luôn cách chọn; muốn đổi thì nói trước khi duyệt.

**A. Trả tiền tạo một giao dịch Chi thật (chọn).** Mỗi lần xác nhận "Đã trả" ghi một dòng vào bảng `transactions` và một dòng trạng thái. Mọi màn hiện có đọc từ `transactions` nên tự đúng, không phải sửa. Đổi lại phải thêm 2 bảng và một bước nâng schema.

**B. Bảng thanh toán riêng, không tạo giao dịch.** Số dư thực phải bằng `transactions` trừ thanh toán. Phải sửa gần hết truy vấn của `TransactionsDao` và phần xuất Excel; dễ lệch số giữa các màn. Không chọn.

## 5. Thiết kế (cách A)

### 5.1 Dữ liệu

Bảng `fixed_expenses` (khoản mẫu):
- `id`, `name`, `categoryId` (danh mục Chi, khớp theo I4), `amount` (int VNĐ, > 0).
- `startYearMonth` (`YYYY-MM`): mặc định là tháng tạo và không cho chọn tháng quá khứ, để khoản mới không kéo theo một loạt tháng chưa xử lý.
- `endYearMonth` nullable: tháng cuối còn áp dụng; `null` là đang dùng. Dùng cột này thay cho cờ `isActive` để lịch sử các tháng cũ vẫn đúng.
- `createdAt`.

Bảng `fixed_expense_entries` (trạng thái của một khoản trong một tháng gốc):
- `id`, `fixedExpenseId` (xóa khoản thì xóa dây chuyền), `yearMonth` (tháng gốc), `status` (`paid` | `unpaid` | `waived`), `resolvedYearMonth` nullable (tháng xác nhận đã trả hoặc không cần trả), `transactionId` nullable (xóa giao dịch thì xóa dây chuyền dòng này, nên khoản tự quay về chưa xử lý).
- Khóa duy nhất `(fixedExpenseId, yearMonth)`.

`TxSource` thêm giá trị `fixedExpense('fixed_expense')`. Hiện không nơi nào rẽ nhánh theo `TxSource` và `fromSql` dùng `firstWhere`, nên thêm giá trị là an toàn.

### 5.2 Hành vi

Trạng thái của một khoản (khoản mẫu, tháng gốc):

| Dòng trạng thái | Ý nghĩa | Tính vào "Còn phải trả"? |
|---|---|---|
| không có | tháng gốc đang chạy: chưa tick. Tháng gốc đã kết thúc: **chờ xác nhận** | tháng gốc đang chạy: có. Chờ xác nhận: không |
| `unpaid` | đã chọn "Chưa trả" | có |
| `paid` | đã trả, có giao dịch Chi | không |
| `waived` | không cần trả nữa | không |

**Trong tháng gốc:** khoản mẫu áp dụng ở tháng đó (`startYearMonth <= tháng` và `endYearMonth` null hoặc `>= tháng`) hiện trong danh sách. Tick là "Đã trả"; bỏ tick là hoàn tác.

**Sang tháng sau:** khoản của tháng đã kết thúc mà chưa `paid`/`waived` hiện ở mục "Chuyển từ tháng trước" của mọi tháng sau đó, kể cả khi khoản mẫu đã ngừng áp dụng. Với khoản chờ xác nhận, người dùng thấy câu "Bạn đã trả chưa?" và 3 nút:

| Chọn | Số dư thực | Còn phải trả | Tháng gốc |
|---|---|---|---|
| **Đã trả** | trừ số tiền (giao dịch Chi ghi ngày xác nhận) | không đổi | hiện "Đã xử lý ở tháng X" |
| **Chưa trả** | giữ nguyên | tăng thêm số tiền | vẫn là chưa xử lý |
| **Không cần trả nữa** | giữ nguyên | không đổi | hiện "Đã xử lý ở tháng X (không cần trả)" |

- **Chưa trả** là trạng thái bền: khoản hiện ở mọi tháng sau, được tính vào "Còn phải trả" của từng tháng, và không hỏi lại. Nó chỉ dừng khi người dùng chọn "Đã trả" hoặc "Không cần trả nữa".
- Chi của tháng gốc không bao giờ chứa khoản này, vì tiền chỉ rời đi ở tháng xác nhận (I3: `transaction_date` là ngày xác nhận).
- Khoản đã xử lý hiện mờ ở tháng gốc và tháng xác nhận, ghi rõ ở tháng nào. Có thể hoàn tác để khoản quay về chưa xử lý (bỏ tick xóa luôn giao dịch).
- **Ngày thanh toán khi xác nhận "Đã trả"** (`transaction_date`, I3): nếu tháng đang xem là tháng hiện tại thì lấy hôm nay, không hỏi. Nếu là tháng khác thì app hiện hộp thoại "Bạn thanh toán vào ngày nào?", mặc định là ngày cuối của tháng đang xem. Ngày phải **không trước mùng 1 của tháng gốc** của khoản đó (người dùng chốt) và không sau hôm nay (không thể trả vào tương lai); ngoài khoảng đó thì báo lỗi tiếng Việt và không ghi gì. `resolvedYearMonth` là tháng của ngày đã chọn. Vì không thể thanh toán vào tương lai, ô tick của khoản thuộc tháng chưa tới bị khóa kèm lời giải thích.
- **Nhắc cuối tháng:** trong 3 ngày cuối của tháng hiện tại (từ ngày cuối trừ 2 đến hết ngày cuối), nếu còn khoản của tháng chưa tick thì Dashboard hiện biểu ngữ "Còn N khoản chi cố định chưa thanh toán (X ₫) và tháng sắp kết thúc. Bạn đã thanh toán chưa?" kèm nút "Xem". Mục đích: tick đúng tháng, để sang tháng sau không phải nhập lại ngày thanh toán của tháng trước. Chỉ nhắc khi app đang mở, không có thông báo Windows.
- **Ghi nguyên tử:** "Đã trả" thêm giao dịch và dòng trạng thái trong một `db.transaction`; lỗi giữa chừng thì không ghi gì. Xác nhận trùng thì bắt lỗi khóa duy nhất và báo tiếng Việt.
- **Ngừng áp dụng** đặt `endYearMonth` là tháng trước tháng đang xem. **Xóa khoản** xóa khoản và các dòng trạng thái; giao dịch đã tạo vẫn nằm trong lịch sử.

**Công thức cho tháng đang xem V:**
- `Còn phải trả(V)` = tổng số tiền của (a) khoản tháng V chưa có dòng trạng thái hoặc có `unpaid`, và (b) khoản chuyển từ tháng trước có `unpaid`. Khoản chờ xác nhận chưa tính.
- `Dư sau khi trừ(V)` = số dư lũy kế đến hết V (`dashboardBalanceProvider` có sẵn) trừ `Còn phải trả(V)`.
- `Số chờ xác nhận(V)` = số khoản chuyển từ tháng trước chưa có dòng trạng thái.

### 5.3 Giao diện

- `DashboardScreen`: giữ phần chọn tháng ở trên cùng, thêm thanh tab "Tổng quan | Chi tiêu cố định". Cả hai tab theo tháng đang chọn. Nội dung hiện có chuyển nguyên vào tab Tổng quan.
- Hàng KPI thành 4 thẻ: Số dư, **Còn phải trả**, Thu tháng, Chi tháng. Hai thẻ đầu cùng cỡ.
- Thẻ "Còn phải trả":
  - Còn khoản phải trả: số to là `Còn phải trả`, dòng phụ "Dư sau khi trừ: …" (đỏ nếu âm, như thẻ Số dư).
  - Có khoản chờ xác nhận: thêm một dòng nhỏ "N khoản chờ bạn xác nhận".
  - Không còn gì phải trả và không có khoản chờ: chữ "Đã thanh toán các khoản chi cố định" kèm dấu tích, xuống dòng được (chữ cỡ thường, không co nhỏ như số tiền, vì thẻ chỉ rộng khoảng 230px).
  - Chưa có khoản nào: "Chưa thiết lập", dòng phụ chỉ sang tab Chi tiêu cố định.
- Biểu ngữ nhắc cuối tháng nằm phía trên thanh tab nên thấy được ở cả hai tab; nút "Xem" chuyển sang tab Chi tiêu cố định.
- Hộp thoại chọn ngày thanh toán (mục 5.2) dùng bộ chọn ngày của Material, giới hạn từ mùng 1 của tháng gốc của khoản đến hôm nay.
- Tab Chi tiêu cố định:
  - Dòng tổng: tổng khoản, đã trả, còn phải trả.
  - Mục "Chuyển từ tháng trước" nằm trên cùng khi có khoản; mỗi dòng ghi tháng gốc. Khoản chờ xác nhận có 3 nút "Đã trả" / "Chưa trả" / "Không cần trả nữa"; khoản đã chọn "Chưa trả" có ô tick và nút "Không cần trả nữa".
  - Mục "Tháng này": mỗi dòng có ô tick, tên, danh mục, số tiền, menu sửa/ngừng/xóa; nút "Thêm khoản cố định".
  - Biểu mẫu thêm/sửa dùng lại cách chọn danh mục và nhập tiền của `transaction_form_dialog.dart`.

### 5.4 Code cũ bị đụng

| File | Thay đổi |
|---|---|
| `lib/data/database/app_database.dart` | thêm 2 bảng, `schemaVersion = 2`, `onUpgrade` tạo 2 bảng, thêm giá trị `TxSource` |
| `lib/features/dashboard/presentation/dashboard_screen.dart` | bọc thành thanh tab |
| `lib/features/dashboard/presentation/widgets/balance_kpi_cards.dart` | thêm thẻ thứ 4 |
| `lib/data/database/mock_data.dart` | thêm vài khoản mẫu, gồm một khoản của tháng trước chưa xử lý (không bắt buộc) |

Không đụng: `TransactionsDao`, sync CSV, xuất Excel, Calendar, Transactions, các provider Dashboard hiện có.

Code mới: `lib/features/fixed_expenses/{providers,presentation}/`, một DAO và một repository trong `lib/data/` (mọi truy cập DB đi qua repository, như `CLAUDE.md` mục 1). Phần quy tắc chuyển tháng nằm trọn trong code mới này.

## 6. Kiểm thử và kiểm tra hiển thị

- **DAO/repository:** "Đã trả" và hoàn tác nguyên tử; xóa giao dịch ở màn Transactions thì khoản tự quay về chưa xử lý; lọc khoản theo `start/endYearMonth`; xác nhận trùng; số tiền <= 0 bị từ chối.
- **Chuyển tháng:** dựng đúng ví dụ ở 5.2 (Tiền nhà 5.000.000 chưa tick ở tháng 12, sang tháng 1 chọn lần lượt 3 nút) và kiểm tra số dư thực, "Còn phải trả" của tháng 1, Chi tháng 12 và trạng thái hiện ở tháng 12; "Chưa trả" còn hiện ở tháng 2, 3 cho đến khi chọn "Đã trả"; khoản đã ngừng áp dụng vẫn chuyển sang được.
- **Ngày thanh toán và nhắc cuối tháng:** tháng hiện tại lấy hôm nay và không hỏi; tháng khác hỏi ngày; từ chối ngày sau hôm nay và ngày trước mùng 1 của tháng gốc; ô tick của tháng chưa tới bị khóa; biểu ngữ chỉ hiện trong 3 ngày cuối của tháng hiện tại và khi còn khoản chưa tick (cố định ngày trong test bằng `dashboardTodayProvider`).
- **Migration:** dựng DB v1 bằng DDL cũ, thêm vài dòng, mở bằng `AppDatabase` mới, kiểm tra dữ liệu còn nguyên và 2 bảng mới tồn tại.
- **Widget:** tab, xác nhận cập nhật số dư ngay không cần khởi động lại (I5), các trạng thái của thẻ.
- **Nhìn bằng mắt** (`CLAUDE.md` mục 10): chụp ảnh render ở cửa sổ 1200px và 1400px, xem thẻ thứ 4 ở mọi trạng thái (nhất là "Đã thanh toán…" và dòng "N khoản chờ") và tab mới trước khi báo xong.
- Chạy đủ `dart format`, `flutter analyze`, `flutter test`, `build_runner` trước khi commit.

## 7. Kế hoạch commit (nhánh `feat/chi-tieu-co-dinh`, tách từ `develop`)

1. `feat(db)`: schema, `onUpgrade`, DAO, repository và test (gồm migration).
2. `feat(dashboard)`: provider, quy tắc chuyển tháng và công thức "Còn phải trả", kèm test.
3. `feat(dashboard)`: tab Chi tiêu cố định, hộp thoại chọn ngày và biểu ngữ nhắc cuối tháng.
4. `feat(dashboard)`: thẻ KPI thứ 4 và mock data.
5. `docs`: cập nhật tài liệu sau khi xong.

## 8. Rủi ro và lưu ý

- Lần chạy đầu sau khi nâng schema sẽ sửa file `m0n3y.sqlite` thật của bạn. Nên sao lưu file này trước (thư mục dữ liệu ứng dụng của Windows).
- Trả tiền tạo giao dịch thật, nên nếu bạn sửa số tiền của giao dịch đó ở màn Transactions thì số tiền mặc định của khoản mẫu không đổi theo. Đây là chủ ý.
- Thẻ thứ 4 làm mỗi thẻ hẹp lại; dòng phụ có thể bị cắt bằng dấu `…` ở cửa sổ 1200px.
- Số "Còn phải trả" cố ý không tính khoản chờ xác nhận (theo yêu cầu). Nếu bạn bỏ quên không trả lời thì số này thấp hơn thực tế; dòng "N khoản chờ bạn xác nhận" là dấu hiệu duy nhất, nên phải luôn hiện.

## 9. Quyết định tôi tự đặt (cần người dùng xem)

- Cách A thay vì B.
- Ngày thanh toán: hôm nay ở tháng hiện tại; tháng khác thì hỏi, với giới hạn không trước mùng 1 của tháng gốc (người dùng chốt) và không sau hôm nay (tôi thêm, vì không thể trả vào tương lai).
- "Chưa trả" giữ lại im lặng qua các tháng, không hỏi lại.
- Khoản chờ xác nhận không tính vào "Còn phải trả", chỉ hiện dòng nhắc.
- Khoản đã xử lý hiện mờ ở tháng gốc và tháng xác nhận, cho phép hoàn tác.
- Khoản mẫu mới chỉ được bắt đầu từ tháng hiện tại trở đi.
- `startYearMonth`/`endYearMonth` thay cho cờ `isActive`.
- Không có ngày đến hạn, không có số tiền khác nhau theo tháng, không bỏ qua riêng tháng đang chạy.
- Nhắc cuối tháng: 3 ngày cuối của tháng, biểu ngữ trong app phía trên thanh tab, không có thông báo Windows.

## 10. Danh sách cải thiện sau (ngoài phiên bản đầu)

Độ khó do tôi tự đánh giá, thang 1 (dễ) đến 5 (khó). Danh sách này nằm trong tài liệu thiết kế. `IMPLEMENTATION_PLAN.md` mục 8 là backlog sau MVP của cả dự án và hiện chỉ có phần OCR hóa đơn, nên chưa thêm vào đó.

### 10.1 Nhập ngày thanh toán tự do cho khoản chuyển tháng, tự chỉnh chi tiêu của tháng gốc

**Tình huống:** bạn đã trả tiền nhà trong tháng 12 nhưng quên tick. Sang tháng 1, ở mục "Chuyển từ tháng trước" bạn muốn chọn "Đã trả" và nhập đúng ngày trả (trong tháng 12), để Chi và số dư của tháng 12 tự điều chỉnh.

**Bản đầu:** ở tháng hiện tại, nút "Đã trả" luôn ghi ngày hôm nay nên Chi của tháng 12 không đổi. Biểu ngữ nhắc cuối tháng (mục 5.2) giúp tránh tình huống này. Cách tạm khi đã lỡ: chuyển về tháng 12, tick khoản ở đó; app hỏi ngày và ghi giao dịch vào ngày bạn chọn.

**Bản cải thiện:** nút "Đã trả" luôn cho chọn ngày thoải mái; Chi của tháng đó, số dư lũy kế và Calendar tự tính lại. Ràng buộc: ngày không trước mùng 1 của tháng gốc và không sau hôm nay.

**Độ khó: 2/5, dễ đến trung bình.**
- Dễ vì: nhờ cách A, mọi số liệu đọc từ `transaction_date` (I3) và Stream (I5). Ghi giao dịch vào một ngày của tháng 12 thì Dashboard, Calendar và Excel tháng 12 tự đúng, không phải sửa truy vấn nào.
- Phần việc thật: hộp thoại chọn ngày và kiểm tra ngày; định nghĩa lại `resolvedYearMonth`, vì tháng của ngày thanh toán và tháng xác nhận lúc này lệch nhau (nhãn "Đã xử lý ở tháng X" dùng mốc nào); test các tổ hợp tháng.
- Rủi ro đáng kể duy nhất: số của tháng đã qua đổi hồi tố (kể cả tháng đã xuất Excel). Chấp nhận được vì người dùng chủ động chọn ngày; có thể thêm một dòng cảnh báo khi ngày rơi vào tháng đã qua.
- Ước lượng: nửa ngày đến một ngày, gồm test và kiểm tra hiển thị.

### 10.2 Các mục khác đã gác lại

| Mục | Độ khó | Ghi chú |
|---|---|---|
| Thông báo Windows (toast) khi app đóng | 4/5 | cần plugin native hoặc tiến trình nền; `CLAUDE.md` mục 8 đã cảnh báo plugin native kéo theo trình biên dịch C++ và hay lệch phiên bản |
| Ngày đến hạn của từng khoản | 2/5 | thêm cột và hiển thị; nhắc theo từng khoản thay vì theo cuối tháng |
| Số tiền khác nhau theo từng tháng (điện, nước) | 2/5 | nhập số tiền lúc tick thay vì dùng số mặc định; "Còn phải trả" của khoản chưa trả vẫn phải dùng số mặc định |
| Bỏ qua riêng một tháng đang chạy | 1/5 | thêm nút "Không cần trả tháng này" ở tháng hiện tại, ghi `waived` ngay |
