# TC-01 — Danh mục và phân công dự án

**Người bàn giao** · TV1  
**Người nhận** · TV5  
**Ngày đối chiếu** · 14/12/2026

| Mục | Thông tin |
|---|---|
| Bản đối chiếu | `HelloWorld_v2.1.dt` có ba icon, chia sẻ riêng trong đội |
| Nền tảng | 1C:Enterprise Training `8.3.25.1560` |
| Commit cấu hình | [`7d48756`](https://github.com/ndtchumoa/Project-Cost-Control/commit/7d487569e613645578f7b72018bff44d8cdd4490) |
| SHA-256 | `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5` |
| Tài khoản và kỳ | `Admin` kiểm kê danh mục và phân công. Ca dữ liệu nền áp dụng cho toàn infobase. |
| Dữ liệu đối chiếu | Dự án A–E, nhà cung cấp V001–V005, dịch vụ S001–S005 và các dòng `ProjectAssignments`. |

## Bảng kiểm

| Đối tượng | Kỳ vọng | Thực tế theo log v2.1 sau khi thêm icon |
|---|---:|---|
| `Projects` | 5 | **5**, đủ A–E |
| `Vendors` | 5 | **5**, đủ V001–V005 |
| `Services` | 5 | **5**, đủ S001–S005 và đơn vị đo tương ứng |
| `ProjectAssignments` | 8 | **8**, đúng tài khoản, dự án và vai trò |

| Vai trò | Phân công xác nhận trong log |
|---|---|
| `TechnicalEmployee` | EngineerA → A, EngineerB → B, EngineerC → C |
| `ProjectManager` | PMA → A, PMB → B, PMC → C, D và E |

## Kết luận và bằng chứng

- **Phục hồi và CheckConfig · Đạt.** Tệp đem đối chiếu có SHA-256 như bảng trên, phục hồi thành công vào infobase riêng và Designer báo `No errors found`.
- **Kiểm đếm và phân công · Đạt kỹ thuật theo log v2.1 sau cập nhật icon.** Đối chiếu trước và sau cập nhật cho thấy **225/225 dòng** kiểm kê giống nhau.
- **Kiểm đếm lại qua Enterprise · Bị chặn.** 1C Training báo `Infobase connections limitation reached`. TV5 ghi kết quả kiểm độc lập sau khi chạy trên bản sẽ nộp.

[Bằng chứng kiểm kê đã tổng hợp](tc-01-bang-chung-v2.1.txt) · [Phiếu tổng hợp kiểm kỹ thuật](../../kiem-ky-thuat-v2-v2.1.md#tc-01-04) · [Sổ kiểm thử](../../../test-results.md)
