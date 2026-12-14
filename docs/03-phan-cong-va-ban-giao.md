# Hello, world! — Phân công và bàn giao cho đội 5 người

## 1. Mốc làm việc và cách phối hợp

Trưởng nhóm tích hợp và quản trị cấu hình. Bốn thành viên còn lại dùng ký hiệu TV2–TV5 để đội thay bằng tên thật khi chốt phân công.

| Bản làm việc | Chủ sở hữu | Mục đích |
|---|---|---|
| V0 Root | TV1 | Mốc phục hồi cấu hình cho cả đội. Giữ riêng bản gốc. |
| Infobase cá nhân | TV1–TV5 | Thử theo phân hệ hoặc kiểm lại thao tác mà không ảnh hưởng bộ mẫu chung. |
| Infobase tích hợp | TV1 | Nhận dữ liệu và thay đổi đã kiểm theo thứ tự TC, dùng tạo bản chuẩn. |
| Bản sao kiểm thử | TV5 | Ca âm, quyền chéo, hủy/ghi lại và hồi quy. |
| v2.1 có icon | TV1 chia sẻ riêng, TV5 nghiệm thu | Cả nhóm phục hồi `HelloWorld_v2.1.dt` vào infobase riêng để chạy báo cáo, chụp ảnh và viết PDF. Xem [hồ sơ bàn giao](submission/index.md). |

Ghi nhận mọi thay đổi về cấu hình và quy tắc nghiệp vụ cùng tên đối tượng, lý do, ca kiểm và người có thể xác minh. Dữ liệu mẫu do đội nạp qua chức năng Enterprise theo TC. Training chạy lần lượt theo tài khoản khi dùng chung infobase.

## 2. Nhiệm vụ và đầu ra theo thành viên

### TV1 — Trưởng nhóm tích hợp và nền tảng

- **Phụ trách:** quản lý V0, tạo infobase làm việc và bản sao kiểm; kiểm phiên bản nền tảng, phục hồi, CheckConfig và quyền. Giữ ma trận tài khoản–vai trò–dự án. Điều phối TC-00/01 và thu kết quả TC-07/09.
- **Công việc cụ thể:** đối chiếu V0 có 11 đối tượng nghiệp vụ trống và 9 tài khoản mẫu. Nạp hoặc hướng dẫn nạp 5 Projects, 5 Vendors, 5 Services và 8 ProjectAssignments. Xác nhận PMA chỉ có A, PMB chỉ có B, PMC có C/D/E. Chốt nguồn dữ liệu của bộ chuẩn và mốc tạo bản sao trước ca âm.
- **Commit bàn giao:** `qa/evidence/TC-00/tv1/ket-qua.md` ghi mốc V0, phiên bản 1C, danh sách metadata, số đếm trước nạp, kết quả phục hồi và CheckConfig, kèm trích đoạn log liên quan. `qa/evidence/TC-01/tv1/ket-qua.md` ghi bảng 15 mục danh mục đã nhập, 8 phân công tài khoản–vai trò–dự án và kết quả kiểm phạm vi.
- **Bàn giao v2.1:** giữ bộ chuẩn TC-01–05, chia sẻ `HelloWorld_v2.1.dt` qua kênh riêng và gửi TV5 SHA-256, commit cấu hình. Kiểm menu ba phân hệ và phân công qua **Project Budgeting → Project Assignments**.
- **Điều kiện đạt:** không có lỗi CheckConfig; TV2 và TV3 mở đúng danh mục và dự án; bản .dt bàn giao cho TV5 phục hồi được; phiên bản trùng với PDF.

### TV2 — Số đo kỹ thuật, hóa đơn và phân bổ

