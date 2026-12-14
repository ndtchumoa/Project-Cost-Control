# Sổ kết quả bàn giao TC-00–09

Bản dùng để viết báo cáo là **v2.1 có icon**, tệp `HelloWorld_v2.1.dt` do TV1 chia sẻ qua kênh riêng. SHA-256 `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`. Xem [hồ sơ bàn giao](../docs/submission/index.md) và [phiếu tổng hợp kiểm kỹ thuật](evidence/kiem-ky-thuat-v2-v2.1.md).

Xem [kịch bản kiểm thử TC-00–09](test-scenarios.md) để thực hiện từng ca theo đúng tài khoản, dữ liệu và kết quả mong đợi.

## Kết quả theo ca

| TC | Phụ trách | Mốc kiểm | Thực tế | Kết luận | Bằng chứng |
| --- | --- | --- | --- | --- | --- |
| TC-00 | TV1, TV5 | V0 Root · Training 8.3.25.1560 · `e74a4c7` | Phục hồi và CheckConfig thành công. Có 9 tài khoản mẫu, 11 đối tượng nghiệp vụ trống. | **Đạt mốc V0** | [Phiếu TV1](evidence/TC-00/tv1/ket-qua.md) · [Trích log](evidence/TC-00/tv1/trich-log-tc-00.txt) |
| TC-01 | TV1 | Kiểm bộ chuẩn v2/v2.1 và quyền v2.1 | 5 Projects, 5 Vendors, 5 Services và 8 ProjectAssignments. PMA thấy A, PMB thấy B, PMC thấy C/D/E. | **Đạt kỹ thuật** | [Phiếu TV1 v2.1](evidence/TC-01/tv1/ket-qua-v2.1.md) · [Bằng chứng kiểm kê v2.1](evidence/TC-01/tv1/tc-01-bang-chung-v2.1.txt) · [Kiểm kỹ thuật](evidence/kiem-ky-thuat-v2-v2.1.md#tc-01-04) · [Ảnh và phiếu TV5 đợt trước](evidence/TC-01/tv5/ket-qua.md) |
| TC-02 | TV2 | Kiểm bộ chuẩn v2/v2.1 | Đủ 5 phiếu và 7 bước chuyển. US-01/02 Confirmed, US-03 Submitted, US-04 Returned đúng lý do, US-05 Draft với số đo 50. US-02 đúng kỳ 11/2026, số đo 30. | **Đạt kỹ thuật qua đối chiếu dữ liệu** | [Kiểm kỹ thuật](evidence/kiem-ky-thuat-v2-v2.1.md#tc-01-04) · [Phiếu TV5 đợt trước](evidence/TC-02/tv5/ket-qua.md) |
| TC-03 | TV2 | Kiểm bộ chuẩn v2/v2.1 | 5 hóa đơn đã ghi sổ, 6 dòng ProjectCosts. TB004 có A 7 triệu và B 3 triệu VND. Tổng nguồn/phân bổ đều 14,4 triệu VND. | **Đạt kỹ thuật** | [Kiểm kỹ thuật](evidence/kiem-ky-thuat-v2-v2.1.md#tc-01-04) · [Phiếu TV5 đợt trước](evidence/TC-03/tv5/ket-qua.md) |
| TC-04 | TV3 | Kiểm bộ chuẩn v2/v2.1 | 25 đề xuất Approved, 50 bước chuyển, 5 phiếu ngân sách đã ghi sổ và 25 dòng ApprovedBudgets. | **Đạt kỹ thuật** | [Kiểm kỹ thuật](evidence/kiem-ky-thuat-v2-v2.1.md#tc-01-04) · [Phiếu TV5 đợt trước](evidence/TC-04/tv5/ket-qua.md) |
| TC-05 | TV4 | Hồi quy v2.1 trước icon · Accountant, Director, PMA, PMB | 5 hóa đơn, nguồn và phân bổ cùng 14,4 triệu VND, lệch 0. Hạn mức/thực tế/còn lại 72,5/14,4/58,1 triệu. Tháng 11, chỉ A cho PMA và chỉ B cho PMB. | **Đạt kỹ thuật** | [Kiểm kỹ thuật v2.1](evidence/kiem-ky-thuat-v2-v2.1.md#tc-05-07) · [Phiếu v1](evidence/TC-05/tv1/ket-qua-v1.md) |
| TC-06 | TV2, TV5 | Hồi quy v2.1 trước icon · Accountant, TB004 / CL-1126 | Thiếu B bị chặn khi xem trước và ghi sổ, TB004 có 0 phát sinh. Phục hồi B rồi ghi lại cho đúng 2 dòng 7/3 triệu VND, lệch 0. Mã bảng đo sai bị chặn. | **Đạt kỹ thuật**, chờ TV5 kiểm PB-01 độc lập trên bản có icon | [Hồi quy v2.1](evidence/kiem-ky-thuat-v2-v2.1.md#tc-05-07) · [Phiếu và ảnh TV1 trên bản sao v1](evidence/TC-06/tv1/ket-qua.md) · [Trích log](evidence/TC-06/tv1/trich-log-tc-06.txt) |
| TC-07 | TV5, TV4 | Hồi quy v2.1 trước icon · vai trò mẫu, BP-X02 trên bản sao | EngineerA/PMA bị chặn với B. Accountant đọc phiếu Confirmed, bị chặn với phiếu chưa xác nhận. Director bị chặn ghi hóa đơn và trả lại BP-X02 đúng người thao tác, lý do. | **Đạt kỹ thuật**, chờ TV5 kiểm quyền chéo độc lập trên bản có icon | [Hồi quy v2.1](evidence/kiem-ky-thuat-v2-v2.1.md#tc-05-07) · [Phiếu v1](evidence/TC-07/tv1/ket-qua-v1.md) |
| TC-08 | TV2, TV3, TV5 | Bản sao v2 · Accountant, PMA, Director | Chặn CL-1126 trùng sau chuẩn hóa và chặn phiếu ngân sách trùng tháng 11. A thiếu hạn mức vẫn có 9 triệu chi phí. Hạn mức 0 có chi phí 100 VND hiện **Vượt hạn mức**. | **Đạt kỹ thuật trên v2** | [Chi tiết TC-08](evidence/kiem-ky-thuat-v2-v2.1.md#tc-08-09) |
| TC-09 | TV1, TV2, TV3, TV5 | Làm tròn và hủy/ghi lại trên bản sao v2. Kiểm phục hồi tệp v2.1 có icon. | 100 VND chia 34/33/33. Hủy TB004 giảm 10 triệu VND, ghi lại có 2 dòng. PB004 cho 25 → 20 → 25 hạn mức. Tệp v2.1 phục hồi thành công, qua CheckConfig, dữ liệu khớp bộ chuẩn. | **Đạt kỹ thuật**, chờ TV5 phục hồi và đối chiếu cặp .dt/PDF độc lập | [Chi tiết TC-09](evidence/kiem-ky-thuat-v2-v2.1.md#tc-08-09) · [Hồ sơ v2.1](../docs/submission/index.md) |

## Bản v1 dùng để kiểm TC-05 và TC-07

Mốc lịch sử ngày 14/12/2026 dùng `Project-Cost-Control-v1.dt`, chia sẻ riêng dưới tên `HelloWorld_v1.dt`. SHA-256 `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A`. Phiếu và ảnh của các lần chạy trước giữ phiên bản gốc trong thư mục `evidence/`. TV5 ghi kết quả kiểm lần mới vào phiếu riêng và cập nhật sổ sau khi có bằng chứng.
