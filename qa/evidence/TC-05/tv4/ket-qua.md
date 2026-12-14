# TC-05 — Báo cáo và đối chiếu bộ chuẩn (Bản v1.0.0)

| Trường | Thông tin |
|---|---|
| Mã ca | TC-05 |
| Người phụ trách | TV4 — Báo cáo, số liệu và truy nguyên |
| Ngày chạy | 14/12/2026 |
| Phiên bản .dt / infobase | `HelloWorld_v1.dt` (SHA-256: `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A`), phục hồi vào infobase riêng `Project-Cost-Control\ib` trên 1C:Enterprise Training `8.3.25.1445` |
| Phiên bản cấu hình | Release `v1.0.0` (commit `0d23ddc`) |
| Tiền điều kiện | Bộ chuẩn TC-01–04 đã nạp đủ trong `HelloWorld_v1.dt`: 5 hóa đơn, 6 phát sinh `ProjectCosts`, 5 phiếu `ProjectBudgets`, 25 hạn mức `ApprovedBudgets`, phân công `PMA → A`, `PMB → B` |
| Kết luận | **Đạt** (đã khắc phục hoàn toàn lỗi chỉ hiện cột Trạng thái của PMA/PMB ở lần kiểm trước) |
| Người kiểm | TV4 (thực hiện trên giao diện 1C:Enterprise); TV1 đã đối chiếu kỹ thuật tại [ket-qua-v1.md](../tv1/ket-qua-v1.md) |

---

## 1. Bảng đối chiếu Kỳ vọng / Thực tế theo vai trò và kỳ

| Lượt | Tài khoản | Báo cáo | Bộ lọc kỳ | Kỳ vọng | Thực tế trên giao diện `v1` | Kết luận | Bằng chứng |
|---|---|---|---|---|---|---|---|
| TC-05.1 | `Accountant` | `BillReconciliations` | `01/10/2026 – 01/11/2026` | 5 hóa đơn; Nguồn = `14.400.000`, Đã phân bổ = `14.400.000`, Chênh lệch = `0` | Đủ 5 hóa đơn (`API-1026`, `LT-1026`, `GS-1026`, `CL-1126`, `IDE-1126`); Nguồn = `14.400.000`, Đã phân bổ = `14.400.000`, Chênh lệch = `0` | **Đạt** | [bill-reconciliations-v1.png](bill-reconciliations-v1.png) |
| TC-05.2 | `Director` | `ProjectBudgetComparisons` | `01/08/2026 – 01/12/2026` | 25 dòng dự án–tháng; Hạn mức `72.500.000`, Thực tế `14.400.000`, Còn lại `58.100.000` | Đủ 25 dòng 08–12/2026; Tổng Hạn mức `72.500.000`, Thực tế `14.400.000`, Còn lại `58.100.000`; tháng 11 A vượt `500.000`, B còn `1.000.000` | **Đạt** | [director-report-detail-v1.png](director-report-detail-v1.png) · [director-report-total-v1.png](director-report-total-v1.png) |
| TC-05.3 | `PMA` | `ProjectBudgetComparisons` | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án A (`Cổng bảo hành`), đủ 5 cột; Hạn mức `8.500.000`, Thực tế `9.000.000`, Còn lại `-500.000` (**Vượt hạn mức**); không thấy Dự án B | Hiển thị đủ 5 cột (`Dự án`, `Trạng thái`, `Hạn mức`, `Thực tế`, `Còn lại`); chỉ có `Cổng bảo hành`: `8.500.000` / `9.000.000` / `-500.000` (**Vượt hạn mức**) | **Đạt** | [pma-report-nov-v1.png](pma-report-nov-v1.png) |
| TC-05.4 | `PMB` | `ProjectBudgetComparisons` | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án B (`Điều phối giao hàng`), đủ 5 cột; Hạn mức `4.000.000`, Thực tế `3.000.000`, Còn lại `1.000.000` (**Còn hạn mức**); không thấy Dự án A | Hiển thị đủ 5 cột (`Dự án`, `Trạng thái`, `Hạn mức`, `Thực tế`, `Còn lại`); chỉ có `Điều phối giao hàng`: `4.000.000` / `3.000.000` / `1.000.000` (**Còn hạn mức**) | **Đạt** | [pmb-report-nov-v1.png](pmb-report-nov-v1.png) |

---

## 2. Bảng truy nguyên số liệu tháng 11/2026 về chứng từ gốc (`TB004`, `TB005`, `PB004`)

| Dự án (Tháng 11/2026) | Chỉ tiêu trên báo cáo | Giá trị (VND) | Nguồn truy nguyên |
|---|---|---:|---|
| **A — Cổng bảo hành** | Hạn mức (`ApprovedBudgets`) | `8.500.000` | Phiếu ngân sách tháng 11 **`PB004`** (từ đề xuất đã duyệt của PMA) |
| **A — Cổng bảo hành** | Thực tế (`ProjectCosts`) | `9.000.000` | **`TB004`** (`CL-1126`, phân bổ ByUsage 70% = `7.000.000`) + **`TB005`** (`IDE-1126`, Direct = `2.000.000`) |
| **A — Cổng bảo hành** | Còn lại / Trạng thái | `-500.000` (**Vượt hạn mức**) | `8.500.000 − 9.000.000 = -500.000` |
| **B — Điều phối giao hàng** | Hạn mức (`ApprovedBudgets`) | `4.000.000` | Phiếu ngân sách tháng 11 **`PB004`** (từ đề xuất đã duyệt của PMB) |
| **B — Điều phối giao hàng** | Thực tế (`ProjectCosts`) | `3.000.000` | **`TB004`** (`CL-1126`, phân bổ ByUsage 30% = `3.000.000`) |
| **B — Điều phối giao hàng** | Còn lại / Trạng thái | `1.000.000` (**Còn hạn mức**) | `4.000.000 − 3.000.000 = 1.000.000` |

---

## 3. Lịch sử đối chiếu trước khi sửa lỗi (bản cũ)

Các ảnh cũ lưu cùng thư mục (`bill-reconciliations.png`, `director-report-detail.png`, `director-report-total.png`, `pma-report-status-only.png`, `pmb-report-status-only.png`) ghi nhận hiện trạng **trước bản `v1.0.0`** (khi PMA/PMB chỉ hiển thị cột *Trạng thái*). Trên bản `HelloWorld_v1.dt`, lỗi đã được khắc phục hoàn toàn và xác nhận lại bằng 5 ảnh `-v1.png` ở mục 1.
