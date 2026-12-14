# TC-07 — Kiểm tra phạm vi báo cáo của PMA và PMB (TV4 · v2.1)

| Trường | Thông tin |
|---|---|
| Mã ca | TC-07 (phần phạm vi báo cáo theo quyền của TV4) |
| Người phụ trách | TV4 (phối hợp TV5) |
| Ngày chạy | 14/12/2026 |
| Phiên bản .dt / infobase | `HelloWorld_v2.1.dt` (SHA-256: `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`), infobase riêng `ib\v2.1-report`, 1C:Enterprise Training `8.3.25.1445` |
| Phiên bản cấu hình | Commit `7d48756` (v2.1 có 3 phân hệ và 3 icon) |
| Kết luận | **Đạt** |
| Người kiểm | TV4 (thực hiện trực tiếp trên giao diện 1C:Enterprise v2.1) |

---

## Kết quả kiểm tra phạm vi báo cáo `ProjectBudgetComparisons`

| Tài khoản | Phân công (`ProjectAssignments`) | Bộ lọc kỳ | Kỳ vọng phạm vi | Thực tế quan sát trên giao diện v2.1 | Kết luận | Bằng chứng |
|---|---|---|---|---|---|---|
| `PMA` | Dự án A (`Cổng bảo hành`) | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án A; Dự án B, C, D, E không hiển thị | Menu chỉ có `Project Budgeting` và `Usage Tracking`; báo cáo chỉ hiển thị đúng 1 dòng `Cổng bảo hành` (`8.500.000` / `9.000.000` / `-500.000`, **Vượt hạn mức**); không thấy dự án ngoài phân công | **Đạt** | [pma-report-status-only.png](../../TC-05/tv4/pma-report-status-only.png) |
| `PMB` | Dự án B (`Điều phối giao hàng`) | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án B; Dự án A, C, D, E không hiển thị | Menu chỉ có `Project Budgeting` và `Usage Tracking`; báo cáo chỉ hiển thị đúng 1 dòng `Điều phối giao hàng` (`4.000.000` / `3.000.000` / `1.000.000`, **Còn hạn mức**); không thấy dự án ngoài phân công | **Đạt** | [pmb-report-status-only.png](../../TC-05/tv4/pmb-report-status-only.png) |
