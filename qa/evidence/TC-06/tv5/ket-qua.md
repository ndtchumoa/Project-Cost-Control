# TC-06 — PB-01 thiếu dự án B và hồi quy

- **Người kiểm:** TV5
- **Ngày chạy:** 2026-12-14
- **Infobase:** 1chahaha
- **Phiên bản:** 1C Training 8.3.25.1445
- **Tài khoản kiểm:** Accountant
- **Bản sao sau TC-05:** Chưa có ảnh xác nhận tên/bản sao; cần xác minh trước khi coi đây là bằng chứng trên đúng fixture TC-06.
- **Issue:** Chưa tạo. Hai tình huống âm bị từ chối đúng như kỳ vọng.

## Dữ liệu đầu vào

- TB004, hóa đơn `CL-1126`, dịch vụ Cloud, số tiền 10.000.000 VND, bảng đo `CLOUD-2026-11`.
- Phiếu số đo tháng 11 đã xác nhận: US-01 cho Công bảo hành, 70 giờ; US-04 cho Điều phối giao hàng, 30 giờ.
- TB005, hóa đơn `IDE-1126`, 2.000.000 VND, phân bổ Direct cho Công bảo hành.

## Kết quả theo tình huống

| Tình huống | Kỳ vọng | Thực tế quan sát | Kết luận |
|---|---|---|---|
| PB-01: bỏ dòng B khỏi nguồn TB004 rồi thử ghi sổ/xem trước | Báo thiếu dự án B của `CLOUD-2026-11`; không tạo phân bổ | Hệ thống báo đúng “Dòng 1: thiếu dự án B trong bảng đo CLOUD-2026-11.” Màn hình xem trước trống, tổng nguồn/phân bổ/chênh lệch đều 0 | **Đạt** |
| Hồi quy: khôi phục A/B và bảng đo đúng | Xem trước A=7.000.000, B=3.000.000; tổng 10.000.000, chênh lệch 0; ghi sổ thành công | Xem trước hiện Công bảo hành 7.000.000 và Điều phối giao hàng 3.000.000. Danh sách hóa đơn hiển thị TB004 đã ghi sổ | **Đạt*** |
| Mã bảng đo không tồn tại | Từ chối xem trước, báo không có phiếu số đo đã xác nhận | Với `CLOUD-NOT-FOUND-TC06`, hệ thống báo “Dòng 1: không có phiếu số đo đã xác nhận cho bảng đo CLOUD-NOT-FOUND-TC06.” Sau khi đổi lại đúng mã, xem trước trở lại A=7.000.000/B=3.000.000 | **Đạt** |
| TB005 và đối chiếu hóa đơn | TB005 vẫn phân bổ trực tiếp 2.000.000 cho A; tổng nguồn và phân bổ khớp | Ảnh TB005 cho thấy Direct, Công bảo hành, 2.000.000. Báo cáo Bill Reconciliations tháng 10–11: nguồn 14.400.000, đã phân bổ 14.400.000, chênh lệch 0; riêng tháng 11 là 12.000.000/12.000.000 | **Đạt*** |
| Đếm register ProjectCosts | TB004 có 2 phát sinh; toàn hệ thống có 6 | Chưa có ảnh màn hình register để xác nhận số đếm trực tiếp | **Chưa xác minh** |

## Kết luận

**Đạt có giới hạn (Đạt*)** cho hành vi PB-01: cả hai tình huống âm từ chối đúng, dữ liệu A/B khôi phục cho ra tỷ lệ 7/3, hóa đơn TB004 được ghi sổ và TB005 vẫn phân bổ trực tiếp cho A; báo cáo đối chiếu khớp 14.400.000 VND với chênh lệch 0. Chưa xác minh trực tiếp tổng 6 dòng `ProjectCosts` và chưa có bằng chứng định danh đây là bản sao sau TC-05. Không kết luận hai mục này đã đạt.

## Bằng chứng

- [Thiếu B: thông báo lỗi](tc06-missing-project-b-error.png)
- [Thiếu B: xem trước rỗng](tc06-missing-project-b-preview.png)
- [A/B khôi phục: xem trước 7/3](tc06-restored-usage-preview.png)
- [Mã bảng đo không tồn tại: thông báo lỗi](tc06-unknown-meter-error.png)
- [Mã bảng đo đúng: xem trước 7/3](tc06-restored-meter-preview.png)
- [Danh sách hóa đơn đã ghi sổ](tc06-posted-bills.png)
- [TB005 Direct cho Công bảo hành](tc06-tb005-direct-to-a.png)
- [Phiếu số đo A/B đã xác nhận](tc06-confirmed-usage-a-b.png)
- [Bill Reconciliations tháng 10–11](tc06-bill-reconciliations.png)