- **Phụ trách:** **Usage Tracking** cho UsageSubmissions và Services.UsageUnit. **Billing and Allocation** cho TechnologyBills, SourceUsage, CostAllocations và ProjectCosts. Chủ TC-02/03/06, phối hợp TC-08/09.
- **Công việc cụ thể:** nạp 5 phiếu số đo đúng vai trò và nhật ký. Lập 5 hóa đơn TC-03, gồm 4 Direct và Cloud ByUsage. Đối chiếu tập dự án theo bảng đo. Chạy ca PB-01 bỏ B, kiểm ghi trực tiếp và xem trước, rồi chọn lại A/B và kiểm ghi lại. Kiểm thêm hóa đơn trùng, mã bảng đo sai và làm tròn 100 VND.
- **Commit bàn giao:** trong `qa/evidence/TC-02/tv2/`, ghi 5 phiếu số đo với nhãn US, số chứng từ thật, trạng thái, người xử lý và số dòng Transitions. Trong `TC-03/tv2/`, ghi 5 hóa đơn, ánh xạ InvoiceNumber, hai nguồn của TB004, bảng 6 phát sinh và ảnh xem trước hoặc ghi sổ TB004. Trong `TC-06/tv2/`, lưu kết quả khi thiếu B, khi đủ A/B và khi ghi lại. Nếu chạy phần hóa đơn trùng hoặc làm tròn, ghi thêm trong `TC-08/tv2/` hoặc `TC-09/tv2/` tương ứng.
- **Người nhận:** TV4 dùng bảng phát sinh để đối chiếu báo cáo, TV5 dùng các phiếu kết quả để kiểm độc lập.
- **Điều kiện đạt:** giữ đúng 5 hóa đơn, 6 phát sinh, 14,4 triệu tổng chi phí; khi bỏ B phát sinh TB004 bằng 0; Direct TB005 giữ 2 triệu cho A.

### TV3 — Đề xuất ngân sách và ghi hạn mức

- **Phụ trách:** **Project Budgeting** với BudgetProposals, ProjectBudgets, SourceProposal và ApprovedBudgets. Chủ TC-04 và phần ngân sách của TC-08/09.
- **Công việc cụ thể:** tạo 25 đề xuất từ ma trận 5 dự án × 5 tháng bằng các tài khoản PM tương ứng. Director duyệt và ghi 5 phiếu tháng. Trước khi ghi PB004, chụp trường hợp đề xuất đã duyệt mà hạn mức chưa có. Sau ghi sổ, chụp lại kết quả A/B. Trên bản sao, kiểm chặn hai phiếu cùng tháng, phân biệt thiếu hạn mức và hạn mức 0, và hủy rồi ghi lại PB004.
- **Commit bàn giao:** trong `qa/evidence/TC-04/tv3/`, ghi bảng 25 đề xuất có số chứng từ thật, trạng thái và người duyệt, bảng 5 phiếu tháng liên kết từng dòng tới SourceProposal, bảng 25 hạn mức và ảnh PB004 trước/sau ghi sổ. Trong `TC-08/tv3/`, ghi kết quả phiếu tháng trùng, thiếu hạn mức và hạn mức 0. Trong `TC-09/tv3/`, ghi số dòng hạn mức trước khi hủy, sau khi hủy và sau khi ghi lại PB004.
- **Người nhận:** TV4 dùng bảng hạn mức để đối chiếu báo cáo, TV5 kiểm lại truy vết từ phiếu tháng đến đề xuất.
- **Điều kiện đạt:** tổng 72,5 triệu hạn mức, PB004 có A/B 8,5/4 triệu, hủy PB004 chỉ tác động tháng 11 và ghi lại phục hồi đủ 25 dòng.

### TV4 — Báo cáo, số liệu và truy nguyên

- **Phụ trách:** **Billing and Allocation → Reports → Bill Reconciliations**, **Project Budgeting → Reports → Project Budget Comparisons**, tham số DCS, quyền đọc và số đối chiếu. Chủ TC-05, phối hợp TC-07.
- **Công việc cụ thể:** chạy báo cáo đối chiếu cho Accountant tháng 10–11; chạy báo cáo quản trị cho Director tháng 8–12; đăng nhập PMA và PMB để kiểm phạm vi. So từng chỉ tiêu với số TV2 và TV3 bàn giao. Lưu kỳ, vai trò, bộ lọc và nguồn cho mỗi ảnh. Nếu có chênh, ghi rõ hóa đơn, dự án và tháng.
- **Commit bàn giao:** trong `qa/evidence/TC-05/tv4/`, ghi bộ lọc và bảng kỳ vọng/thực tế cho BillReconciliations tháng 10–11 và ProjectBudgetComparisons tháng 8–12, kèm ảnh kết quả theo vai trò và bảng truy về TB004/TB005/PB004. Lưu phần kiểm báo cáo của PMA và PMB theo dự án ở `TC-07/tv4/` và dẫn lại bằng chứng đã dùng nếu có.
- **Người nhận:** TV5 dùng bảng số liệu và ảnh v2.1 để đối chiếu với tệp phục hồi và PDF.
- **Điều kiện đạt:** đối chiếu 14,4 triệu và chênh lệch 0; tổng ngân sách/thực tế/còn lại 72,5/14,4/58,1 triệu; A vượt 500.000 đồng và B còn 1 triệu.

