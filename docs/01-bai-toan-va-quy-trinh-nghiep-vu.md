# Hello, world! — Kiểm soát chi phí công nghệ theo dự án trên 1C

## 1. Doanh nghiệp, vấn đề và câu hỏi nghiên cứu

### Bối cảnh vận hành

Hello, world! là công ty phần mềm giả lập tại Hà Nội, có 12 người và 5 dự án mẫu. Chín kỹ sư có thể tham gia nhiều dự án. Trưởng kỹ thuật kiêm quản lý dự án (PM), kế toán tiếp nhận hóa đơn và giám đốc đảm nhiệm chức năng CFO. Tài khoản Admin quản trị hệ thống. Ba cặp tài khoản kỹ sư và PM A/B/C dùng để minh họa và kiểm thử cách 1C tách phạm vi dự án.

Công ty trả tiền cho Cloud, IDE, API và các dịch vụ công nghệ khác. Một số hóa đơn chỉ phục vụ một dự án. Một hóa đơn Cloud có thể bao gồm số giờ máy của nhiều dự án. Kỹ sư nắm bảng đo, PM chịu trách nhiệm xác nhận phần của dự án, kế toán nắm số tiền phải phân bổ và CFO quyết định hạn mức. Nếu các bước dùng bảng tính rời rạc, việc đối chiếu cuối kỳ dễ gặp ba vấn đề.

| Vấn đề | Hệ quả | Căn cứ cần có trên hệ thống |
|---|---|---|
| Số đo kỹ thuật và hóa đơn không liên kết | Kế toán có thể chọn thiếu dự án nhưng tổng tiền chia vẫn bằng hóa đơn. | Tập phiếu số đo đã xác nhận, cùng mã bảng đo, dịch vụ và tháng của dòng hóa đơn. |
| Đề xuất và hạn mức bị dùng lẫn | Báo cáo có thể cho thấy ngân sách dù CFO chưa ghi hạn mức tháng. | Đề xuất, quyết định duyệt và chứng từ ngân sách ghi sổ phải truy ngược được. |
| Chỉ tiêu chi phí được tổng hợp từ nhiều nguồn | Người quản lý khó biết chênh lệch đến từ hóa đơn nào hoặc dự án có thật sự được cấp hạn mức. | Chi phí lấy từ phát sinh ghi sổ, hạn mức lấy từ phiếu ngân sách tháng và cả hai ghép theo dự án–tháng. |

### Câu hỏi nghiên cứu và cách kiểm chứng

Đây là nghiên cứu thiết kế ứng dụng trên một doanh nghiệp giả lập. Kết quả được kiểm chứng bằng bộ dữ liệu kiểm soát, ca thao tác theo vai trò và đối chiếu số kỳ vọng với phát sinh trong 1C.

| Câu hỏi | Cách kiểm chứng | Tiêu chí đạt |
|---|---|---|
| **CH1. Làm sao chia một khoản chi phí dùng chung đúng dự án và truy lại căn cứ?** | Dùng TB004 trị giá 10 triệu, bảng đo Cloud có A = 70 và B = 30 giờ. Thử cả đủ A/B, bỏ B và đổi sang mã bảng đo không tồn tại. | Đủ A/B ra 7/3 triệu. Thiếu B bị nêu tên ở xem trước và bị chặn khi ghi sổ trực tiếp. Tổng đúng tiền nguồn và đúng tập dự án. |
| **CH2. Thời điểm nào ngân sách có hiệu lực đối với báo cáo?** | Cho PM gửi đề xuất, CFO duyệt, quan sát báo cáo rồi ghi sổ ProjectBudgets và chạy lại. | Trước khi ghi sổ, hạn mức chưa vào register. Sau ghi sổ, hạn mức đúng dự án–tháng, liên kết về đúng đề xuất. |
| **CH3. Có thể chia quyền mà vẫn truy nguyên được dữ liệu không?** | Đăng nhập bằng EngineerA, PMA, Accountant và Director. So danh sách, thao tác mở trực tiếp và kết quả báo cáo khi chọn A/B. | Người dùng thao tác đúng vai trò. PMA thấy số liệu dự án A, kế toán dùng nguồn đã xác nhận, CFO xem toàn công ty. Mỗi lượt gửi, trả lại hoặc duyệt có dấu vết. |
| **CH4. Bản sao lưu có tái tạo kết quả từ đầu không?** | Phục hồi V0 vào infobase mới, nhập dữ liệu theo các ca trong file 02, xuất bản có dữ liệu rồi phục hồi lại. | V0 có 0 bản ghi nghiệp vụ. Bản đã nạp tái tạo đủ 5 hóa đơn, 5 phiếu ngân sách, 6 phát sinh chi phí và 25 hạn mức. Hai báo cáo khớp số kỳ vọng. |

