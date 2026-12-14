# Hello, world! — Mô hình metadata 1C và bộ ca kiểm thử

## 1. Mốc cấu hình và cách dùng tài liệu

Trên Designer dùng tên kỹ thuật PascalCase của bảng dưới. Tên trường chuẩn của nền tảng gồm Code, Description, Ref, Number, Date, Posted, Period và Recorder tùy đối tượng. Tiền biểu diễn bằng VND, số nguyên. Số đo hỗ trợ 3 chữ số thập phân. Thành phần ngày của tháng nghiệp vụ chuẩn hóa về ngày đầu tháng. Ngày chứng từ có thể khác tháng dịch vụ.

**Bản dùng làm báo cáo:** cả nhóm phục hồi `HelloWorld_v2.1.dt` có icon từ kênh riêng của đội. Xem [hồ sơ v2.1](submission/index.md) và [sổ kết quả TC-00–09](../qa/test-results.md) để phân biệt mốc kiểm kỹ thuật và lần kiểm độc lập của TV5.

### Bản đồ metadata

```mermaid
flowchart LR
    Catalog["Projects · Vendors · Services"] --> Usage["UsageSubmissions"]
    Catalog --> Bills["TechnologyBills"]
    Catalog --> Proposals["BudgetProposals"]
    Access["ProjectAssignments · Roles"] --> Usage
    Access --> Proposals
    Access --> Reports["Hai báo cáo DCS"]
    Usage -->|"SourceUsage"| Bills
    Proposals -->|"SourceProposal"| Budgets["ProjectBudgets"]
    Bills -->|"Ghi sổ"| Costs["ProjectCosts"]
    Budgets -->|"Ghi sổ"| Limits["ApprovedBudgets"]
    Bills --> Reports
    Costs --> Reports
    Limits --> Reports
```

## 2. Metadata theo nhóm chức năng

### Nhóm A — Danh mục và phân hệ

| Metadata | Cấu trúc và mục đích | Quy tắc |
|---|---|---|
| Catalog.Projects | Code, Description, Ref. Một mục cho mỗi dự án chịu phí. | Dùng Ref khi liên kết, dùng Code khi hiển thị và xử lý thứ tự làm tròn. |
| Catalog.Vendors | Code, Description, Ref. Một mục cho mỗi nhà cung cấp. | Dùng cùng Vendor và InvoiceNumber chuẩn hóa để phát hiện hóa đơn trùng. |
| Catalog.Services | Code, Description, Ref, UsageUnit. | UsageUnit mô tả đơn vị gốc của số đo. Phiếu UsageSubmissions chụp đơn vị khi gửi. |
| Subsystem.UsageTracking | **Usage Tracking** gồm UsageSubmissions, Projects và Services. | Admin, Project Manager, Technical Employee. Dữ liệu dự án theo ProjectAssignments. |
| Subsystem.BillingAndAllocation | **Billing and Allocation** gồm TechnologyBills, UsageSubmissions, Services, Vendors và BillReconciliations. | Admin, Accountant, Director. Accountant và Director đọc nguồn số đo Confirmed. |
| Subsystem.ProjectBudgeting | **Project Budgeting** gồm BudgetProposals, ProjectBudgets, Projects, ProjectAssignments và ProjectBudgetComparisons. | Admin, Director, Accountant, Project Manager. Mỗi lệnh áp quyền riêng, Project Assignments hiện cho Admin. |
| CommonPicture của ba phân hệ | UsageTrackingIcon, BillingAndAllocationIcon, ProjectBudgetingIcon. | Icon của thanh phân hệ được lưu trong `src/cf/CommonPictures/`. |
| Language.English | Ngôn ngữ cấu hình hiện có. | Tên kỹ thuật bằng tiếng Anh, tài liệu và thông báo nghiệp vụ mô tả bằng tiếng Việt. |

### Nhóm B — Danh sách lựa chọn và vòng đời

| Enum | Giá trị | Nơi sử dụng |
|---|---|---|
| AllocationMethods | Direct, ByUsage | BillLines.AllocationMethod xác định cách chia tiền của từng dòng. |
| UsageSubmissionStatuses | Draft, Submitted, Returned, Confirmed | Phiếu số đo. Confirmed là trạng thái nguồn cho phân bổ. |
| BudgetProposalStatuses | Draft, Submitted, Returned, Approved | Đề xuất ngân sách. Approved là trạng thái nguồn cho ghi hạn mức. |
| ProjectAssignmentRoles | TechnicalEmployee, ProjectManager | Vai trò của tài khoản trong ProjectAssignments. |

