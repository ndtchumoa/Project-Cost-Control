# Sổ kết quả bàn giao TC-00–09

TV5 cập nhật sổ dựa trên phiếu kết quả và pull request đã được xác nhận. Các hàng dưới đây là mẫu khởi tạo. Điền phiên bản, số liệu, kết luận và minh chứng theo lần chạy thực tế. Tra [phân công và quy ước lưu đầu ra](../docs/03-phan-cong-va-ban-giao.md#4-lưu-đầu-ra-và-gửi-bàn-giao-qua-git) và [mô hình ca kiểm](../docs/02-mo-hinh-1c-va-kiem-thu.md).

## Bản .dt dùng để kiểm TC-05 và TC-07

- **Tệp:** `Project-Cost-Control-v1.dt`.
- **SHA-256:** `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A`.
- **Kiểm ngày 14/12/2026:** phục hồi vào infobase độc lập trên 1C Training `8.3.25.1560`, `CheckConfig` báo `No errors found`. Dữ liệu nghiệp vụ khớp với bản kiểm kê RC1.
- **Nghiệm thu hồ sơ:** TV5 đối chiếu PDF với tệp có SHA-256 ở trên khi chốt cặp tệp nộp.

## Kết quả theo ca

| TC | Phụ trách | Phạm vi | Phiên bản .dt / infobase | Tài khoản và dữ liệu dùng | Thực tế | Kết luận | Bằng chứng / PR | Người kiểm |
|---|---|---|---|---|---|---|---|---|
| TC-00 | TV1, TV5 | Phục hồi V0 và kiểm nền | V0 Root · 1C Training `8.3.25.1560` · `e74a4c7` | Infobase kiểm riêng trước TC-01 · `Admin` là tài khoản quản trị mẫu | Phục hồi thành công, CheckConfig không lỗi, đủ 9 tài khoản mẫu và 11/11 đối tượng có 0 bản ghi (09/12/2026) | **Đạt** | [Phiếu kết quả](evidence/TC-00/tv1/ket-qua.md) · [Trích log](evidence/TC-00/tv1/trich-log-tc-00.txt) | TV1 (bàn giao) |
| TC-01 | TV1 | Danh mục và phân công | 1C Training 8.3.25.1445; infobase 1chahaha | Admin dự kiến; ảnh cho thấy 5 Projects, 5 Vendors, 5 Services, 8 ProjectAssignments | Danh mục/phân công khớp phạm vi mong đợi theo ảnh; chưa kiểm trực tiếp bản tích hợp | **Đạt*** | [Phiếu TV5](evidence/TC-01/tv5/ket-qua.md) · [Ảnh](evidence/TC-01/tv5/) | TV5 (đối chiếu ảnh) |
| TC-02 | TV2 | Phiếu số đo và trạng thái | 1C Training 8.3.25.1445; infobase 1chahaha | PMA/PMB; các phiếu US-01…US-05 | TV5 xác nhận TC-02 đạt; #4 nhập nhầm kỳ dịch vụ thủ công, sau đó tạo #6 đúng cho US-02; ảnh mới nhất chưa thể hiện US-05 | **Đạt*** | [Phiếu TV5](evidence/TC-02/tv5/ket-qua.md) · [PMA](evidence/TC-02/tv5/usage-pma-current.png) · [PMB](evidence/TC-02/tv5/usage-pmb-current.png) | TV5 (xác nhận) |
| TC-03 | TV2 | Hóa đơn và phân bổ | 1C Training 8.3.25.1445; infobase 1chahaha | Accountant; TB001–TB005; TB004 dùng CLOUD-2026-11 | 5 hóa đơn đã ghi sổ; TB004 A/B=7/3 triệu; đối chiếu nguồn/phân bổ=14,4 triệu, chênh 0; chưa có ảnh register 6 ProjectCosts | **Đạt*** | [Phiếu TV5](evidence/TC-03/tv5/ket-qua.md) · [Danh sách](evidence/TC-03/tv5/technology-bills-posted.png) · [Đối chiếu](evidence/TC-03/tv5/bill-reconciliations.png) | TV5 (đối chiếu ảnh) |
| TC-04 | TV3 | Đề xuất và hạn mức | 1C Training 8.3.25.1445; infobase 1chahaha | Director; 25 BP, PB001–PB005, 08–12/2026 | 25 BP đều Approved; tổng hạn mức/thực tế/còn lại 72,5/14,4/58,1 triệu; chưa có ảnh register xác nhận 25 dòng ApprovedBudgets | **Đạt*** | [Phiếu TV5](evidence/TC-04/tv5/ket-qua.md) · [Đề xuất](evidence/TC-04/tv5/budget-proposals-01-21.png) · [Báo cáo](evidence/TC-04/tv5/budget-comparison-oct-dec-total.png) | TV5 (đối chiếu ảnh) |
| TC-05 | TV4 | Báo cáo và đối chiếu bộ chuẩn | v1 · 1C Training `8.3.25.1560` · 14/12/2026 | Accountant 10–11/2026, Director 08–12/2026, PMA và PMB 11/2026 | Accountant: 5 hóa đơn, nguồn và phân bổ đều 14.400.000 VND, lệch 0. Director: 25 dòng, hạn mức/thực tế/còn lại 72.500.000/14.400.000/58.100.000 VND. PMA chỉ thấy A (8.500.000/9.000.000/−500.000), PMB chỉ thấy B (4.000.000/3.000.000/1.000.000). Cả hai hiển thị đủ cột. | **Đạt** | [Kết quả v1](evidence/TC-05/tv1/ket-qua-v1.md) · [Kết quả trước sửa](evidence/TC-05/tv4/ket-qua.md) | Kiểm kỹ thuật trên bản phục hồi độc lập |
| TC-06 | TV2, TV5 | PB-01 và hồi quy | Bản sao v1 đã bật `InteractiveChangeOfPosted` cho Accountant · 1C Training `8.3.25.1560` · 14/12/2026 | Accountant · TB004 `000000004` / `CL-1126` · `CLOUD-2026-11` | Thiếu B bị chặn khi ghi sổ và xem trước, TB004 còn 0 phát sinh. Thêm lại B phân bổ A/B = 7/3 triệu VND, lệch 0. Ghi lại vẫn có 2 phát sinh, mã bảng đo sai bị từ chối. | **Đạt kiểm kỹ thuật trên bản sao đã sửa quyền**. Chờ TV5 kiểm độc lập trên giao diện. | [Phiếu kết quả TV1](evidence/TC-06/tv1/ket-qua.md) · [Trích log TV1](evidence/TC-06/tv1/trich-log-tc-06.txt) | TV1 (kiểm kỹ thuật) |
| TC-07 | TV5, TV4 | Quyền chéo, vòng đời và phạm vi báo cáo | v1 · 1C Training `8.3.25.1560` · 14/12/2026 | EngineerA, PMA, PMB, Accountant, Director. BP-X02 tạo trên bản sao kiểm thử | EngineerA và PMA bị chặn với phiếu của B. Accountant đọc được phiếu đã xác nhận và bị chặn với phiếu chưa xác nhận. Director bị chặn ghi sổ hóa đơn và trả lại BP-X02 với đúng người thao tác, lý do trong Transitions. Hai register chỉ hiện dự án được giao cho từng PM. | **Đạt** | [Kết quả v1](evidence/TC-07/tv1/ket-qua-v1.md) | Kiểm kỹ thuật trên bản phục hồi độc lập |
| TC-08 | TV2, TV3, TV5 | Hóa đơn trùng, phiếu tháng trùng và hạn mức | — | — | — | Chưa chạy | — | — |
| TC-09 | TV1, TV2, TV3, TV5 | Làm tròn, hủy/ghi lại và phục hồi bản ứng viên | — | — | — | Chưa chạy | — | — |

Nếu một TC có nhiều lần chạy hoặc nhiều kết quả độc lập, dẫn từng phiếu và ghi rõ kết luận theo bản đang xét. Giữ liên kết Issue đối với các lỗi còn mở.

* Các kết luận TC-01, TC-03 và TC-04 hiện là xác nhận độc lập theo ảnh được cung cấp; tên infobase/commit dữ liệu và một số kiểm register còn thiếu được ghi rõ trong phiếu. TC-02 là Không đạt theo ảnh mới nhất. Bản `.dt` của đợt đối chiếu ảnh này khớp V0 Root. Kết quả kiểm kỹ thuật TC-05 và TC-07 trên bản v1 được ghi riêng ở các hàng tương ứng.
