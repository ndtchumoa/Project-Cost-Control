# Hello, world! — Phân công và bàn giao cho đội 5 người

## 1. Mốc làm việc và cách phối hợp

Trưởng nhóm tích hợp và quản trị cấu hình. Bốn thành viên còn lại dùng ký hiệu TV2–TV5 để đội thay bằng tên thật khi chốt phân công.

| Bản làm việc | Chủ sở hữu | Mục đích |
|---|---|---|
| V0 Root | TV1 | Mốc phục hồi cấu hình cho cả đội. Giữ riêng bản gốc. |
| Infobase cá nhân | TV1–TV5 | Thử theo phân hệ hoặc kiểm lại thao tác mà không ảnh hưởng bộ mẫu chung. |
| Infobase tích hợp | TV1 | Nhận dữ liệu và thay đổi đã kiểm theo thứ tự TC, dùng tạo bản chuẩn. |
| Bản sao kiểm thử | TV5 | Ca âm, quyền chéo, hủy/ghi lại và hồi quy. |
| Ứng viên có dữ liệu | TV1 xuất, TV5 nghiệm thu | Bản .dt để phục hồi sạch, chạy báo cáo và lấy ảnh cho PDF. |

Ghi nhận mọi thay đổi về cấu hình và quy tắc nghiệp vụ cùng tên đối tượng, lý do, ca kiểm và người có thể xác minh. Dữ liệu mẫu do đội nạp qua chức năng Enterprise theo TC. Training chạy lần lượt theo tài khoản khi dùng chung infobase.

## 2. Nhiệm vụ và đầu ra theo thành viên

### TV1 — Trưởng nhóm tích hợp và nền tảng

- **Phụ trách:** quản lý V0, tạo infobase làm việc và bản sao kiểm; kiểm phiên bản nền tảng, phục hồi, CheckConfig và quyền. Giữ ma trận tài khoản–vai trò–dự án. Điều phối TC-00/01 và thu kết quả TC-07/09.
- **Công việc cụ thể:** đối chiếu V0 có 11 đối tượng nghiệp vụ trống và 9 tài khoản mẫu. Nạp hoặc hướng dẫn nạp 5 Projects, 5 Vendors, 5 Services và 8 ProjectAssignments. Xác nhận PMA chỉ có A, PMB chỉ có B, PMC có C/D/E. Chốt nguồn dữ liệu của bộ chuẩn và mốc tạo bản sao trước ca âm.
- **Đầu ra bàn giao:** danh sách metadata hiện hành, bảng phân quyền thực tế, bằng chứng V0 phục hồi, xác nhận TC-01, bản .dt ứng viên đã có dữ liệu, mã SHA-256 hoặc tên phiên bản và nhật ký phục hồi ứng viên.
- **Điều kiện đạt:** không có lỗi CheckConfig; TV2 và TV3 mở đúng danh mục và dự án; bản .dt bàn giao cho TV5 phục hồi được; phiên bản trùng với PDF.

### TV2 — Số đo kỹ thuật, hóa đơn và phân bổ

- **Phụ trách:** UsageSubmissions, Services.UsageUnit, TechnologyBills, SourceUsage, CostAllocations và ProjectCosts. Chủ TC-02/03/06, phối hợp TC-08/09.
- **Công việc cụ thể:** nạp 5 phiếu số đo đúng vai trò và nhật ký. Lập 5 hóa đơn TC-03, gồm 4 Direct và Cloud ByUsage. Đối chiếu tập dự án theo bảng đo. Chạy ca PB-01 bỏ B, kiểm ghi trực tiếp và xem trước, rồi chọn lại A/B và kiểm ghi lại. Kiểm thêm hóa đơn trùng, mã bảng đo sai và làm tròn 100 VND.
- **Đầu ra bàn giao:** bảng số đo và số hóa đơn thực tế theo mã đối chiếu, bảng sáu phát sinh ProjectCosts, ảnh xem trước và ghi sổ TB004, bằng chứng thiếu B bị chặn và ca đầy đủ ra 7/3 triệu.
- **Điều kiện đạt:** giữ đúng 5 hóa đơn, 6 phát sinh, 14,4 triệu tổng chi phí; khi bỏ B phát sinh TB004 bằng 0; Direct TB005 giữ 2 triệu cho A.

### TV3 — Đề xuất ngân sách và ghi hạn mức