Hai loại phiếu đầu vào đi theo luồng Draft → Submitted → Confirmed/Approved, hoặc Submitted → Returned → Submitted. Người lập sửa phiếu nháp hoặc phiếu bị trả lại. Người duyệt khác người lập. Phiếu đã xác nhận hoặc đã duyệt được đọc theo quyền và giữ nguyên làm căn cứ.

### Nhóm C — Chứng từ đầu vào và nhật ký

| Document | Trường đầu phiếu | Bảng dòng và kết quả |
|---|---|---|
| UsageSubmissions | Project, Service, ServiceMonth, UsageQuantity, UsageUnit, SourceReference, Status | Một phiếu cho một dự án–dịch vụ–tháng. Khi gửi cần số đo dương, bảng đo và đơn vị. Chỉ một phiếu Confirmed cho cùng dự án–dịch vụ–tháng. Một bảng đo chung có nhiều phiếu, mỗi phiếu của một dự án và dùng chung SourceReference. |
| BudgetProposals | Project, BudgetMonth, Amount, Justification, Status | Một đề xuất cho một dự án–tháng. Amount cho phép 0. Chỉ một đề xuất Approved cho cùng dự án–tháng. Duyệt giữ căn cứ để lập ProjectBudgets. |

Cả hai Document có CreatedBy, SubmittedBy, SubmittedAt, ReviewedBy, ReviewedAt và ReviewComment. Bảng **Transitions** chứa FromStatus, ToStatus, ActorId, ChangedAt và Reason. Draft → Submitted tạo một dòng. Trả lại tạo dòng tiếp theo và bắt buộc có lý do. Mỗi lần gửi lại hoặc duyệt thêm một dòng. ID tài khoản lấy từ người dùng 1C hiện hành.

### Nhóm D — Chứng từ tác động đến số liệu

| Document | Đầu phiếu | Chi tiết và khóa | Khi ghi sổ |
|---|---|---|---|
| TechnologyBills | Vendor, InvoiceNumber, ServiceMonth | **BillLines** gồm LineKey, Service, Amount, AllocationMethod, Project, SourceReference. **UsageLines** gồm LineKey, Project, UsageQuantity, SourceUsage. LineKey liên kết dòng số đo với dòng tiền trong cùng hóa đơn. | Kiểm số hóa đơn trùng theo nhà cung cấp. Direct nhận toàn bộ tiền vào Project. ByUsage so phiếu SourceUsage với tập Confirmed cùng dịch vụ–tháng–mã bảng đo. Kết quả ghi vào ProjectCosts. |
| ProjectBudgets | BudgetMonth | **BudgetLines** gồm Project, Amount và SourceProposal. Mỗi dự án có tối đa một dòng trong phiếu tháng. | Kiểm trạng thái Approved và khớp dự án, tháng, số tiền. Một chứng từ ghi sổ cho mỗi tháng. Ghi vào ApprovedBudgets, dùng SourceBudget để nhận diện dòng thuộc phiếu. |

Dòng Direct dùng Project và để trống SourceReference. Dòng ByUsage dùng SourceReference ở BillLines, để trống Project trên dòng tiền, và chọn SourceUsage cho từng dự án ở UsageLines. Cả xem trước và ghi sổ gọi cùng hàm tính chi phí. Khi hủy ghi sổ, chỉ xóa biến động thuộc đúng chứng từ. Ghi lại thay bộ biến động cũ của chứng từ đó.

### Nhóm E — Registers

| Metadata | Kiểu, khóa và trường | Ai ghi và ai đọc |
|---|---|---|
| InformationRegister.ApprovedBudgets | Độc lập, định kỳ tháng. Period + Project. Resource Amount, attribute SourceBudget. | ProjectBudgets ghi/hủy theo chủ sở hữu dòng. Báo cáo quản trị đọc hạn mức. |
| AccumulationRegister.ProjectCosts | Turnovers. Recorder là TechnologyBills, Period là tháng dịch vụ. Dimensions Project, Service. Resource Amount, attribute LineKey. | Hóa đơn ghi/hủy phát sinh. Hai báo cáo đọc để tổng hợp hoặc đối chiếu. |
| InformationRegister.ProjectAssignments | Độc lập, không định kỳ. Dimensions Project, UserId, AssignmentRole. | Admin cấp hoặc thu hồi phạm vi. RLS và máy chủ dùng UserId phiên hiện hành khi giới hạn thao tác. |
| InformationRegister.HistoricalSourceDocuments | Độc lập, không định kỳ. Dimension DocumentId kiểu chuỗi UUID chứng từ. | Phục vụ giữ tham chiếu cũ từ v2. V0 giữ metadata và register trống. Dữ liệu tạo từ TC dùng nguồn hợp lệ, không cần đánh dấu lịch sử. |

