# TC-05 — Đối chiếu báo cáo trên v1

- Ngày kiểm: 14/12/2026, 1C Training `8.3.25.1560`.
- Tệp phục hồi: `Project-Cost-Control-v1.dt`. Xem SHA-256 trong [mốc v1 trong sổ kiểm thử](../../../test-results.md#bản-v1-dùng-để-kiểm-tc-05-và-tc-07).
- Cách kiểm: kết xuất báo cáo bằng bộ máy DCS dưới từng tài khoản, đối chiếu các ô hiển thị với kết quả truy vấn và kiểm tra phạm vi sổ dưới quyền phiên đăng nhập.

| Tài khoản | Báo cáo và kỳ | Kết quả thực tế |
|---|---|---|
| Accountant | BillReconciliations, 10–11/2026 | 5 hóa đơn. Tiền nguồn và phân bổ cùng 14.400.000 VND, chênh lệch 0. |
| Director | ProjectBudgetComparisons, 08–12/2026 | 25 dòng dự án–tháng. Hạn mức 72.500.000, thực tế 14.400.000, còn lại 58.100.000 VND. |
| PMA | ProjectBudgetComparisons, 11/2026 | Chỉ thấy A — Cổng bảo hành. Hạn mức 8.500.000, thực tế 9.000.000, còn lại −500.000 VND, **Vượt hạn mức**. |
| PMB | ProjectBudgetComparisons, 11/2026 | Chỉ thấy B — Điều phối giao hàng. Hạn mức 4.000.000, thực tế 3.000.000, còn lại 1.000.000 VND, **Còn hạn mức**. |

Cả hai bản kết xuất của PM đều có **Dự án, Hạn mức, Thực tế, Còn lại và Trạng thái**. PMA đọc được 5 dòng hạn mức và 2 phát sinh của riêng A. PMB đọc được 5 dòng hạn mức và 1 phát sinh của riêng B.

**Kết luận: Đạt.** [Kết quả trước khi sửa](../tv4/ket-qua.md)
