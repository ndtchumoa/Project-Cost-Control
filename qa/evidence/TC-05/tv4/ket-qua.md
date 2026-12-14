# TC-05 — Báo cáo và đối chiếu bộ chuẩn (v2.1 có ba icon)

| Trường | Thông tin |
|---|---|
| Mã ca | TC-05 |
| Người phụ trách | TV4 — Báo cáo, số liệu và truy nguyên |
| Ngày chạy | 14/12/2026 |
| Phiên bản .dt / infobase | `HelloWorld_v2.1.dt` (SHA-256: `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`), phục hồi vào infobase riêng `ib\v2.1-report` trên 1C:Enterprise Training `8.3.25.1445` (cùng dòng `8.3.25.x` với hồ sơ nhóm `8.3.25.1560`) |
| Phiên bản cấu hình | Commit `7d48756` (v2.1 có 3 phân hệ và 3 icon: `Usage Tracking`, `Billing and Allocation`, `Project Budgeting`) |
| Tiền điều kiện | Bộ chuẩn TC-01–04 trong `HelloWorld_v2.1.dt`: 5 hóa đơn, 6 phát sinh `ProjectCosts`, 5 phiếu `ProjectBudgets`, 25 hạn mức `ApprovedBudgets`, phân công `PMA → A`, `PMB → B` |
| Kết luận | **Đạt** |
| Người kiểm | TV4 (thực hiện trực tiếp trên giao diện 1C:Enterprise v2.1) |

---

## 1. Bảng đối chiếu Kỳ vọng / Thực tế theo vai trò và kỳ

| Lượt | Tài khoản | Đường dẫn báo cáo (v2.1) | Bộ lọc kỳ | Kỳ vọng | Thực tế trên giao diện v2.1 | Kết luận | Bằng chứng |
|---|---|---|---|---|---|---|---|
| TC-05.1 | `Accountant` | **Billing and Allocation → Reports → Bill Reconciliations** | `01/10/2026 – 01/11/2026` | 5 hóa đơn; Nguồn = `14.400.000`, Đã phân bổ = `14.400.000`, Chênh lệch = `0` | Đủ 5 hóa đơn (`API-1026`, `LT-1026`, `GS-1026`, `CL-1126`, `IDE-1126`); Nguồn = `14.400.000`, Đã phân bổ = `14.400.000`, Chênh lệch = `0` | **Đạt** | [bill-reconciliations.png](bill-reconciliations.png) |
| TC-05.2 | `Director` | **Project Budgeting → Reports → Project Budget Comparisons** | `01/08/2026 – 01/12/2026` | 25 dòng dự án–tháng; Hạn mức `72.500.000`, Thực tế `14.400.000`, Còn lại `58.100.000` | Đủ 25 dòng 08–12/2026; Tổng Hạn mức `72.500.000`, Thực tế `14.400.000`, Còn lại `58.100.000`; tháng 11 A vượt `500.000`, B còn `1.000.000` | **Đạt** | [director-report-detail.png](director-report-detail.png) · [director-report-total.png](director-report-total.png) |
| TC-05.3 | `PMA` | **Project Budgeting → Reports → Project Budget Comparisons** | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án A (`Cổng bảo hành`), đủ 5 cột; Hạn mức `8.500.000`, Thực tế `9.000.000`, Còn lại `-500.000` (**Vượt hạn mức**); không thấy Dự án B | Hiển thị đủ 5 cột (`Dự án`, `Trạng thái`, `Hạn mức`, `Thực tế`, `Còn lại`); chỉ có `Cổng bảo hành`: `8.500.000` / `9.000.000` / `-500.000` (**Vượt hạn mức**) | **Đạt** | [pma-report-status-only.png](pma-report-status-only.png) |
| TC-05.4 | `PMB` | **Project Budgeting → Reports → Project Budget Comparisons** | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án B (`Điều phối giao hàng`), đủ 5 cột; Hạn mức `4.000.000`, Thực tế `3.000.000`, Còn lại `1.000.000` (**Còn hạn mức**); không thấy Dự án A | Hiển thị đủ 5 cột (`Dự án`, `Trạng thái`, `Hạn mức`, `Thực tế`, `Còn lại`); chỉ có `Điều phối giao hàng`: `4.000.000` / `3.000.000` / `1.000.000` (**Còn hạn mức**) | **Đạt** | [pmb-report-status-only.png](pmb-report-status-only.png) |

---

## 2. Bảng truy nguyên số liệu tháng 11/2026 về chứng từ gốc (`TB004`, `TB005`, `PB004`)

| Dự án (Tháng 11/2026) | Chỉ tiêu trên báo cáo | Giá trị (VND) | Nguồn truy nguyên |
|---|---|---:|---|
| **A — Cổng bảo hành** | Hạn mức (`ApprovedBudgets`) | `8.500.000` | Phiếu ngân sách tháng 11 **`PB004`** (số `000000004`, từ đề xuất đã duyệt của PMA) |
| **A — Cổng bảo hành** | Thực tế (`ProjectCosts`) | `9.000.000` | **`TB004`** (`CL-1126`, phân bổ ByUsage 70% = `7.000.000`) + **`TB005`** (`IDE-1126`, Direct = `2.000.000`) |
| **A — Cổng bảo hành** | Còn lại / Trạng thái | `-500.000` (**Vượt hạn mức**) | `8.500.000 − 9.000.000 = -500.000` |
| **B — Điều phối giao hàng** | Hạn mức (`ApprovedBudgets`) | `4.000.000` | Phiếu ngân sách tháng 11 **`PB004`** (số `000000004`, từ đề xuất đã duyệt của PMB) |
| **B — Điều phối giao hàng** | Thực tế (`ProjectCosts`) | `3.000.000` | **`TB004`** (`CL-1126`, phân bổ ByUsage 30% = `3.000.000`) |
| **B — Điều phối giao hàng** | Còn lại / Trạng thái | `1.000.000` (**Còn hạn mức**) | `4.000.000 − 3.000.000 = 1.000.000` |
