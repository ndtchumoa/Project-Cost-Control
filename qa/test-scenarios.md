# Kịch bản kiểm thử Project Cost Control

Dùng `HelloWorld_v2.1.dt` có ba icon trên **1C:Enterprise Training 8.3.25.1560** để nghiệm thu và chụp ảnh báo cáo. Xem [hồ sơ v2.1 và SHA-256](../docs/submission/index.md), [quy tắc và tiêu chí kiểm](../docs/02-mo-hinh-1c-va-kiem-thu.md) và [dữ liệu mẫu](../docs/05-du-lieu-mau-va-ban-giao.md).

## Chuẩn bị và ghi kết quả

- Nhận tệp qua kênh riêng của đội, kiểm SHA-256 rồi [phục hồi vào infobase riêng](../docs/04-huong-dan-thanh-vien.md#phục-hồi-bản-viết-báo-cáo). Đăng nhập lần lượt theo vai trò.
- **TC-00** dùng V0 Root để kiểm mốc trống. Trên **v2.1**, TC-01–05 đối chiếu bộ mẫu đã có sẵn. Khi cần dựng lại từ V0 đã nạp cấu hình Git, nhập liệu theo file 05 trước khi đối chiếu.
- Dùng **bản sao kiểm thử** cho TC-06–09 và bước thử trước/sau ghi sổ của TC-04. Tạo lại bản sao chuẩn nếu ca trước đã làm thay đổi dữ liệu.
- Ghi ngày, người kiểm, tên bản và SHA-256, tài khoản, kỳ, mã chứng từ, kỳ vọng, thực tế và bằng chứng ở `evidence/<TC>/<tvN>/`. Cập nhật [sổ kết quả](test-results.md) theo đúng phiên bản đã chạy.
- **Đạt** khi thực tế khớp kỳ vọng, kể cả trường hợp hệ thống chặn đúng một thao tác thử. **Không đạt** khi thực tế sai kỳ vọng. **Bị chặn** khi lỗi môi trường hoặc thiếu điều kiện làm ca không thể tiếp tục. **Chưa chạy** khi chưa thực hiện.

## TC-00 — Phục hồi V0 và kiểm nền

**Phụ trách:** TV1 và TV5. **Tài khoản:** Admin. **Dữ liệu:** V0 Root, infobase mới.

1. Phục hồi V0 Root vào infobase riêng. Chạy `CheckConfig`, rồi mở Enterprise bằng Admin.
2. Đối chiếu 3 danh mục, 4 loại chứng từ và 4 register nghiệp vụ. Kiểm danh sách tài khoản mẫu.
3. **Kỳ vọng:** phục hồi thành công, `CheckConfig` không lỗi, 11 đối tượng không có bản ghi nghiệp vụ, đủ 9 tài khoản mẫu.

**Bằng chứng:** log phục hồi/CheckConfig và bảng số đếm trước khi nạp dữ liệu.

## TC-01 — Danh mục và phân công dự án

**Phụ trách:** TV1. **Tài khoản:** Admin, sau đó PMA, PMB và PMC. **Dữ liệu:** bộ chuẩn v2.1.

| Bước | Thao tác | Kỳ vọng |
|---|---|---|
| 1 | Admin mở **Usage Tracking → Projects** và **Services**. | 5 dự án A–E và 5 dịch vụ S001–S005, đúng tên và đơn vị đo theo file 05. |
| 2 | Mở **Billing and Allocation → Vendors**. | 5 nhà cung cấp V001–V005, đúng mã và tên. |
| 3 | Mở **Project Budgeting → Project Assignments**. | 8 dòng. EngineerA/B/C lần lượt thuộc A/B/C. PMA thuộc A, PMB thuộc B, PMC thuộc C/D/E. |
| 4 | Đăng xuất và mở danh sách Projects lần lượt bằng PMA, PMB và PMC. | PMA chỉ thấy A, PMB chỉ thấy B, PMC chỉ thấy C, D, E. |

**Bằng chứng:** ảnh hoặc bảng kiểm kê danh mục/phân công, cùng kết quả hiển thị dự án theo từng phiên PM.

## TC-02 — Phiếu số đo và trạng thái

**Phụ trách:** TV2. **Tài khoản:** EngineerA, EngineerB, PMA và PMB. **Dữ liệu:** US-01 đến US-05, dịch vụ S001.

1. Mở **Usage Tracking → Usage Submissions**. Đối chiếu nhãn US với mã chứng từ thực tế, dự án, kỳ, số đo, mã bảng đo và trạng thái trong file 05.
2. Kiểm US-01 và US-02 cùng kỳ 11/2026, bảng đo `CLOUD-2026-11`, lần lượt **70/30 giờ** và đều **Confirmed**. Kiểm US-03 **Submitted**, US-04 **Returned** với lý do “Bổ sung bảng đo gốc”, US-05 **Draft** với số đo 50.
3. **Kỳ vọng:** 5 phiếu và tổng 7 dòng Transitions, theo thứ tự US-01…05 là **2/2/1/2/0**. US-05 ở Draft có thể còn trống đơn vị vì đơn vị được lưu khi gửi.

**Bằng chứng:** bảng số chứng từ thực tế, ảnh hai nguồn Cloud tháng 11 và nhật ký trạng thái.

## TC-03 — Hóa đơn và phân bổ

**Phụ trách:** TV2. **Tài khoản:** Accountant. **Dữ liệu:** TB001–TB005 kỳ 10–11/2026.

1. Mở **Billing and Allocation → Technology Bills**. Kiểm số hóa đơn, nhà cung cấp, kỳ, số tiền và trạng thái ghi sổ theo file 05.
2. Mở TB004 theo `CL-1126`. Đối chiếu dòng ByUsage **10.000.000 VND** với hai nguồn US-01 và US-02. Kiểm TB005 Direct **2.000.000 VND** cho A.
3. **Kỳ vọng:** 5 hóa đơn đã ghi sổ, 6 dòng `ProjectCosts`, tổng **14.400.000 VND**. TB004 có A **7.000.000** và B **3.000.000 VND**.

**Bằng chứng:** danh sách hóa đơn, nguồn của TB004 và bảng phát sinh `ProjectCosts`.

## TC-04 — Đề xuất, phê duyệt và ghi hạn mức

**Phụ trách:** TV3. **Tài khoản:** PMA, PMB, PMC và Director. **Dữ liệu:** 25 đề xuất và PB001–PB005, kỳ 08–12/2026.

1. Mở **Project Budgeting → Budget Proposals** và **Project Budgets**. Đối chiếu 25 đề xuất Approved với 5 phiếu tháng đã ghi sổ. So từng `SourceProposal` theo dự án, tháng và số tiền.
2. Trên bản sao, dùng Director hủy ghi sổ PB004. Chạy Project Budget Comparisons kỳ 11/2026 để kiểm chi phí A/B vẫn còn và hạn mức của tháng chưa có. Ghi lại PB004 và chạy lại báo cáo.
3. **Kỳ vọng:** 25 dòng `ApprovedBudgets` khi bộ chuẩn ghi sổ đầy đủ, tổng **72.500.000 VND**. PB004 có A **8.500.000**, B **4.000.000 VND**. Đề xuất Approved chỉ hình thành hạn mức báo cáo sau khi phiếu tháng được ghi sổ.

**Bằng chứng:** bảng liên kết đề xuất–phiếu tháng, ảnh PB004 và ảnh báo cáo trước/sau ghi sổ trên bản sao.

## TC-05 — Hai báo cáo và phạm vi dự án

**Phụ trách:** TV4. **Dữ liệu:** bộ chuẩn v2.1 đã ghi sổ đầy đủ.

| Tài khoản | Báo cáo và kỳ | Kỳ vọng |
|---|---|---|
| Accountant | **Billing and Allocation → Reports → Bill Reconciliations**, 10–11/2026 | 5 hóa đơn, tiền nguồn và phân bổ đều **14.400.000 VND**, chênh lệch **0**. |
| Director | **Project Budgeting → Reports → Project Budget Comparisons**, 08–12/2026 | 25 dòng dự án–tháng, hạn mức **72.500.000**, thực tế **14.400.000**, còn lại **58.100.000 VND**. |
| PMA | Project Budget Comparisons, 11/2026 | Chỉ hiển thị A. Hạn mức **8.500.000**, thực tế **9.000.000**, còn lại **−500.000 VND**. |
| PMB | Project Budget Comparisons, 11/2026 | Chỉ hiển thị B. Hạn mức **4.000.000**, thực tế **3.000.000**, còn lại **1.000.000 VND**. |

**Bằng chứng:** ảnh mỗi báo cáo có tài khoản và kỳ. Ảnh của PM thể hiện đủ cột **Dự án, Hạn mức, Thực tế, Còn lại, Trạng thái**.

## TC-06 — PB-01, thiếu dự án B

**Phụ trách:** TV2 và TV5. **Tài khoản:** Accountant. **Tiền điều kiện:** bản sao có TB004 `CL-1126` đã ghi sổ và US-01/02 Confirmed.

1. Mở **Billing and Allocation → Technology Bills**. Chọn TB004, thực hiện **Cancel posting** và kiểm hóa đơn đã hủy ghi sổ.
2. Bỏ dòng SourceUsage của B trên hóa đơn. Giữ US-02 Confirmed và giữ mã bảng đo `CLOUD-2026-11`. Thử ghi sổ trực tiếp trước, sau đó xem trước.
3. **Kỳ vọng khi thiếu B:** thông báo thiếu dự án B, TB004 ở nháp, xem trước không có dòng, TB004 có **0** phát sinh và toàn bộ `ProjectCosts` còn **4** dòng.
4. Thêm lại US-02. Xem trước, ghi sổ rồi ghi lại một lần nữa. **Kỳ vọng:** A **7.000.000**, B **3.000.000 VND**, TB004 đúng 2 phát sinh và toàn bộ register có 6 dòng. Trên bản sao, thử mã bảng đo không tồn tại và xác nhận xem trước bị từ chối.

**Bằng chứng:** ảnh trạng thái ban đầu, hủy ghi sổ, thông báo thiếu B, xem trước đủ A/B và số đếm phát sinh sau ghi lại. Nếu **Cancel posting** bị mờ, ghi **Bị chặn** ở bước 1 cùng tài khoản, phiên bản và ảnh.

## TC-07 — Quyền theo dự án và nhật ký

**Phụ trách:** TV5, TV4 hỗ trợ. **Dữ liệu:** bản sao v2.1, phiếu số đo A/B và BP-X02.

| Tài khoản | Thao tác | Kỳ vọng |
|---|---|---|
| EngineerA | Thử chọn B khi lập phiếu hoặc mở phiếu của EngineerB. | B nằm ngoài phạm vi được giao, thao tác bị chặn. |
| PMA | Thử mở hoặc xác nhận phiếu số đo của B. | Thao tác bị chặn. |
| Accountant | Đối chiếu một phiếu Confirmed và thử mở US-03 đang Submitted. | Đọc được phiếu Confirmed. Phiếu chưa xác nhận nằm ngoài phạm vi đọc. |
| Director | Thử ghi sổ hóa đơn. | Lệnh bị chặn theo vai trò. |
| PMB và Director | Nếu chưa có BP-X02, PMB tạo và gửi trên bản sao theo file 05. Director trả lại với lý do quy định. | Phiếu Returned. Transitions ghi đúng người thao tác, lần chuyển và lý do. |

**Bằng chứng:** ảnh theo từng phiên đăng nhập và nhật ký BP-X02. Đối chiếu thêm phạm vi A/B của hai báo cáo PM từ TC-05.

## TC-08 — Trùng chứng từ, thiếu hạn mức và hạn mức 0

**Phụ trách:** TV2, TV3 và TV5. **Dữ liệu:** bản sao kiểm thử, dùng giá trị cụ thể ở file 05.

| Tình huống | Thao tác | Kỳ vọng |
|---|---|---|
| Trùng hóa đơn | Accountant thử lưu hóa đơn của V001 với số ` cl-1126 `. | Từ chối vì trùng CL-1126 sau chuẩn hóa. |
| Trùng phiếu tháng | Director thử ghi phiếu ngân sách thứ hai cho 11/2026 khi PB004 đang ghi sổ. | Từ chối vì tháng đã có phiếu ghi sổ. |
| Thiếu hạn mức | Trên bản sao, hủy và ghi lại PB004 chỉ với B–E. Xem báo cáo tháng 11. | A còn chi phí **9.000.000 VND**, báo cáo ghi **Chưa có ngân sách**. |
| Hạn mức bằng 0 | Trên bản sao riêng, duyệt và ghi hạn mức 0 cho A kỳ 03/2027. Thêm hóa đơn Direct **100 VND** theo file 05. | Báo cáo ghi nhận hạn mức **0** và thể hiện **Vượt hạn mức** khi phát sinh chi phí. |

**Bằng chứng:** ảnh thông báo trùng và hai kết quả báo cáo cho hạn mức thiếu hoặc bằng 0.

## TC-09 — Làm tròn, hủy/ghi lại và kiểm phục hồi

**Phụ trách:** TV1, TV2, TV3 và TV5. **Dữ liệu:** bản sao bộ chuẩn cho thao tác ghi sổ, bản phục hồi riêng cho lần nghiệm thu.

1. Tạo hoặc chuẩn bị ba phiếu A/B/C đã Confirmed, cùng kỳ thử 04/2027, cùng mã bảng đo và số đo 1. Accountant tạo hóa đơn ByUsage **100 VND** theo file 05. **Kỳ vọng:** xem trước A/B/C = **34/33/33 VND**.
2. Hủy rồi ghi lại TB004. **Kỳ vọng:** khi hủy, chi phí giảm **10.000.000 VND**. Ghi lại khôi phục đúng 2 phát sinh của TB004.
3. Hủy rồi ghi lại PB004. **Kỳ vọng:** hủy chỉ xóa 5 hạn mức tháng 11, toàn bộ register **25 → 20 → 25** sau ghi lại.
4. TV5 phục hồi chính tệp v2.1 có SHA-256 đã xác nhận vào infobase độc lập. Kiểm số đếm và chạy hai báo cáo theo TC-05 để đối chiếu PDF.

**Bằng chứng:** ảnh làm tròn, số đếm trước/sau hủy hoặc ghi lại, kết quả phục hồi và liên kết tới bảng đối chiếu PDF trong hồ sơ nộp.
