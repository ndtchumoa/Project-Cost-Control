# 05 — Bộ dữ liệu mẫu và bàn giao kiểm thử

Dùng tài liệu này để đối chiếu bộ dữ liệu có sẵn trong **v2.1 có icon**, hoặc để nhập lại trên infobase làm việc phục hồi từ **V0 Root** đã nạp cấu hình Git. Nhóm dùng `HelloWorld_v2.1.dt` từ kênh riêng để viết báo cáo. [Tài liệu 02](02-mo-hinh-1c-va-kiem-thu.md) mô tả quy tắc và các ca kiểm. [Tài liệu 03](03-phan-cong-va-ban-giao.md) ghi thành viên TV1–TV5 phụ trách từng ca và mốc bàn giao. [Tài liệu 04](04-huong-dan-thanh-vien.md) hướng dẫn phục hồi và chạy 1C.

- **Thứ tự:** TC-00 kiểm nền → TC-01 danh mục và phân công → TC-02 phiếu số đo → TC-03 hóa đơn → TC-04 ngân sách → TC-05 báo cáo. Tạo bản sao sau TC-05 để chạy TC-06–09.
- **Đơn vị:** tiền là VND nguyên đồng. Ví dụ, nhập `1000000` cho số tiền hiển thị `1.000.000`. Các trường tháng nghiệp vụ dùng ngày 01 của tháng. Ngày hóa đơn ở bảng TC-03 là trường `Date`.
- **Mã đối chiếu:** `US-xx`, `TBxxx`, `BP-...` và `PBxxx` là nhãn trong tài liệu. Ghi lại số chứng từ do 1C tạo để tìm khi chọn phiếu nguồn. Với hóa đơn, dùng `InvoiceNumber` để tra lại.
- **Tài khoản:** V0 Root có sẵn Admin, Accountant, Director, EngineerA/B/C và PMA/B/C. Thông tin đăng nhập mẫu nhận qua kênh riêng của đội. TC-00 bắt đầu với 11 đối tượng nghiệp vụ trống.

## TC-01 — Danh mục và phân công

Đăng nhập **Admin**. Mở **Usage Tracking → Projects** và **Usage Tracking → Services**. Mở **Billing and Allocation → Vendors**. Tạo đủ dự án trước khi mở **Project Budgeting → Project Assignments**.

| projects · Code | Description |
| --- | --- |
| A | Cổng bảo hành |
| B | Điều phối giao hàng |
| C | Đặt lịch |
| D | Báo cáo tồn kho |
| E | Xử lý hồ sơ |

| vendors · Code | Description |
| --- | --- |
| V001 | Hạ tầng Sao Bắc |
| V002 | Công cụ Lạc Việt |
| V003 | Dịch vụ API Nét |
| V004 | Lưu trữ Mộc |
| V005 | Giám sát Neo |

| services · Code | Description | UsageUnit |
| --- | --- | --- |
| S001 | Cloud | giờ máy |
| S002 | IDE | ghế |
| S003 | API | nghìn lượt gọi |
| S004 | Lưu trữ | GB-tháng |
| S005 | Giám sát | gói |

### Project Assignments

| project | Tài khoản để tra UUID | assignment role |
| --- | --- | --- |
| A | `EngineerA` | `TechnicalEmployee` |
| B | `EngineerB` | `TechnicalEmployee` |
| C | `EngineerC` | `TechnicalEmployee` |
| A | `PMA` | `ProjectManager` |
| B | `PMB` | `ProjectManager` |
| C | `PMC` | `ProjectManager` |
| D | `PMC` | `ProjectManager` |
| E | `PMC` | `ProjectManager` |

Chọn tham chiếu dự án ở ô **project**. Dán UUID dạng chuỗi của tài khoản tương ứng ở ô **user id**. Cả ba dòng của PMC dùng một UUID. Người nhập cần lấy UUID trong chính infobase đang sử dụng. Nếu tra bằng Designer, có thể đặt breakpoint trong [SessionModule](../src/cf/Ext/SessionModule.bsl), khởi chạy phiên gỡ lỗi bằng tài khoản cần tra và dùng **Evaluate Expression** tại breakpoint để xem `String(InfoBaseUsers.CurrentUser().UUID)`. Lặp cho sáu tài khoản trong bảng. Kết quả cần đủ **5 Projects, 5 Vendors, 5 Services và 8 ProjectAssignments**.

