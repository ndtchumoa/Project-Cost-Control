# Sổ kết quả bàn giao TC-00–09

TV5 cập nhật sổ dựa trên phiếu kết quả và pull request đã được xác nhận. Các hàng dưới đây là mẫu khởi tạo. Điền phiên bản, số liệu, kết luận và minh chứng theo lần chạy thực tế. Tra [phân công và quy ước lưu đầu ra](../docs/03-phan-cong-va-ban-giao.md#4-lưu-đầu-ra-và-gửi-bàn-giao-qua-git) và [mô hình ca kiểm](../docs/02-mo-hinh-1c-va-kiem-thu.md).

| TC | Phụ trách | Phạm vi | Phiên bản .dt / infobase | Tài khoản và dữ liệu dùng | Thực tế | Kết luận | Bằng chứng / PR | Người kiểm |
|---|---|---|---|---|---|---|---|---|
| TC-00 | TV1, TV5 | Phục hồi V0 và kiểm nền | V0 Root · 1C Training `8.3.25.1560` · `e74a4c7` | Infobase kiểm riêng trước TC-01 · `Admin` là tài khoản quản trị mẫu | Phục hồi thành công, CheckConfig không lỗi, đủ 9 tài khoản mẫu và 11/11 đối tượng có 0 bản ghi (09/12/2026) | **Đạt** | [Phiếu kết quả](evidence/TC-00/tv1/ket-qua.md) · [Trích log](evidence/TC-00/tv1/trich-log-tc-00.txt) | TV1 (bàn giao) |
| TC-01 | TV1 | Danh mục và phân công | — | — | — | Chưa chạy | — | — |
| TC-02 | TV2 | Phiếu số đo và trạng thái | — | — | — | Chưa chạy | — | — |
| TC-03 | TV2 | Hóa đơn và phân bổ | — | — | — | Chưa chạy | — | — |
| TC-04 | TV3 | Đề xuất và hạn mức | — | — | — | Chưa chạy | — | — |
| TC-05 | TV4 | Báo cáo và đối chiếu bộ chuẩn | Training; tên infobase/.dt chưa xác minh; repo `6e09fa1` chưa xác nhận đã nạp | Accountant: TB001–TB005; Director: PB001–PB005; PMA→A, PMB→B; ảnh PM lọc 08–12/2026 | Accountant: nguồn/phân bổ 14.400.000 VND, chênh 0; Director: hạn mức/thực tế/còn lại 72.500.000/14.400.000/58.100.000 VND; PMA và PMB chỉ hiện Trạng thái, không có dự án/số tiền; kỳ riêng 11/2026 chưa xác minh | **Không đạt** | [Phiếu](evidence/TC-05/tv4/ket-qua.md) · [PMA](evidence/TC-05/tv4/pma-report-status-only.png) · [PMB](evidence/TC-05/tv4/pmb-report-status-only.png); PR URL chưa cung cấp | Chưa cung cấp |
| TC-06 | TV2, TV5 | PB-01 và hồi quy | — | — | — | Chưa chạy | — | — |
| TC-07 | TV5, TV4 | Quyền chéo, vòng đời và phạm vi báo cáo | — | — | — | Chưa chạy | — | — |
| TC-08 | TV2, TV3, TV5 | Hóa đơn trùng, phiếu tháng trùng và hạn mức | — | — | — | Chưa chạy | — | — |
| TC-09 | TV1, TV2, TV3, TV5 | Làm tròn, hủy/ghi lại và phục hồi bản ứng viên | — | — | — | Chưa chạy | — | — |

Nếu một TC có nhiều lần chạy hoặc nhiều kết quả độc lập, dẫn từng phiếu và ghi rõ kết luận theo bản đang xét. Giữ liên kết Issue đối với các lỗi còn mở.