### Nhóm F — Quyền, chương trình và giao diện

| Metadata | Trách nhiệm |
|---|---|
| Roles Administrator, Accountant, Director | Toàn quyền quản trị; nghiệp vụ hóa đơn và báo cáo; hoặc duyệt ngân sách, ghi hạn mức và báo cáo quản trị theo vai trò tương ứng. |
| Roles TechnicalEmployee, ProjectManager | Quyền tác nghiệp và giới hạn dự án theo ProjectAssignments. Kiểm lại quyền trên máy chủ khi ghi hoặc đổi trạng thái. |
| SessionParameter.WorkflowUserId và SessionModule | Cung cấp định danh tài khoản của phiên cho kiểm phạm vi dữ liệu. |
| CommonModule.ProjectWorkflows | Kiểm trạng thái, quyền, chủ hồ sơ, điều kiện chuyển bước, dấu thời gian và dòng Transitions. Hỗ trợ nhận diện chứng từ lịch sử. |
| CommonModule.CostAllocations | Tính Direct và ByUsage. Kiểm tập dự án, đối chiếu phiếu nguồn, chia tỷ trọng, chia phần dư nguyên đồng và kiểm tổng. Dùng chung cho xem trước và ghi sổ. |
| Object modules của Document | Thực thi quy tắc khi lưu/ghi/hủy. Điều phối kiểm nguồn, khóa chứng từ hoặc dữ liệu liên quan và ghi register. |
| Managed Forms của hai phiếu và hai chứng từ đích | Hiển thị thông tin theo nghiệp vụ, lệnh gửi/duyệt/ghi sổ, bộ chọn nguồn và bảng xem trước trên hóa đơn. |

### Nhóm G — Báo cáo DCS

| Report | Nguồn | Khóa tổng hợp và kiểm tra |
|---|---|---|
| BillReconciliations | TechnologyBills.BillLines, ProjectCosts | Tổng riêng nguồn và phát sinh theo hóa đơn/dòng trước khi ghép. Chênh lệch = tiền nguồn − tiền phân bổ. Có thể đối chiếu hóa đơn chưa ghi sổ. |
| ProjectBudgetComparisons | ApprovedBudgets, ProjectCosts | Tổng theo tháng–dự án rồi ghép cả hai tập khóa. Còn lại = hạn mức − chi phí. Phân biệt thiếu hạn mức và hạn mức bằng 0. PM chỉ xem dữ liệu được cấp. |

## 3. Trình tự nạp dữ liệu theo TC

Khi tái lập dữ liệu, thực hiện TC-00 trên V0, sau đó nạp cấu hình Git để nhập TC-01 → TC-05 trên infobase làm việc. Khi kiểm bản dùng viết báo cáo, phục hồi v2.1 có sẵn bộ chuẩn. Dùng một bản sao riêng để chạy các ca TC-06–09 có thay đổi dữ liệu. Mã TB/PB/US/BP là nhãn kiểm. Với hóa đơn, tìm theo InvoiceNumber. Với ngân sách, tìm theo BudgetMonth. Các ca chạy theo vai trò lần lượt trong Training.

### TC-00 — Phục hồi V0 và kiểm nền

- **Người chạy:** TV1 cùng TV5, vào Designer để phục hồi, kiểm cấu hình và mở Enterprise bằng Admin.
- **Đầu vào:** V0 Root và infobase riêng mới. Ghi tên bản sao và ngày kiểm.
- **Mong đợi:** CheckConfig không báo lỗi. 3 Catalog, 4 Document và 4 register đều có 0 bản ghi. Có Admin, Accountant, Director, EngineerA/B/C và PMA/B/C. Ghi ảnh hoặc nhật ký trước khi nạp.
- **Kết quả mốc V0:** đã xác minh phục hồi, CheckConfig, 9 tài khoản mẫu và 11 đối tượng nghiệp vụ trống. Xem [phiếu TC-00](../qa/evidence/TC-00/tv1/ket-qua.md).

### TC-01 — Nạp danh mục và phân công

- **Người chạy:** Admin, TV1 thực hiện hoặc giám sát. Mở **Usage Tracking** cho Projects và Services, **Billing and Allocation** cho Vendors và **Project Budgeting → Project Assignments** cho phân công.