- **Phụ trách:** BudgetProposals, ProjectBudgets, SourceProposal và ApprovedBudgets. Chủ TC-04 và phần ngân sách của TC-08/09.
- **Công việc cụ thể:** tạo 25 đề xuất từ ma trận 5 dự án × 5 tháng bằng các tài khoản PM tương ứng. Director duyệt và ghi 5 phiếu tháng. Trước khi ghi PB004, chụp trường hợp đề xuất đã duyệt mà hạn mức chưa có. Sau ghi sổ, chụp lại kết quả A/B. Trên bản sao, kiểm chặn hai phiếu cùng tháng, phân biệt thiếu hạn mức và hạn mức 0, và hủy rồi ghi lại PB004.
- **Đầu ra bàn giao:** ma trận 25 đề xuất gắn số chứng từ, 5 phiếu tháng và nguồn từng dòng, bảng 25 hạn mức, ảnh trước/sau ghi sổ cùng kết quả ca âm.
- **Điều kiện đạt:** tổng 72,5 triệu hạn mức, PB004 có A/B 8,5/4 triệu, hủy PB004 chỉ tác động tháng 11 và ghi lại phục hồi đủ 25 dòng.

### TV4 — Báo cáo, số liệu và truy nguyên

- **Phụ trách:** BillReconciliations, ProjectBudgetComparisons, tham số DCS, quyền đọc báo cáo và số đối chiếu. Chủ TC-05, phối hợp TC-07.
- **Công việc cụ thể:** chạy báo cáo đối chiếu cho Accountant tháng 10–11; chạy báo cáo quản trị cho Director tháng 8–12; đăng nhập PMA và PMB để kiểm phạm vi. So từng chỉ tiêu với số TV2 và TV3 bàn giao. Lưu kỳ, vai trò, bộ lọc và nguồn cho mỗi ảnh. Nếu có chênh, ghi rõ hóa đơn, dự án và tháng.
- **Đầu ra bàn giao:** hai bộ ảnh báo cáo, bảng số mong đợi/thực tế theo kỳ, chứng cứ báo cáo PMA/PMB và bảng truy về TB004/TB005/PB004.
- **Điều kiện đạt:** đối chiếu 14,4 triệu và chênh lệch 0; tổng ngân sách/thực tế/còn lại 72,5/14,4/58,1 triệu; A vượt 500.000 đồng và B còn 1 triệu.

### TV5 — Kiểm thử độc lập, PDF và hồ sơ nộp

- **Phụ trách:** sổ ca TC-00–09, bằng chứng thử nghiệm, diễn tập và cặp tệp nộp. Kiểm độc lập các kết quả TV1–TV4 bàn giao.
- **Công việc cụ thể:** ghi tiền điều kiện, tài khoản, dữ liệu, thực tế, kết luận và bằng chứng theo mẫu file 02. Chạy quyền chéo và PB-01 trên bản sao, phục hồi ứng viên vào infobase độc lập, chạy hai báo cáo. Viết PDF đủ bảy mục từ file 01 và bổ sung ảnh đúng phiên bản.
- **Đầu ra bàn giao:** sổ ca kiểm, danh sách lỗi còn mở nếu có, bộ ảnh có tên rõ theo vai trò và kỳ, PDF hoàn chỉnh và danh sách hai tệp nộp. Khi nộp, lưu xác nhận theo kênh BTC.
- **Điều kiện đạt:** hồ sơ nộp dùng .dt đã nạp dữ liệu, phục hồi sạch và đối chiếu khớp PDF. TC chưa chạy hoặc giới hạn còn mở có trạng thái rõ. TV5 xác nhận cách BTC áp chỉ tiêu dữ liệu với register chuyển tiếp nội bộ nếu cần.

## 3. Thứ tự giao việc và điểm chốt

| Mốc | Người dẫn | Việc bàn giao | Người nhận và điều kiện tiếp tục |
|---|---|---|---|
| M0 — V0 | TV1 | Bản khởi tạo, tài khoản, kết quả TC-00 | TV2–TV5 dùng được cùng bản gốc. |
| M1 — Danh mục và quyền | TV1 | TC-01, 15 mục danh mục và 8 phân công | TV2/TV3 có đủ dự án, nhà cung cấp và vai trò để nạp. |
| M2 — Hai luồng nghiệp vụ | TV2 và TV3 | TC-02/03/04, chứng từ và phát sinh | TV4 có đủ nguồn chạy hai báo cáo; TV5 có mốc chụp bản sao. |
| M3 — Báo cáo và ca âm | TV4 và TV5 | TC-05/06/07/08/09, bảng kết quả | TV1 sửa lỗi chặn nếu có. TV5 kiểm hồi quy phần thay đổi. |
| M4 — Ứng viên và PDF | TV1 và TV5 | .dt có dữ liệu, xác nhận phục hồi sạch, PDF và bộ ảnh | Cả đội diễn tập với đúng cặp tệp. TV5 chốt và lưu xác nhận nộp. |

Khung công việc nội bộ giữ 08–13/12/2026 và ngày dự phòng 14/12. 