### TV5 — Kiểm thử độc lập, PDF và hồ sơ nộp

- **Phụ trách:** sổ ca TC-00–09, bằng chứng thử nghiệm, diễn tập và cặp tệp nộp. Kiểm độc lập các kết quả TV1–TV4 bàn giao.
- **Công việc cụ thể:** ghi tiền điều kiện, tài khoản, dữ liệu, thực tế, kết luận và bằng chứng theo mẫu file 02. Phục hồi đúng v2.1 có icon vào infobase độc lập, chạy hai báo cáo rồi dùng bản sao riêng để kiểm quyền chéo và PB-01. Đối chiếu [kết quả kỹ thuật TC-00–09](../qa/test-results.md). Viết PDF đủ bảy mục từ file 01 và bổ sung ảnh đúng phiên bản.
- **Commit bàn giao:** cập nhật [sổ kết quả TC-00–09](../qa/test-results.md), trỏ từng ca tới kết quả gốc của thành viên và ghi Issue cho lỗi còn mở. Đưa kết quả kiểm độc lập vào `qa/evidence/<TC>/tv5/` theo ca, gồm PB-01, quyền chéo và bằng chứng phục hồi và chạy hai báo cáo trên v2.1. Đặt nhật ký phục hồi v2.1 và đối chiếu cuối tại `qa/evidence/TC-09/tv5/`.
- **Hồ sơ nộp:** cập nhật [danh mục v2.1](submission/index.md) với tên PDF, kết quả phục hồi và các ca còn mở. Dùng kênh chia sẻ riêng của đội cho cặp tệp. Lưu xác nhận nộp theo kênh BTC khi có.
- **Điều kiện đạt:** hồ sơ nộp dùng .dt đã nạp dữ liệu, phục hồi sạch và đối chiếu khớp PDF. TC chưa chạy hoặc giới hạn còn mở có trạng thái rõ. TV5 xác nhận cách BTC áp chỉ tiêu dữ liệu với register chuyển tiếp nội bộ nếu cần.

## 3. Thứ tự giao việc và điểm chốt

| Mốc | Người dẫn | Việc bàn giao | Người nhận và điều kiện tiếp tục |
|---|---|---|---|
| M0 — V0 | TV1 | Bản khởi tạo, tài khoản, kết quả TC-00 | TV2–TV5 dùng được cùng bản gốc. |
| M1 — Danh mục và quyền | TV1 | TC-01, 15 mục danh mục và 8 phân công | TV2/TV3 có đủ dự án, nhà cung cấp và vai trò để nạp. |
| M2 — Hai luồng nghiệp vụ | TV2 và TV3 | TC-02/03/04, chứng từ và phát sinh | TV4 có đủ nguồn chạy hai báo cáo; TV5 có mốc chụp bản sao. |
| M3 — Báo cáo và ca âm | TV4 và TV5 | TC-05/06/07/08/09, bảng kết quả | TV1 sửa lỗi chặn nếu có. TV5 kiểm hồi quy phần thay đổi. |
| M4 — v2.1 và PDF | TV1 và TV5 | .dt chia sẻ riêng, xác nhận phục hồi, PDF và bộ ảnh v2.1 | Cả đội dùng cùng bản viết báo cáo và diễn tập. TV5 chốt và lưu xác nhận nộp. |

Khung công việc nội bộ giữ 08–13/12/2026 và ngày dự phòng 14/12.

## 4. Lưu đầu ra và gửi bàn giao qua Git

Mỗi thành viên gửi **một liên kết pull request** cho phần việc của mình. Pull request chứa đầu ra, ca kiểm, kết quả và đường dẫn bằng chứng. Người nhận mở PR để xem thay đổi hoặc yêu cầu bổ sung ngay tại đó.

