# TC-07 — Quyền chéo, vòng đời và phạm vi báo cáo

- **Người kiểm:** TV5
- **Ngày chạy:** 2026-12-14
- **Phiên bản:** 1C Training 8.3.25.1445
- **Infobase:** 1chahaha
- **Bản dùng để kiểm:** TV5 xác nhận đây là bản sao sau TC-05.
- **Tài khoản:** EngineerA, PMA, Accountant, Director, PMB
- **Issue:** Chưa tạo; các hành vi được thử đều khớp kỳ vọng.

## Dữ liệu và điều kiện

- EngineerA được phân công A; PMA được phân công A; PMB được phân công B.
- Phiếu B đã Confirmed: Điều phối giao hàng, tháng 11/2026, Cloud, 30 giờ, `CLOUD-2026-11` (số chứng từ 000000004 trong bản kiểm).
- US-03: A, tháng 01/2027, Cloud, 20 giờ, `CLOUD-2027-01-A`, Submitted.
- Hóa đơn thử TB006 `TC07-DIR-01`: ngày 14/12/2026, nhà cung cấp Công cụ Lạc Việt, kỳ dịch vụ 12/2026, IDE, Direct cho A, 100.000 VND. Accountant lưu nháp; Director thử ghi sổ.
- Đề xuất thử BP-X02, chứng từ 000000026: PMB, dự án B, tháng 01/2027, 4.500.000 VND, căn cứ “Dự trù số giờ Cloud tháng 01/2027”.

## Kết quả từng tình huống

| Tình huống | Kỳ vọng | Thực tế quan sát | Kết luận |
|---|---|---|---|
| EngineerA chọn dự án B | Chỉ được chọn A | Danh sách chọn chỉ có Công bảo hành (A) | **Đạt** |
| EngineerA xem phiếu của EngineerB | Không thấy/không mở được phiếu B | Danh sách EngineerA chỉ hiện các phiếu A; không thấy B 30 giờ | **Đạt** |
| PMA xem phiếu B | Không thấy/không mở được phiếu B | Danh sách PMA chỉ hiện phiếu A 70 giờ tháng 11 và A 20 giờ tháng 1; không có phiếu B | **Đạt** |
| Accountant đọc nguồn chưa xác nhận | Không được xem nguồn Submitted | Danh sách Accountant chỉ hiện hai phiếu đã xác nhận (A 70 giờ và B 30 giờ); US-03 Submitted không hiện | **Đạt** |
| Director ghi hóa đơn | Thao tác ghi sổ bị chặn | Director mở được TB006 nháp nhưng thao tác ghi lại/kết chuyển không khả dụng; danh sách TB006 không có dấu đã ghi sổ | **Đạt** |
| Director trả lại BP-X02 | Returned; lý do và actor được ghi vào Transitions | BP-X02 #000000026 chuyển submitted → returned. Lý do “Bổ sung căn cứ tăng số giờ Cloud”; actor ID `d817b722-df2a-4790-8a42-00210032769f`; thời điểm 14/12/2026 4:16:30 PM | **Đạt** |
| Báo cáo PMA chỉ trong phạm vi A | Chỉ hiện A; tháng 11 hạn mức 8.500.000, thực tế 9.000.000, còn lại −500.000 VND | Kỳ báo cáo 08–12/2026; chỉ hiện Công bảo hành (A), dòng tháng 11 khớp 8.500.000/9.000.000/−500.000 VND | **Đạt** |
| Báo cáo PMB chỉ trong phạm vi B | Chỉ hiện B; tháng 11 hạn mức 4.000.000, thực tế 3.000.000, còn lại 1.000.000 VND | Kỳ báo cáo 08–12/2026; chỉ hiện Điều phối giao hàng (B), dòng tháng 11 khớp 4.000.000/3.000.000/1.000.000 VND | **Đạt** |

## Kết luận

**Đạt.** Các vai trò không truy cập được dự án/nguồn ngoài phạm vi theo các màn hình đã kiểm tra; Director không ghi sổ được hóa đơn; thao tác trả lại BP-X02 ghi đúng trạng thái, lý do và actor trong Transitions. Báo cáo PMA và PMB lần lượt chỉ hiện dự án A và B với số liệu tháng 11 khớp. Hai báo cáo được chạy với kỳ 08–12/2026; dòng tháng 11 được đối chiếu trực tiếp.

## Bằng chứng

- [EngineerA — danh sách dự án được chọn](tc07-engineera-project-picker.png)
- [EngineerA — danh sách Usage Submissions](tc07-engineera-usage-list.png)
- [PMA — danh sách Usage Submissions](tc07-pma-usage-list.png)
- [Accountant — chỉ thấy nguồn đã xác nhận](tc07-accountant-confirmed-usage-only.png)
- [Accountant — hóa đơn nháp TB006](tc07-accountant-draft-bill.png)
- [Director — không thể ghi sổ hóa đơn](tc07-director-cannot-post-bill.png)
- [Danh sách hóa đơn — TB006 chưa ghi sổ](tc07-director-bill-list-unposted.png)
- [PMB — BP-X02 đã gửi](tc07-pmb-proposal-submitted.png)
- [Director — BP-X02 Returned và Transitions](tc07-director-return-transition.png)
- [PMA — báo cáo chỉ trong phạm vi A](tc07-pma-budget-report-scope.png)
- [PMB — báo cáo chỉ trong phạm vi B](tc07-pmb-budget-report-scope.png)