## TC-02 — Phiếu số đo UsageSubmissions

Mở **Usage Tracking → Usage Submissions**. Cả năm phiếu dùng **S001 Cloud**, có đơn vị gốc **giờ máy**. Hệ thống lưu đơn vị từ dịch vụ vào phiếu khi gửi. US-05 vẫn ở Draft nên trường UsageUnit trên phiếu còn trống. Kỹ sư tạo và lưu nháp trước. Sau khi gửi, đổi sang tài khoản PM tương ứng để xác nhận hoặc trả lại.

| Nhãn | Người lập | Project | ServiceMonth | UsageQuantity | SourceReference | Status cuối | Thao tác | Transitions |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| US-01 | EngineerA | A | 01/11/2026 | 70 | CLOUD-2026-11 | Confirmed | Gửi, PMA xác nhận | 2 |
| US-02 | EngineerB | B | 01/11/2026 | 30 | CLOUD-2026-11 | Confirmed | Gửi, PMB xác nhận | 2 |
| US-03 | EngineerA | A | 01/01/2027 | 20 | CLOUD-2027-01-A | Submitted | Gửi và giữ ở trạng thái chờ | 1 |
| US-04 | EngineerB | B | 01/01/2027 | 10 | CLOUD-2027-01-B | Returned | Gửi, PMB trả lại với lý do “Bổ sung bảng đo gốc” | 2 |
| US-05 | EngineerA | A | 01/02/2027 | 50 | CLOUD-2027-02-A | Draft | Lưu nháp | 0 |

Chỉ chọn **US-01 và US-02** làm nguồn TB004. Hai phiếu dùng chung mã bảng đo và có tổng **100 giờ máy**.

## TC-03 — Hóa đơn TechnologyBills

Đăng nhập **Accountant** và mở **Billing and Allocation → Technology Bills**. Mỗi hóa đơn có một dòng **BillLines**. Dấu **—** chỉ ô để trống. Kiểm tra xem trước TB004 rồi ghi sổ đủ năm hóa đơn.

| Nhãn | Date | ServiceMonth | Vendor | InvoiceNumber | Service | Amount (VND) | AllocationMethod | Project | SourceReference |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| TB001 | 25/10/2026 | 01/10/2026 | V003 | API-1026 | S003 | 1.000.000 | Direct | C | — |
| TB002 | 26/10/2026 | 01/10/2026 | V004 | LT-1026 | S004 | 800.000 | Direct | D | — |
| TB003 | 27/10/2026 | 01/10/2026 | V005 | GS-1026 | S005 | 600.000 | Direct | E | — |
| TB004 | 28/11/2026 | 01/11/2026 | V001 | CL-1126 | S001 | 10.000.000 | ByUsage | — | CLOUD-2026-11 |
| TB005 | 29/11/2026 | 01/11/2026 | V002 | IDE-1126 | S002 | 2.000.000 | Direct | A | — |

### Hai dòng UsageLines của TB004

Chọn dòng Cloud trong BillLines trước khi thêm hai dòng số đo. Dùng `LineKey` của dòng Cloud cho cả hai dòng, để biểu mẫu gán khóa theo dòng đang chọn.

| Project | UsageQuantity | SourceUsage | Phân bổ mong đợi (VND) |
| --- | --- | --- | --- |
| A | 70 | US-01 | 7.000.000 |
| B | 30 | US-02 | 3.000.000 |

Kiểm tra xem trước có **7.000.000 cho A**, **3.000.000 cho B**, chênh lệch **0**. Sau ghi sổ, **ProjectCosts** có 6 dòng. TB001–003 lần lượt ghi **1.000.000 cho C**, **800.000 cho D**, **600.000 cho E**. TB005 ghi **2.000.000 cho A**. Tổng tháng 10 là **2.400.000**, tháng 11 là **12.000.000**.

## TC-04 — Đề xuất và phiếu ngân sách tháng