```text
src/cf/                         Cấu hình XML và BSL, nếu Issue có thay đổi 1C
qa/
├── test-results.md             Sổ tổng hợp TC-00–09 do TV5 cập nhật
└── evidence/
    └── TC-06/
        └── tv2/
            ├── ket-qua.md      Phiếu kết quả và liên kết tới bằng chứng
            └── tb004-thieu-b-accountant.png
docs/
└── submission/
    └── index.md                Danh mục và vị trí cặp tệp nộp, tạo khi chốt M4
```

- **Ghi kết quả theo ca và người thực hiện.** Thêm `qa/evidence/<TC>/<tvN>/ket-qua.md` khi có đầu ra. Ví dụ, TV2 và TV5 có thư mục riêng trong TC-06 để giữ cả kết quả thực hiện lẫn kiểm độc lập. Các đường dẫn rút gọn như `TC-03/tv2/` ở mục 2 đều nằm dưới `qa/evidence/`.
- **Đặt minh chứng cạnh phiếu kết quả.** Dùng bảng Markdown cho số liệu, PNG cho ảnh cần đọc và TXT cho đoạn log liên quan. Nếu ca có nhiều lần chạy, ghi lần chạy và phiên bản ngay trong phiếu. Dùng đường dẫn tương đối tới ảnh/log, ví dụ `[Ảnh thiếu B](tb004-thieu-b-accountant.png)`. Tên tệp nên có mã chứng từ, tình huống, vai trò hoặc kỳ khi cần phân biệt.
- **Lưu bản chạy và hồ sơ nộp ở kênh chia sẻ của đội.** TV1 và TV5 dùng kênh chia sẻ riêng cho .dt và PDF. Git lưu danh mục phiên bản, SHA-256, cấu hình và bằng chứng. Tệp .dt được giữ ngoài Git và GitHub Releases. Giữ `ib/`, bản sao `.dt`, `1c.env`, log thô và thông tin đăng nhập trên máy hoặc ở nơi chia sẻ được cấp quyền phù hợp. Khi lấy ảnh hay trích log, bỏ thông tin đăng nhập và đường dẫn riêng không cần cho việc kiểm.
- **Bàn giao thay đổi cấu hình theo Issue.** Nếu có sửa 1C, đưa các tệp liên quan trong `src/cf/` vào PR và ghi mã TC đã kiểm. Nếu chỉ nhập dữ liệu hoặc chạy ca kiểm, commit phiếu kết quả, bảng đối chiếu và minh chứng.

### Mẫu `ket-qua.md` trong mỗi ca

Dùng các trường từ [mẫu ghi kết quả trong file 02](02-mo-hinh-1c-va-kiem-thu.md#4-mẫu-ghi-kết-quả-và-bàn-giao), thêm kỳ vọng và Issue để người nhận có thể chạy lại.

| Mục | Giá trị cần ghi |
|---|---|
| TC, Issue | Mã ca, phần việc và liên kết Issue |
| Phiên bản .dt / infobase | Tên bản sao, commit hoặc tag cấu hình, ngày chạy |
| Tài khoản và dữ liệu dùng | Tên tài khoản nghiệp vụ, kỳ, nhãn và số chứng từ thật, bộ lọc nếu có |
| Kỳ vọng | Số dòng, số tiền, trạng thái hoặc thông báo cần thấy |
| Thực tế | Giá trị quan sát được. Với nhiều tình huống, ghi một dòng cho mỗi tình huống |
| Kết luận | Đạt, Không đạt hoặc Chưa chạy. Nếu không đạt, dẫn Issue lỗi |
| Bằng chứng | Ảnh, trích log hoặc bảng kết quả có đường dẫn |
| Người kiểm | Người thực hiện và người xác nhận độc lập nếu có |

### Chốt bàn giao

1. Người thực hiện mở PR vào `main`, ghi Issue, các TC đã chạy, đường dẫn `ket-qua.md`, mục nào còn thiếu và người nhận. Khi đầu ra chưa đủ, ghi rõ phần đang chờ.
2. Người nhận đối chiếu bằng chứng với điều kiện đạt ở mục 2 và xác nhận ngay trong PR. TV1 điều phối gộp thay đổi. TV5 cập nhật sổ kết quả từ các PR đã được xác nhận.
3. Ở M4, TV1 và TV5 dùng danh mục nộp để kiểm cặp `.dt` và PDF cùng phiên bản trước khi bàn giao.
