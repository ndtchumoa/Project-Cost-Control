# TC-07 — Phạm vi dự án và vòng đời trên v1

- Ngày kiểm: 14/12/2026, 1C Training `8.3.25.1560`.
- Tệp phục hồi: `Project-Cost-Control-v1.dt`. Xem SHA-256 trong [mốc v1 trong sổ kiểm thử](../../../test-results.md#bản-v1-dùng-để-kiểm-tc-05-và-tc-07).
- Các thao tác kiểm chạy trên infobase riêng. BP-X02 được tạo và trả lại trên bản sao này.

| Tài khoản | Kết quả thực tế |
|---|---|
| EngineerA | Danh sách chỉ có dự án A. Mở phiếu số đo B và tạo phiếu cho B đều bị chặn. |
| PMA | Mở và xác nhận phiếu số đo B bị chặn. Báo cáo và các register chỉ trả dự án A. |
| PMB | Báo cáo và các register chỉ trả dự án B. Gửi BP-X02, nhật ký có một lần chuyển trạng thái. |
| Accountant | Đọc được phiếu B đã xác nhận. Mở phiếu số đo chưa xác nhận bị chặn. |
| Director | Đọc được TB004. Ghi sổ hóa đơn bị chặn. Trả lại BP-X02, nhật ký có hai lần chuyển trạng thái và ghi đúng người trả lại cùng lý do “Bổ sung căn cứ tăng số giờ Cloud”. |

**Kết luận: Đạt.** [Đối chiếu hiển thị và phạm vi báo cáo](../../TC-05/tv1/ket-qua-v1.md)