| Projects | Vendors | Services |
|---|---|---|
| A — Cổng bảo hành | V001 — Hạ tầng Sao Bắc | S001 — Cloud, giờ máy |
| B — Điều phối giao hàng | V002 — Công cụ Lạc Việt | S002 — IDE, ghế |
| C — Đặt lịch | V003 — Dịch vụ API Nét | S003 — API, nghìn lượt gọi |
| D — Báo cáo tồn kho | V004 — Lưu trữ Mộc | S004 — Lưu trữ, GB-tháng |
| E — Xử lý hồ sơ | V005 — Giám sát Neo | S005 — Giám sát, gói |

Tạo tám dòng **ProjectAssignments**. Gán EngineerA → A, EngineerB → B, EngineerC → C với TechnicalEmployee. Gán PMA → A, PMB → B, PMC → C, D và E với ProjectManager. Dùng UUID thật của người dùng trong infobase được phục hồi. Giữ PMA chỉ thuộc A khi kiểm quyền chéo. PMC quản lý C–E giúp lập đề xuất cho đủ năm dự án.

**Mong đợi:** 5 mục trong mỗi Catalog và 8 dòng ProjectAssignments. PMA thấy A, PMB thấy B, PMC thấy C/D/E, EngineerA thấy A trong phạm vi thao tác.

### TC-02 — Nạp năm phiếu số đo

Mở **Usage Tracking → Usage Submissions** bằng tài khoản kỹ sư hoặc PM theo bảng.

| Nhãn | Kỹ sư / người xử lý | Dự án, tháng, dịch vụ | Số đo và mã bảng | Trạng thái sau ca |
|---|---|---|---|---|
| US-01 | EngineerA / PMA | A, 11/2026, S001 | 70 giờ, CLOUD-2026-11 | Confirmed |
| US-02 | EngineerB / PMB | B, 11/2026, S001 | 30 giờ, CLOUD-2026-11 | Confirmed |
| US-03 | EngineerA | A, 01/2027, S001 | 20 giờ, CLOUD-2027-01-A | Submitted |
| US-04 | EngineerB / PMB | B, 01/2027, S001 | 10 giờ, CLOUD-2027-01-B | Returned, lý do “Bổ sung bảng đo gốc” |
| US-05 | EngineerA | A, 02/2027, S001 | 50 giờ, CLOUD-2027-02-A | Draft |

Lưu nháp trước khi gửi. Đăng xuất kỹ sư, đăng nhập PM để xác nhận/trả lại. **Mong đợi:** 5 phiếu, hai phiếu Cloud tháng 11 chọn được trong nghiệp vụ phân bổ. Mỗi phiếu Confirmed hoặc Returned có 2 dòng Transitions. Submitted có 1 dòng và Draft có 0 dòng.

### TC-03 — Nạp và ghi sổ năm hóa đơn

Accountant mở **Billing and Allocation → Technology Bills**.

| Nhãn | Ngày chứng từ | Kỳ dịch vụ | Nhà cung cấp, số hóa đơn | Dịch vụ, tiền VND | Tiêu thức |
|---|---|---|---|---|---|
| TB001 | 25/10/2026 | 10/2026 | V003, API-1026 | S003, 1.000.000 | Direct → C |
| TB002 | 26/10/2026 | 10/2026 | V004, LT-1026 | S004, 800.000 | Direct → D |
| TB003 | 27/10/2026 | 10/2026 | V005, GS-1026 | S005, 600.000 | Direct → E |
| TB004 | 28/11/2026 | 11/2026 | V001, CL-1126 | S001, 10.000.000 | ByUsage, CLOUD-2026-11 → US-01 và US-02 |
| TB005 | 29/11/2026 | 11/2026 | V002, IDE-1126 | S002, 2.000.000 | Direct → A |

**Mong đợi:** Accountant xem trước TB004 ra A/B = 7/3 triệu, chênh lệch 0. Ghi đủ 5 hóa đơn sinh 6 phát sinh ProjectCosts. Tổng chi phí 14,4 triệu. Kiểm tháng 10 là 2,4 triệu, tháng 11 là 12 triệu.

### TC-04 — Nạp đề xuất, phê duyệt và ghi hạn mức