Thao tác trong **Project Budgeting**. PM mở **Budget Proposals** để nhập và gửi đề xuất. Director dùng **Budget Proposals** để duyệt và **Project Budgets** để ghi hạn mức tháng.

### Nhập 25 đề xuất BudgetProposals

Mỗi hàng là một chứng từ riêng. PM tương ứng nhập **Project, BudgetMonth, Amount** và **Justification** theo mẫu “Hạn mức dịch vụ công nghệ dự án [mã] tháng [MM/YYYY]”. Ví dụ cho hàng đầu tiên, nhập “Hạn mức dịch vụ công nghệ dự án A tháng 08/2026”. PM gửi, sau đó **Director** duyệt. Cả 25 dòng dưới đây phải ở trạng thái **Approved** trước khi chọn làm nguồn ngân sách.

| Nhãn nguồn | BudgetMonth | Project | Người lập | Amount (VND) |
| --- | --- | --- | --- | --- |
| BP-202608-A | 01/08/2026 | A | PMA | 7.000.000 |
| BP-202608-B | 01/08/2026 | B | PMB | 3.500.000 |
| BP-202608-C | 01/08/2026 | C | PMC | 1.000.000 |
| BP-202608-D | 01/08/2026 | D | PMC | 800.000 |
| BP-202608-E | 01/08/2026 | E | PMC | 600.000 |
| BP-202609-A | 01/09/2026 | A | PMA | 7.500.000 |
| BP-202609-B | 01/09/2026 | B | PMB | 3.500.000 |
| BP-202609-C | 01/09/2026 | C | PMC | 1.000.000 |
| BP-202609-D | 01/09/2026 | D | PMC | 800.000 |
| BP-202609-E | 01/09/2026 | E | PMC | 600.000 |
| BP-202610-A | 01/10/2026 | A | PMA | 8.000.000 |
| BP-202610-B | 01/10/2026 | B | PMB | 4.000.000 |
| BP-202610-C | 01/10/2026 | C | PMC | 1.000.000 |
| BP-202610-D | 01/10/2026 | D | PMC | 700.000 |
| BP-202610-E | 01/10/2026 | E | PMC | 800.000 |
| BP-202611-A | 01/11/2026 | A | PMA | 8.500.000 |
| BP-202611-B | 01/11/2026 | B | PMB | 4.000.000 |
| BP-202611-C | 01/11/2026 | C | PMC | 1.200.000 |
| BP-202611-D | 01/11/2026 | D | PMC | 800.000 |
| BP-202611-E | 01/11/2026 | E | PMC | 600.000 |
| BP-202612-A | 01/12/2026 | A | PMA | 9.000.000 |
| BP-202612-B | 01/12/2026 | B | PMB | 4.500.000 |
| BP-202612-C | 01/12/2026 | C | PMC | 1.500.000 |
| BP-202612-D | 01/12/2026 | D | PMC | 900.000 |
| BP-202612-E | 01/12/2026 | E | PMC | 700.000 |

### Tạo 5 phiếu ProjectBudgets

Đăng nhập **Director**. Tạo một phiếu cho mỗi BudgetMonth. Mỗi phiếu có **5 BudgetLines** theo dự án A–E. Ở từng dòng, chọn **SourceProposal** đúng dự án và tháng ở bảng trên, rồi đối chiếu **Project** và **Amount** được điền từ nguồn.

| Nhãn | BudgetMonth | Các nguồn (A → E) | Tổng hạn mức (VND) |
| --- | --- | --- | --- |
| PB001 | 01/08/2026 | BP-202608-A, BP-202608-B, BP-202608-C, BP-202608-D, BP-202608-E | 12.900.000 |
| PB002 | 01/09/2026 | BP-202609-A, BP-202609-B, BP-202609-C, BP-202609-D, BP-202609-E | 13.400.000 |
| PB003 | 01/10/2026 | BP-202610-A, BP-202610-B, BP-202610-C, BP-202610-D, BP-202610-E | 14.500.000 |
| PB004 | 01/11/2026 | BP-202611-A, BP-202611-B, BP-202611-C, BP-202611-D, BP-202611-E | 15.100.000 |
| PB005 | 01/12/2026 | BP-202612-A, BP-202612-B, BP-202612-C, BP-202612-D, BP-202612-E | 16.600.000 |