### Phạm vi và phương pháp thiết kế

- **Đơn vị phân tích:** chi phí công nghệ của một dự án trong một tháng dương lịch. Hạn mức bằng VND nguyên đồng. Số đo có tối đa 3 chữ số thập phân và dùng đơn vị của dịch vụ.
- **Phân tích quy trình theo tác nhân:** xác định ai tạo dữ liệu, ai xác nhận, ai ghi sổ và ai đọc kết quả. Dùng trạng thái nghiệp vụ cho phiếu đầu vào và trạng thái ghi sổ cho chứng từ tác động đến register.
- **Ánh xạ sang metadata 1C:** danh mục giữ tham chiếu chuẩn, chứng từ giữ nghiệp vụ và căn cứ, register lưu số liệu dùng để đối chiếu, báo cáo DCS trình bày theo vai trò. Dự án–tháng là khóa chung cho báo cáo. Mã bảng đo–dịch vụ–tháng xác định phạm vi phân bổ.
- **Kiểm chứng qua ca dương, ca âm và ca hồi quy:** kiểm luồng đúng, thiếu dự án, sai phạm vi quyền, nhầm kỳ, thiếu hạn mức, ghi lại và hủy ghi sổ. Đối chiếu cả tổng tiền lẫn từng dự án và tham chiếu chứng từ.
- **Quản lý phiên bản:** V0 Root do TV1 chia sẻ qua kênh riêng của đội. Xem [hướng dẫn thành viên](04-huong-dan-thanh-vien.md#3-khôi-phục-v0-và-chạy-thử) để khôi phục bản gốc và nhập lại từng ca.

Phạm vi nghiệp vụ gồm phân bổ chi phí công nghệ, phê duyệt ngân sách và báo cáo theo dự án. Lương, hợp đồng, nghiệm thu khách hàng, công nợ, WIP, giá vốn và dự báo là hướng mở rộng nội bộ.

## 2. Đối tượng quản lý và nguồn dữ liệu

| Đối tượng trong doanh nghiệp | Nơi nhập hoặc sinh dữ liệu | Người sở hữu nội dung | Số liệu sử dụng ở đâu |
|---|---|---|---|
| Dự án, nhà cung cấp, dịch vụ | Projects, Vendors, Services | Admin và kế toán theo quyền | Các bộ chọn trên chứng từ và tham số báo cáo |
| Quyền theo dự án | ProjectAssignments | Admin | Hồ sơ người dùng được thấy và dự án được phép thao tác |
| Bảng đo kỹ thuật | UsageSubmissions và lịch sử Transitions | Kỹ sư lập, PM xác nhận | Nguồn SourceUsage của dòng phân bổ |
| Hóa đơn nguồn | TechnologyBills, BillLines và UsageLines | Kế toán | Số tiền nguồn, căn cứ và phát sinh theo ProjectCosts |
| Đề xuất ngân sách | BudgetProposals và lịch sử Transitions | PM lập, CFO duyệt | Nguồn SourceProposal của phiếu ngân sách |
| Hạn mức được ghi sổ | ProjectBudgets và ApprovedBudgets | CFO | So ngân sách với chi phí theo dự án–tháng |

Mỗi trường tham chiếu giữ mã nội bộ của đối tượng 1C. Mã A, B, TB004 hoặc PB004 trong tài liệu dùng để đối chiếu khi chạy ca kiểm. Số chứng từ thực tế do hệ thống cấp.

## 3. Quy trình nghiệp vụ và luồng dữ liệu

```mermaid
flowchart LR
    A["Kỹ sư lập số đo"] --> B["PM xác nhận phiếu"]
    B --> C["Kế toán chọn bảng đo trên hóa đơn"]
    C --> D["Kiểm đủ dự án và phân bổ"]
    D --> E["Ghi ProjectCosts"]
    F["PM đề xuất hạn mức"] --> G["CFO duyệt đề xuất"]
    G --> H["CFO ghi sổ phiếu ngân sách"]
    H --> I["Ghi ApprovedBudgets"]
    C --> J["Đối chiếu hóa đơn"]
    E --> J
    E --> K["So ngân sách và thực tế"]
    I --> K
```

### Luồng A. Từ bảng đo đến chi phí dự án

1. Kỹ sư ghi dự án, dịch vụ, tháng, số đo và mã bảng đo. Với Cloud tháng 11/2026, EngineerA lập 70 giờ cho A và EngineerB lập 30 giờ cho B, cùng mã `CLOUD-2026-11`. Phiếu đi từ Nháp sang Đã gửi. Nếu PM trả lại, kỹ sư sửa và gửi lại. Chỉ phiếu đã xác nhận được dùng làm nguồn phân bổ.
2. Kế toán lập hóa đơn theo nhà cung cấp, số hóa đơn và tháng dịch vụ. Với dòng **trực tiếp**, ghi toàn bộ số tiền cho dự án được chọn. Với dòng **theo mức sử dụng**, chọn mã bảng đo và dẫn từng dòng về phiếu SourceUsage đã xác nhận.
3. Khi xem trước, máy chủ tra các phiếu Confirmed thuộc cùng mã bảng đo, dịch vụ và tháng. Hệ thống đối chiếu tập dự án, phiếu nguồn và lượng dùng. Nếu thiếu B, hệ thống báo thiếu dự án B. Nếu đủ, hệ thống tính tỷ trọng, làm tròn về VND nguyên đồng và kiểm tổng bằng số tiền gốc.
4. Ghi sổ chạy lại kiểm tra phía máy chủ trước khi ghi ProjectCosts. Ghi lại thay phát sinh của hóa đơn đó. Hủy ghi sổ xóa phát sinh tương ứng. Dòng chi phí trực tiếp vẫn theo cùng nguyên tắc ghi và hủy.
5. Kế toán dùng BillReconciliations để so nguồn và phát sinh. Cùng số tổng khớp, cần có đúng dự án và số tiền từng dự án. Vượt ngân sách được phản ánh trên báo cáo; hóa đơn đã phát sinh vẫn được ghi nhận.

**Công thức.** Phân bổ lý thuyết của một dự án bằng tiền dòng hóa đơn nhân số đo dự án rồi chia cho tổng số đo thuộc phạm vi. Hệ thống lấy phần nguyên, chia từng đồng dư theo phần lẻ giảm dần và dùng mã dự án khi phần lẻ bằng nhau. Với 10 triệu và tỷ trọng 70/30, A chịu 7 triệu, B chịu 3 triệu.

### Luồng B. Từ đề xuất đến hạn mức

1. PM lập BudgetProposals cho từng dự án–tháng, nhập số tiền và căn cứ. Phiếu đã gửi chuyển sang CFO. CFO có thể trả lại có lý do hoặc duyệt.
2. CFO lập một ProjectBudgets theo tháng, mỗi dòng trỏ tới một đề xuất đã duyệt của dự án. Khi ghi sổ, máy chủ kiểm dự án, tháng và số tiền khớp phiếu nguồn. Một tháng có một phiếu ngân sách đã ghi sổ.
3. ApprovedBudgets lưu hạn mức từng dự án–tháng và tham chiếu phiếu tháng sở hữu dòng. Báo cáo nhận hạn mức ở bước này. Việc CFO duyệt một đề xuất chưa tạo phát sinh hạn mức.
4. ProjectBudgetComparisons cộng chi phí và hạn mức theo cùng khóa dự án–tháng. Có hạn mức thì cột còn lại bằng hạn mức trừ chi phí. Hạn mức bằng 0 và không có hạn mức là hai tình huống riêng. Báo cáo lấy cả nhóm chỉ có hạn mức và nhóm chỉ có chi phí.

### Từ phát sinh đến quyết định

| Ví dụ | Chi phí thực tế tháng 11 | Hạn mức ghi sổ | Kết luận quản trị |
|---|---:|---:|---|
| A | 7.000.000 Cloud + 2.000.000 IDE = 9.000.000 | 8.500.000 | Vượt 500.000 VND. CFO và PM kiểm lại hai nguồn chi phí. |
| B | 3.000.000 Cloud | 4.000.000 | Còn 1.000.000 VND. PM theo dõi phát sinh bổ sung của dự án. |

## 4. Tính năng theo người dùng

| Vai trò | Phân hệ v2.1 | Cụm thao tác và kết quả |
| --- | --- | --- |
| Nhân viên kỹ thuật | **Usage Tracking** | Chọn dự án được giao, lập và gửi số đo, theo dõi trạng thái hoặc lý do phiếu bị trả lại. |
| PM | **Usage Tracking**, **Project Budgeting** | Xác nhận hoặc trả lại số đo, gửi đề xuất hạn mức, xem báo cáo trong phạm vi dự án được giao. |
| Kế toán | **Billing and Allocation**, **Project Budgeting** | Nhập hóa đơn, dùng nguồn Confirmed, ghi/hủy ghi sổ, đối chiếu phân bổ và xem hạn mức theo quyền. |
| CFO (Director) | **Project Budgeting**, **Billing and Allocation** | Duyệt đề xuất, ghi hạn mức, xem báo cáo ngân sách và đối chiếu hóa đơn. |
| Admin | Cả ba phân hệ | Quản trị danh mục và thiết lập **Project Assignments** trong **Project Budgeting**. |

## 5. Báo cáo và diễn giải chỉ tiêu

| Nhóm | Báo cáo | Cách đọc |
|---|---|---|
| Tác nghiệp | **Billing and Allocation → Reports → Bill Reconciliations** cho kế toán và CFO theo quyền | Chọn kỳ dịch vụ. Kiểm tiền nguồn, tiền đã phân bổ và chênh lệch từng hóa đơn. Hóa đơn nháp có thể hiện tiền nguồn dù chưa sinh phát sinh. |
| Quản trị | **Project Budgeting → Reports → Project Budget Comparisons** cho CFO, PM và kế toán theo quyền | Chọn kỳ và dự án. Kiểm hạn mức, chi phí và phần còn lại. Số âm là vượt hạn mức. Kết quả của PM chỉ dùng các dự án được phân công. |

Chỉ tiêu còn lại là phần hạn mức công nghệ sau chi phí ghi nhận. Số liệu phục vụ điều hành ngân sách dự án theo tháng.

## 6. Phân quyền và trách nhiệm dữ liệu

| Role 1C | Tài khoản minh họa | Nguyên tắc |
|---|---|---|
| Administrator | Admin | Quản trị toàn hệ thống, thiết lập phân công. |
| TechnicalEmployee | EngineerA/B/C | Lập phiếu của mình cho dự án được giao. Sửa khi nháp hoặc bị trả lại. |
| ProjectManager | PMA/B/C | Xử lý số đo, lập đề xuất và xem báo cáo trong phạm vi dự án. |
| Accountant | Accountant | Quản lý chi phí, dùng phiếu số đo đã xác nhận và xem hạn mức. |
| Director | Director | Thực hiện chức năng CFO, duyệt đề xuất và ghi sổ hạn mức. |

Tài khoản mẫu được giữ trong V0. Phạm vi dự án được nạp lại qua ProjectAssignments theo TC-01. Luồng từ vai trò tới báo cáo được kiểm cả ở danh sách, mở trực tiếp và truy vấn dữ liệu.

## 7. Kết quả, bằng chứng và cách tái lập

Kết quả hồi quy v2.1 ghi nhận năm hóa đơn có tổng nguồn và phân bổ đều bằng **14,4 triệu đồng**. Hạn mức **72,5 triệu đồng**, còn lại **58,1 triệu đồng**. Tháng 11, A vượt **500.000 đồng**, B còn **1 triệu đồng**. Trong PB-01, Accountant thử bỏ B và bị chặn. Thêm lại B rồi ghi lại TB004 cho đúng hai phát sinh **7/3 triệu đồng**. Xem [sổ TC-00–09](../qa/test-results.md) để tra mốc kiểm và phần còn chờ TV5 xác nhận.

Bản V0 phục vụ tái lập từ đầu. Đội nhập danh mục và phân công (TC-01), phiếu số đo (TC-02), hóa đơn (TC-03), rồi đề xuất và phiếu ngân sách (TC-04). Sau đó chạy báo cáo đối chiếu (TC-05). Các bảng nhập nằm trong [bộ dữ liệu mẫu](05-du-lieu-mau-va-ban-giao.md). **v2.1 có icon** là bản cả nhóm dùng để trình diễn, chụp ảnh và viết PDF. Nhận tệp `HelloWorld_v2.1.dt` qua kênh riêng của đội. [Hồ sơ bàn giao](submission/index.md) ghi phiên bản, SHA-256 và cách đối chiếu cặp tệp.