Trong **Project Budgeting → Budget Proposals**, tạo **25 BudgetProposals** theo ma trận. Mỗi ô là một đề xuất riêng. PMA lập A, PMB lập B, PMC lập C/D/E. Căn cứ nhập theo mẫu “Hạn mức dịch vụ công nghệ dự án [mã] tháng [kỳ]”. PM gửi, Director duyệt. Director sau đó mở **Project Budgeting → Project Budgets** và tạo 5 ProjectBudgets, mỗi phiếu gồm 5 dòng SourceProposal đúng tháng.

| Phiếu tháng | BudgetMonth | A | B | C | D | E |
|---|---|---:|---:|---:|---:|---:|
| PB001 | 08/2026 | 7.000.000 | 3.500.000 | 1.000.000 | 800.000 | 600.000 |
| PB002 | 09/2026 | 7.500.000 | 3.500.000 | 1.000.000 | 800.000 | 600.000 |
| PB003 | 10/2026 | 8.000.000 | 4.000.000 | 1.000.000 | 700.000 | 800.000 |
| PB004 | 11/2026 | 8.500.000 | 4.000.000 | 1.200.000 | 800.000 | 600.000 |
| PB005 | 12/2026 | 9.000.000 | 4.500.000 | 1.500.000 | 900.000 | 700.000 |

Đối với PB004, kiểm ngay sau khi CFO duyệt các nguồn và trước khi ghi phiếu tháng. Báo cáo thấy chi phí A/B nhưng trạng thái chưa có ngân sách. Sau ghi sổ, A có 8,5 triệu và B có 4 triệu. Tổng kế hoạch cả kỳ là 72,5 triệu. **Mong đợi:** 25 đề xuất Approved, 5 ngân sách đã ghi sổ và 25 dòng ApprovedBudgets.

Ba mẫu đề xuất sau bổ sung nếu cần trình diễn trạng thái chờ, trả lại và nháp. Các phiếu này đứng riêng với bộ 25 đề xuất đã dùng cho ngân sách.

| Nhãn | Dự án, tháng, người lập | Số tiền | Trạng thái và căn cứ |
|---|---|---:|---|
| BP-X01 | A, 01/2027, PMA | 9.000.000 | Submitted. “Kế hoạch Cloud và IDE cho đợt triển khai đầu năm”. |
| BP-X02 | B, 01/2027, PMB | 4.500.000 | Returned bởi Director. Lý do “Bổ sung căn cứ tăng số giờ Cloud”. |
| BP-X03 | A, 02/2027, PMA | 9.200.000 | Draft. “Dự trù thêm tải chạy thử trong tháng 2”. |

### TC-05 — Chạy hai báo cáo và chốt bộ chuẩn

| Báo cáo, tài khoản | Kỳ và kết quả mong đợi |
|---|---|
| **Billing and Allocation → Reports → Bill Reconciliations**, Accountant | 10–11/2026, 5 hóa đơn. Tổng nguồn và phân bổ cùng 14,4 triệu, chênh lệch 0. |
| **Project Budgeting → Reports → Project Budget Comparisons**, Director | 08–12/2026, 25 dòng tháng–dự án. Hạn mức 72,5 triệu, thực tế 14,4 triệu, còn lại 58,1 triệu. |
| **Project Budgeting → Reports → Project Budget Comparisons**, PMA | 11/2026, dự án A có 9 triệu trên 8,5 triệu, vượt 500.000 VND. Dự án B nằm ngoài phạm vi. |
| **Project Budgeting → Reports → Project Budget Comparisons**, PMB | 11/2026, dự án B có 3 triệu trên 4 triệu, còn 1 triệu VND. Dự án A nằm ngoài phạm vi. |

Đối chiếu Catalog 5/5/5, Document 5 hóa đơn + 5 ngân sách + 5 số đo + 25 đề xuất (28 nếu nạp thêm ba mẫu tùy chọn), ProjectCosts = 6, ApprovedBudgets = 25, ProjectAssignments = 8. HistoricalSourceDocuments ở 0 trên luồng tạo mới từ V0. Register này dành cho dữ liệu chuyển phiên bản. Nếu BTC áp chỉ tiêu tối thiểu 5 dòng cho cả register chuyển tiếp nội bộ, TV5 xác nhận cách tính với BTC trước khi khóa hồ sơ.

### TC-06 — PB-01 thiếu dự án B

Accountant thao tác với TB004 trong **Billing and Allocation → Technology Bills** trên bản sao kiểm thử.

