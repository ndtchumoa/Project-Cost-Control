# TC-00 — Phục hồi và kiểm nền V0 Root

| Mục | Kết quả |
|---|---|
| Người phụ trách | TV1 |
| Ngày kiểm lưu trong nhật ký | 09/12/2026 |
| Phiên bản 1C | 1C:Enterprise Training `8.3.25.1560`, dòng platform của repo `8.3.25` |
| Bản sao lưu | `HelloWorld_Training_8.3.25.1560_V0_Root.dt`. Bản dùng khi thiết lập repo có tên `HelloWorld_v0.dt` và có cùng SHA-256. |
| SHA-256 của bản sao lưu | `6177CBA2AE1C972AD36605D4811385949FA94EAAC247AB8A20CE365446CDCD88` |
| Mốc cấu hình trên Git | [`e74a4c7` — import cấu hình từ V0 Root](https://github.com/ndtchumoa/Project-Cost-Control/commit/e74a4c7fe163c794c011dfac5d82cf11dcb1b2bf) |
| Tiền điều kiện | Phục hồi V0 Root vào infobase kiểm riêng, trước khi nhập dữ liệu TC-01. |
| Kỳ vọng | Phục hồi thành công, CheckConfig không lỗi, 11 đối tượng nghiệp vụ đều có 0 bản ghi và đủ 9 tài khoản mẫu. |
| Kết luận | **Đạt** cho bản V0 Root đã kiểm. |

## Kết quả thực tế

- **Phục hồi:** nhật ký 1C ghi `Infobase successfully restored`.
- **CheckConfig:** nhật ký kiểm cấu hình sau phục hồi ghi `No errors found`.
- **Kiểm đếm:** 11/11 đối tượng nghiệp vụ có 0 bản ghi. Có 9 tài khoản mẫu.

| Nhóm | Đối tượng đã kiểm | Số bản ghi |
|---|---|---:|
| Catalog | `Projects`, `Vendors`, `Services` | 0 mỗi đối tượng |
| Document | `TechnologyBills`, `ProjectBudgets`, `UsageSubmissions`, `BudgetProposals` | 0 mỗi đối tượng |
| AccumulationRegister | `ProjectCosts` | 0 |
| InformationRegister | `ApprovedBudgets`, `ProjectAssignments`, `HistoricalSourceDocuments` | 0 mỗi đối tượng |

Tài khoản mẫu gồm `Admin`, `Accountant`, `Director`, `EngineerA`, `EngineerB`, `EngineerC`, `PMA`, `PMB` và `PMC`. Quyền theo từng dự án được kiểm sau khi nhập phân công ở TC-01.

**Bằng chứng:** [Trích đoạn log phục hồi, CheckConfig và kiểm đếm](trich-log-tc-00.txt). Kết luận dựa trên nhật ký đã lưu của lần kiểm V0 ngày 09/12/2026.