Trước khi ghi PB004, chạy báo cáo tháng 11 để xác nhận A/B có chi phí và chưa có hạn mức. Sau ghi sổ, A có **8.500.000**, B có **4.000.000**. Bộ chuẩn có **25 đề xuất Approved**, **5 phiếu đã ghi sổ** và **25 dòng ApprovedBudgets**.

### Ba đề xuất tùy chọn để demo trạng thái

Các đề xuất này đứng ngoài 25 dòng chuẩn. Với BP-X02, tài liệu 02 quy định lý do trả lại. Căn cứ tạo phiếu dưới đây là giá trị mẫu để điền khi nhập.

| Nhãn | Project | BudgetMonth | Người lập | Amount (VND) | Justification | Thao tác và trạng thái cuối |
| --- | --- | --- | --- | --- | --- | --- |
| BP-X01 | A | 01/01/2027 | PMA | 9.000.000 | Kế hoạch Cloud và IDE cho đợt triển khai đầu năm | Gửi → Submitted |
| BP-X02 | B | 01/01/2027 | PMB | 4.500.000 | Dự trù số giờ Cloud tháng 01/2027 | Gửi, Director trả lại với lý do “Bổ sung căn cứ tăng số giờ Cloud” → Returned |
| BP-X03 | A | 01/02/2027 | PMA | 9.200.000 | Dự trù thêm tải chạy thử trong tháng 2 | Lưu nháp → Draft |

## TC-05 — Đối chiếu bộ chuẩn

| Báo cáo / tài khoản | Lọc kỳ | Kết quả mong đợi |
| --- | --- | --- |
| **Billing and Allocation → Reports → Bill Reconciliations** / Accountant | 10–11/2026 | 5 hóa đơn. Tổng nguồn và phân bổ cùng 14.400.000 VND, chênh lệch 0. |
| **Project Budgeting → Reports → Project Budget Comparisons** / Director | 08–12/2026 | 25 dòng tháng–dự án. Hạn mức 72.500.000, thực tế 14.400.000, còn lại 58.100.000 VND. |
| **Project Budgeting → Reports → Project Budget Comparisons** / PMA | 11/2026 | Thấy A. Chi phí 9.000.000, hạn mức 8.500.000, vượt 500.000 VND. B nằm ngoài phạm vi. |
| **Project Budgeting → Reports → Project Budget Comparisons** / PMB | 11/2026 | Thấy B. Chi phí 3.000.000, hạn mức 4.000.000, còn 1.000.000 VND. A nằm ngoài phạm vi. |

**Kiểm đếm:** Projects / Vendors / Services = **5 / 5 / 5**, ProjectAssignments = **8**, UsageSubmissions = **5**, TechnologyBills = **5**, BudgetProposals = **25** trong v2.1. Nếu thêm ba mẫu tùy chọn trên bản sao demo, tổng là **28**, ProjectBudgets = **5**, ProjectCosts = **6**, ApprovedBudgets = **25**, HistoricalSourceDocuments = **0**. ProjectCosts và ApprovedBudgets sinh từ ghi sổ. HistoricalSourceDocuments dành cho dữ liệu chuyển phiên bản.

## TC-06–09 — Dữ liệu kiểm thử trên bản sao

