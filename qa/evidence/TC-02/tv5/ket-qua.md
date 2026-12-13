# TC-02 — Phiếu số đo và trạng thái

- Người kiểm: TV5 (đối chiếu độc lập trên ảnh do nhóm cung cấp)
- Ngày kiểm: 14/12/2026; thời điểm chạy gốc chưa được ghi riêng.
- Infobase: Training; tên infobase/commit cấu hình của lần chạy chưa xác minh. `HelloWorld_v0 (1).dt` là V0 Root, không phải bản dữ liệu đã chạy.
- Tài khoản: ảnh hiện tại hiển thị PMA và PMB; EngineerA/EngineerB và lịch sử Transitions chưa có trong ảnh.
- Kỳ vọng: 5 phiếu US-01…US-05 với tháng/trạng thái theo TC-02; riêng US-02 là B, 01/11/2026, 30 giờ, Confirmed; US-05 là A, 01/02/2027, 50 giờ, Draft.
- Thực tế quan sát:
  - PMA hiện có US-01 đúng (A, 01/11/2026, 70, Confirmed) và US-03 đúng (A, 01/01/2027, 20, Submitted). Ảnh PMA trước đó có một phiếu 50 giờ ở tháng 01/01/2027, mã `CLOUD-2027-02-A`, trạng thái Draft; tháng này không khớp US-05 (phải là 01/02/2027). Ảnh PMA mới không còn hiển thị dòng đó, chưa rõ đã sửa hay bị xóa.
  - PMB hiện có US-04 (số 000000005): B, 01/01/2027, 10, Returned — khớp US-04.
  - PMB còn số 000000004: B, 01/01/2026, 30, Confirmed — sai tháng; trong khi số 000000006 là B, 01/11/2026, 30, Confirmed — khớp US-02. Vì vậy ảnh hiện thể hiện bản ghi sai tháng vẫn tồn tại cùng bản ghi đúng.
- Kết luận: **Không đạt theo bằng chứng hiện có**. Có bản ghi dư/sai tháng; trạng thái US-05 hiện hành và lịch sử chuyển trạng thái chưa xác định.
- Issue: chưa có mã Issue.

## Bằng chứng

- [PMA hiện tại](usage-pma-current.png)
- [PMB hiện tại](usage-pmb-current.png)
- [Ảnh US-05 trước đó, tháng hiển thị chưa đúng](us05-earlier.png)

