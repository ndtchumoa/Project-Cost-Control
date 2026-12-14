# Tổng hợp kiểm kỹ thuật v2 và v2.1

Ngày kiểm 14/12/2026 · 1C:Enterprise Training 8.3.25.1560. Phiếu này tổng hợp các lần kiểm kỹ thuật đã thực hiện để TV5 có căn cứ chạy độc lập.

| Mốc | Phạm vi thực tế |
| --- | --- |
| V0 Root | TC-00 phục hồi, CheckConfig và đối chiếu mốc dữ liệu trống theo [phiếu TV1](TC-00/tv1/ket-qua.md). |
| v2 · `Project-Cost-Control-v2.dt` | Kiểm bộ dữ liệu, hai báo cáo, quyền chéo, PB-01 và các tình huống TC-08/09 trên bản sao riêng. |
| v2.1 trước icon · SHA-256 `DC2A0A303D949F022D3FBF3F8888AB0B2D7F002F8F4C379F016787A1DF82DFA7` | Kiểm menu trên giao diện với năm vai trò đại diện, quyền với chín tài khoản mẫu, chạy lại TC-05/06/07 trên bản sao. Phục hồi và đối chiếu dữ liệu với v2. |
| v2.1 có icon · `HelloWorld_v2.1.dt` | Kiểm ba icon trên bản sao và infobase chính. Tệp phục hồi vào infobase mới và qua CheckConfig. Cấu hình có icon khớp bản đã kiểm. Đối chiếu 225 dòng kiểm tra của infobase chính trước/sau cập nhật khớp nhau. Đây là bản dùng cho báo cáo. |

**SHA-256 của tệp nhóm dùng:** `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`. TV1 gửi .dt qua kênh riêng. [Commit cấu hình v2.1](https://github.com/ndtchumoa/Project-Cost-Control/commit/7d487569e613645578f7b72018bff44d8cdd4490) và [hồ sơ bàn giao](../../docs/submission/index.md) dùng để đối chiếu phiên bản.

<a name="tc-01-04"></a>

## TC-01–04 — Đối chiếu bộ dữ liệu

- **TC-01:** 5 Projects, 5 Vendors, 5 Services và 8 ProjectAssignments. PMA thấy A, PMB thấy B, PMC thấy C/D/E. EngineerA thao tác với A và bị chặn khi tạo phiếu của B.
- **TC-02:** 5 phiếu và 7 bước chuyển. US-01 là A kỳ 11/2026, 70 giờ máy. US-02 là B cùng kỳ, 30 giờ máy. Cả hai đều Confirmed và dùng mã `CLOUD-2026-11`. US-03 Submitted, US-04 Returned với lý do “Bổ sung bảng đo gốc”, US-05 Draft số đo 50 kỳ 02/2027. Đơn vị được lưu vào phiếu khi gửi, nên US-05 ở Draft còn trống trường này.
- **TC-03:** 5 hóa đơn đã ghi sổ, 6 phát sinh. TB004/CL-1126 có hai dòng A 7.000.000 và B 3.000.000 VND. TB005/IDE-1126 có 2.000.000 VND cho A.
- **TC-04:** 25 đề xuất Approved với 50 bước chuyển, 5 phiếu ngân sách tháng đã ghi sổ và 25 dòng ApprovedBudgets.

<a name="tc-05-07"></a>

## TC-05–07 — Hồi quy v2.1

| Ca | Bằng chứng kỹ thuật trên bản sao v2.1 trước icon |
| --- | --- |
| TC-05 | **Billing and Allocation → Reports → Bill Reconciliations** cho Accountant kỳ 10–11/2026 trả 5 hóa đơn, 14.400.000 VND tiền nguồn và phân bổ, chênh lệch 0. **Project Budgeting → Reports → Project Budget Comparisons** cho Director kỳ 08–12/2026 trả 25 dòng, hạn mức 72.500.000, thực tế 14.400.000 và còn lại 58.100.000 VND. Kỳ 11, PMA thấy A với 8.500.000 / 9.000.000 / −500.000 VND, PMB thấy B với 4.000.000 / 3.000.000 / 1.000.000 VND. |
| TC-06 | Accountant có quyền thao tác trên TB004 đã ghi sổ. Hủy ghi sổ còn 0 dòng của TB004 và 4 dòng toàn hệ thống. Bỏ B bị chặn khi xem trước và ghi sổ. Gắn lại nguồn B, xem trước lệch 0, ghi sổ và ghi lại ra đúng 2 dòng 7/3 triệu VND, toàn hệ thống có 6 dòng. Mã `CLOUD-INVALID` bị chặn. |
| TC-07 | EngineerA và PMA bị chặn khi mở phiếu của B, PMA cũng bị chặn xác nhận. Accountant chỉ đọc nguồn đã xác nhận. Director bị chặn ghi sổ hóa đơn, trả lại BP-X02 với lý do “Bổ sung căn cứ tăng số giờ Cloud” và người thao tác được ghi vào Transitions. |

Menu của Admin có đủ ba phân hệ, với **Project Assignments** trong **Project Budgeting**. Accountant và Director thấy **Billing and Allocation** và **Project Budgeting**. Project Manager thấy **Usage Tracking** và **Project Budgeting**. Technical Employee thấy **Usage Tracking**.

<a name="tc-08-09"></a>

## TC-08–09 — Ca âm và hồi quy trên v2

| Ca | Thao tác đã kiểm | Kết quả ghi nhận |
| --- | --- | --- |
| TC-08 | Accountant lưu hóa đơn V001 với số ` cl-1126 `. | Bị chặn do số hóa đơn trùng sau chuẩn hóa. TB004 giữ hai phát sinh gốc. |
| TC-08 | Director ghi phiếu thứ hai cho tháng 11/2026. | Bị chặn vì tháng đã có chứng từ ngân sách ghi sổ. |
| TC-08 | Hủy PB004, ghi lại tháng 11 thiếu dự án A. | Báo cáo của A còn chi phí 9.000.000 VND và hiện **Chưa có ngân sách**. |
| TC-08 | Lập hạn mức 0 cho A tháng 03/2027, sau đó ghi thêm chi phí 100 VND. | Hạn mức 0 được ghi nhận. Có chi phí 100 VND thì số còn lại là −100 VND, trạng thái **Vượt hạn mức**. |
| TC-09 | Phân bổ 100 VND cho ba dự án có cùng số đo 1. | A/B/C nhận 34/33/33 VND. Tổng 100 VND và đúng 3 dòng khi ghi sổ. |
| TC-09 | Hủy và ghi lại TB004, PB004 trên bản sao. | Hủy TB004 giảm 10 triệu VND, ghi lại có đúng 2 phát sinh. Hủy PB004 bỏ 5 hạn mức tháng 11, tổng số hạn mức đổi 25 → 20 → 25 khi ghi lại. |

TV5 phục hồi đúng bản v2.1 có icon, chạy hai báo cáo, kiểm PB-01 và quyền chéo trên bản sao riêng, rồi đối chiếu với PDF trước khi chốt.