| Ca | Dữ liệu và thao tác | Kết quả mong đợi |
|---|---|---|
| TC-06 · PB-01 | Accountant hủy ghi TB004, bỏ cả dòng UsageLines của dự án B trên TB004, giữ US-02 ở Confirmed và giữ mã CLOUD-2026-11. Thử ghi sổ trực tiếp, sau đó xem trước. | Báo thiếu dự án B. TB004 ở nháp, không có dòng xem trước, 0 phát sinh TB004 và 4 phát sinh toàn hệ thống. |
| TC-06 · Hồi quy | Chọn lại US-01 và US-02. Xem trước, ghi sổ rồi ghi lại. Trên bản sao, thử thêm mã bảng đo không tồn tại `CLOUD-INVALID`. | TB004 có đúng 2 dòng 7.000.000 và 3.000.000, toàn hệ thống có 6 dòng. TB005 còn 2.000.000 cho A. Mã sai bị từ chối khi xem trước. |
| TC-07 · Quyền và vòng đời | EngineerA thử chọn B hoặc mở US-02. PMA thử mở hoặc xác nhận phiếu của B. Accountant thử đọc US-03. Director thử ghi hóa đơn. Với BP-X02 đang Submitted, dùng Director trả lại và đối chiếu Transitions. Nếu BP-X02 đã Returned, xem lại nhật ký. Nếu đội chưa nhập BP-X02, cho PMB tạo và gửi phiếu thử trên bản sao theo dòng BP-X02 ở bảng mẫu, rồi dùng Director trả lại với lý do trong bảng. | Thao tác ngoài quyền bị chặn. Lý do và người thao tác xuất hiện trong Transitions. |
| TC-08 · Hóa đơn trùng | Accountant tạo hóa đơn thử với Vendor V001, InvoiceNumber ` cl-1126 `, kỳ 11/2026. Có thể sao chép các trường hợp lệ của TB004 để thử lưu. | Hệ thống phát hiện trùng với CL-1126 sau chuẩn hóa. |
| TC-08 · Phiếu tháng trùng | Khi PB004 đang ghi sổ, Director thử ghi phiếu thứ hai cho 01/11/2026 với nguồn Approved hợp lệ. | Chặn ghi sổ vì tháng đã có phiếu. |
| TC-08 · Thiếu hạn mức | Hủy PB004 trên bản sao, ghi lại phiếu tháng với các dòng B–E, bỏ dòng A. | A còn chi phí 9.000.000 và hiện **Chưa có ngân sách**. |
| TC-08 · Hạn mức bằng 0 | Trên bản sao riêng, PMA tạo đề xuất A, kỳ 01/03/2027, Amount = 0, căn cứ “Kiểm thử hạn mức bằng 0”. Gửi, Director duyệt và ghi phiếu tháng bằng nguồn đó. Nếu thử thêm chi phí, dùng hóa đơn Direct cho A, cùng kỳ, Date = 05/03/2027, V002/S002, số `TC08-ZERO-0327`, Amount = 100. | Báo cáo ghi nhận hạn mức 0. Nếu đã ghi hóa đơn 100 VND, báo cáo thể hiện vượt hạn mức. |
| TC-09 · Làm tròn | Dùng kỳ 01/04/2027, dịch vụ S001, bảng đo `CLOUD-TC09-0427`. EngineerA/B/C tạo mỗi người một phiếu cho A/B/C, UsageQuantity = 1 giờ máy. PMA/PMB/PMC xác nhận tương ứng. Accountant tạo hóa đơn V001, Date = 05/04/2027, ServiceMonth = 01/04/2027, số `TC09-ROUND-0427`, một dòng ByUsage 100 VND và chọn đủ ba nguồn. | Xem trước A/B/C lần lượt **34/33/33 VND**, tổng 100 VND. |
| TC-09 · Hủy và ghi lại | Trên bản sao bộ chuẩn, hủy rồi ghi lại TB004 và PB004. | Hủy TB004 giảm 10.000.000 chi phí, ghi lại khôi phục 2 phát sinh. Hủy PB004 chỉ xóa 5 hạn mức tháng 11, ghi lại khôi phục tổng 25 dòng. |

Kỳ tháng 03–04/2027, các mã có tiền tố `TC08`/`TC09` và mã `CLOUD-INVALID` là giá trị cụ thể dành cho bản sao kiểm thử. Giữ bộ chuẩn TC-01–05 trên bản v2.1 dùng làm báo cáo. TV5 phục hồi `HelloWorld_v2.1.dt` vào infobase độc lập, ghi số đếm, kết quả báo cáo, tài khoản kiểm và ảnh hoặc nhật ký trước khi chốt. Các kết quả TC-08/09 trên v2 và phần hồi quy đã chạy trên v2.1 nằm trong [sổ kiểm thử](../qa/test-results.md). Dùng [mẫu ghi kết quả trong tài liệu 02](02-mo-hinh-1c-va-kiem-thu.md#4-mẫu-ghi-kết-quả-và-bàn-giao).