- **Tiền điều kiện:** Bản sao sau TC-05, đăng nhập Accountant. TB004 đã ghi sổ, hai phiếu 70/30 giờ ở Confirmed.
- **Thao tác:** Hủy ghi sổ TB004. Giữ bảng đo CLOUD-2026-11 và phiếu B ở Confirmed. Bỏ dòng SourceUsage của B trên hóa đơn. Thử ghi sổ trực tiếp trước khi xem trước. Sau đó bấm Xem trước.
- **Mong đợi:** Hệ thống báo “Dòng 1: thiếu dự án B trong bảng đo CLOUD-2026-11.” TB004 nháp, không ra dòng xem trước, 0 phát sinh của TB004 và 4 phát sinh toàn hệ thống.
- **Hồi quy:** Chọn lại A/B đầy đủ, xem trước và ghi sổ. A = 7 triệu, B = 3 triệu. Ghi lại vẫn có đúng 2 phát sinh TB004, tổng 6 phát sinh. TB005 vẫn 2 triệu cho A. Đổi mã bảng đo sang mã không tồn tại trên bản sao và kiểm từ chối xem trước.
- **Kết quả hồi quy:** đã đạt kiểm kỹ thuật trên v2.1 trước icon. Xem [TC-06 trong sổ kiểm thử](../qa/test-results.md). TV5 kiểm lại trên bản sao của v2.1 có icon.

### TC-07 — Quyền và vòng đời

EngineerA thử chọn dự án B hoặc mở phiếu của EngineerB. PMA thử mở hoặc xác nhận số đo B. Accountant thử đọc nguồn chưa xác nhận. Director thử ghi hóa đơn. Director trả lại BP-X02 kèm lý do nếu mẫu tùy chọn đã được nhập, hoặc tạo một đề xuất thử trên bản sao. **Mong đợi:** các thao tác ngoài quyền bị chặn. Lý do và người thao tác có trong Transitions. Dùng từng phiên đăng nhập để lưu bằng chứng.

### TC-08 — Trùng nguồn và hạn mức thiếu hoặc bằng 0

- Accountant thử lưu hóa đơn cùng V001 với số ` cl-1126 `. Kỳ vọng trùng sau chuẩn hóa.
- Director thử ghi một ProjectBudgets khác tháng 11/2026 với đề xuất hợp lệ. Kỳ vọng bị chặn vì tháng đã có chứng từ ghi sổ.
- Trên bản sao, hủy PB004, tạo và ghi lại phiếu tháng với các đề xuất hiện hành nhưng bỏ dòng A. Kiểm A còn chi phí 9 triệu và hiện **Chưa có ngân sách**. Trên bản sao riêng, dùng một dự án–tháng thử chưa có đề xuất Approved, duyệt và ghi hạn mức 0. Báo cáo thể hiện số 0 là hạn mức đã cấp. Nếu có chi phí dương thì trạng thái là Vượt hạn mức.

### TC-09 — Làm tròn, hủy/ghi lại và xuất bản

- **Làm tròn:** trên bản sao, dùng tháng thử độc lập. Tạo ba phiếu đã xác nhận cho A/B/C cùng một mã bảng đo và cùng số đo 1. Tạo hóa đơn thử 100 VND, xem trước. Kỳ vọng A/B/C = 34/33/33 VND.
- **Hủy và ghi lại:** thử TB004 và PB004 trên bản sao. Hủy TB004 làm chi phí giảm đúng 10 triệu, ghi lại phục hồi 2 dòng. Hủy PB004 chỉ xóa 5 hạn mức tháng 11. Ghi lại khôi phục đủ 25 hạn mức.
- **Chốt:** TV5 nhận riêng tệp `HelloWorld_v2.1.dt`, phục hồi vào infobase độc lập và đối chiếu số đếm. Chạy hai báo cáo trên bản dùng viết PDF. Kiểm quyền và PB-01 trên bản sao riêng, rồi cập nhật [sổ TC-00–09](../qa/test-results.md).

## 4. Mẫu ghi kết quả và bàn giao

| TC | Phiên bản .dt / infobase | Tài khoản và dữ liệu dùng | Thực tế | Kết luận | Bằng chứng | Người kiểm |
|---|---|---|---|---|---|---|
| TC-... | | | | Đạt / Không đạt / Chưa chạy | Ảnh hoặc log có kỳ và mã hồ sơ | |

Ghi số đếm, số tiền và trạng thái thực tế. Khi một ca âm làm lệch dữ liệu bộ chuẩn, dùng lại bản sao sau TC-05 để chuẩn bị hồ sơ. PDF báo cáo kết quả của bản nộp đã nạp dữ liệu. V0 giữ vai trò bản khởi tạo để cả đội có chung cấu hình.

