# TC-07 — Kiểm tra phạm vi báo cáo của PMA và PMB (TV4)

| Trường | Thông tin |
|---|---|
| Mã ca | TC-07 (phần phạm vi báo cáo theo quyền của TV4) |
| Người phụ trách | TV4 (phối hợp TV5) |
| Ngày chạy | 14/12/2026 |
| Phiên bản .dt / infobase | `HelloWorld_v1.dt` (SHA-256: `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A`), infobase riêng `Project-Cost-Control\ib`, 1C:Enterprise Training `8.3.25.1445` |
| Phiên bản cấu hình | Release `v1.0.0` (commit `0d23ddc`) |
| Kết luận | **Đạt** |
| Người kiểm | TV4 (thực hiện trên giao diện 1C:Enterprise); đối chiếu cùng [ket-qua-v1.md](../tv1/ket-qua-v1.md) của TV1 |

---

## Kết quả kiểm tra phạm vi báo cáo `ProjectBudgetComparisons`

| Tài khoản | Phân công (`ProjectAssignments`) | Bộ lọc kỳ | Kỳ vọng phạm vi | Thực tế quan sát trên giao diện `v1` | Kết luận | Bằng chứng |
|---|---|---|---|---|---|---|
| `PMA` | Dự án A (`Cổng bảo hành`) | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án A; Dự án B, C, D, E không hiển thị | Chỉ hiển thị đúng 1 dòng dự án `Cổng bảo hành` (`8.500.000` / `9.000.000` / `-500.000`, *Vượt hạn mức*); không thấy dự án ngoài phân công | **Đạt** | [pma-report-nov-v1.png](../../TC-05/tv4/pma-report-nov-v1.png) |
| `PMB` | Dự án B (`Điều phối giao hàng`) | `01/11/2026 – 30/11/2026` | Chỉ thấy Dự án B; Dự án A, C, D, E không hiển thị | Chỉ hiển thị đúng 1 dòng dự án `Điều phối giao hàng` (`4.000.000` / `3.000.000` / `1.000.000`, *Còn hạn mức*); không thấy dự án ngoài phân công | **Đạt** | [pmb-report-nov-v1.png](../../TC-05/tv4/pmb-report-nov-v1.png) |
