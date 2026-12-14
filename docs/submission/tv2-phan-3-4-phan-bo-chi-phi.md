# Phần đóng góp của TV2 cho báo cáo PDF

## 3. Quy trình nghiệp vụ và luồng dữ liệu — Phân bổ chi phí

Nhân viên kỹ thuật lập phiếu số đo (`UsageSubmissions`) theo dự án, dịch vụ và tháng, rồi gửi cho PM phụ trách xác nhận. Với Cloud tháng 11/2026, EngineerA gửi 70 giờ máy cho dự án A và EngineerB gửi 30 giờ máy cho dự án B. PMA và PMB xác nhận hai phiếu tương ứng. Hai phiếu dùng chung mã bảng đo `CLOUD-2026-11`.

Accountant ghi nhận hóa đơn `CL-1126` của Hạ tầng Sao Bắc, tiền nguồn 10.000.000 VND. Trên dòng Cloud của `TechnologyBills`, Accountant chọn `ByUsage` và mã `CLOUD-2026-11`. Trong `UsageLines`, `SourceUsage` dẫn đến phiếu số đo đã xác nhận, còn `LineKey` nối mỗi số đo với dòng tiền Cloud. Với phương pháp `Direct`, toàn bộ số tiền của dòng được ghi cho dự án được chọn, như hóa đơn IDE `IDE-1126` phân bổ 2.000.000 VND cho A.

Khi xem trước hoặc ghi sổ, hệ thống đối chiếu các dự án và số giờ đã chọn với các phiếu `Confirmed` cùng mã bảng đo, dịch vụ và tháng. Nếu bỏ dòng B trên hóa đơn trong khi phiếu B vẫn `Confirmed`, cả hai thao tác đều báo thiếu B. Sau khi hủy ghi sổ và thử ghi khi thiếu B, TB004 có 0 phát sinh.

Khi đủ nguồn, số tiền mỗi dự án bằng tiền dòng hóa đơn nhân tỷ trọng số giờ của dự án trên tổng số giờ. Số tiền được tính đến VND nguyên đồng. Nếu còn dư do làm tròn, hệ thống phân từng đồng theo thứ tự phần lẻ giảm dần và dùng mã dự án để phân thứ tự khi phần lẻ bằng nhau. Với TB004, 100 giờ máy chia theo 70/30 cho kết quả A 7.000.000 và B 3.000.000 VND. Tổng phân bổ bằng tiền nguồn, chênh lệch 0 VND.

Ghi sổ lưu các dòng theo dự án vào `ProjectCosts`, với `Recorder` là hóa đơn, `LineKey` là khóa dòng Cloud và kỳ phát sinh là tháng dịch vụ. Hủy ghi sổ xóa các phát sinh của hóa đơn đó. Ghi lại thay bộ phát sinh của cùng `Recorder`, vì vậy TB004 giữ đúng hai dòng. `Bill Reconciliations` đối chiếu tiền nguồn với tiền đã phân bổ theo hóa đơn, còn `Project Budget Comparisons` dùng `ProjectCosts` để đối chiếu chi phí thực tế với hạn mức theo dự án và tháng.

### Bảng truy vết từ phiếu số đo đến phát sinh TB004

| Phiếu số đo `Confirmed` | Dự án và số đo | Hóa đơn và dòng tiền | Phát sinh `ProjectCosts` tháng 11/2026 |
| --- | --- | --- | --- |
| US-01, số `000000001`, EngineerA lập, PMA xác nhận | A — Cổng bảo hành, 70 giờ máy (70%) | TB004 `000000004` / `CL-1126`, dòng 1, Cloud, `ByUsage`, `CLOUD-2026-11` | `Recorder = TB004`, `LineKey = 1`, Cloud, A, **7.000.000 VND** |
| US-02, số `000000004`, EngineerB lập, PMB xác nhận | B — Điều phối giao hàng, 30 giờ máy (30%) | TB004 `000000004` / `CL-1126`, cùng dòng Cloud | `Recorder = TB004`, `LineKey = 1`, Cloud, B, **3.000.000 VND** |
| **Tổng** | **100 giờ máy** | **Một dòng tiền nguồn 10.000.000 VND** | **2 phát sinh, 10.000.000 VND, chênh lệch 0 VND** |

US-01 và US-02 là nhãn trong kịch bản. TV2 đã đối chiếu số phiếu trên bản sao TV2_TC06. [Bộ dữ liệu mẫu](../05-du-lieu-mau-va-ban-giao.md#tc-02--phiếu-số-đo-usagesubmissions) · [Nguồn trên hóa đơn](../../qa/evidence/TC-06/tv2/05-restored.png) · [Kết quả hồi quy TC-06](../../qa/test-results.md).

## 4. Tính năng theo người dùng — Phân bổ chi phí

| Vai trò | Phân hệ | Thao tác và kết quả |
| --- | --- | --- |
| Nhân viên kỹ thuật | Usage Tracking | Lập và gửi phiếu số đo cho dự án được giao. Theo dõi trạng thái hoặc lý do trả lại. |
| PM | Usage Tracking | Xác nhận hoặc trả lại phiếu của dự án phụ trách. Phiếu đã xác nhận trở thành căn cứ để Accountant chọn làm nguồn. |
| Accountant | Billing and Allocation | Nhập hóa đơn, chọn phương pháp và nguồn số đo, xem trước phân bổ, ghi sổ hoặc hủy ghi sổ. Dùng Bill Reconciliations để đối chiếu tiền nguồn, tiền phân bổ và chênh lệch. |
| CFO (Director) | Billing and Allocation, Project Budgeting | Xem kết quả đối chiếu hóa đơn và chi phí thực tế theo dự án, tháng để so với hạn mức. |

**Minh chứng đề xuất cho PDF.** Dùng ảnh xem trước đủ A/B để minh họa cách truy từ `SourceUsage` đến số tiền phân bổ. Ghép ảnh thông báo thiếu B với ảnh `ProjectCosts` 0 dòng, rồi ghép ảnh đủ A/B với ảnh đúng 2 dòng sau lần Post lại. [Phiếu kiểm giao diện TV2](../../qa/evidence/TC-06/tv2/ket-qua.md) · [Luồng nghiệp vụ và vai trò trong hồ sơ nhóm](../01-bai-toan-va-quy-trinh-nghiep-vu.md#3-quy-trình-nghiệp-vụ-và-luồng-dữ-liệu).
