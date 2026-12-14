# TC-06 · TV2 · Phân bổ Cloud tháng 11/2026

**Đạt luồng thiếu B, phục hồi và ghi lại trên giao diện ngày 14/12/2026.** Phiên Accountant trên bản sao TV2_TC06 dùng 1C Training 8.3.25.1445. Hồ sơ v2.1 của nhóm dùng 8.3.25.1560.

| Bước | Quan sát thực tế | Bằng chứng |
| --- | --- | --- |
| Chọn hóa đơn | Billing and Allocation → Technology Bills. CL-1126 là TB004 số 000000004, ngày 28/11/2026, đã ghi sổ. | [Ban đầu](00-baseline.png) |
| Cancel posting | Lệnh dùng được. TB004 mất dấu tích ghi sổ. Bốn hóa đơn khác giữ dấu tích. | [Sau khi hủy](01-unpost.png) |
| Bỏ nguồn B | Xóa dòng B trong UsageLines, giữ A 70 giờ và dòng Cloud ByUsage 10.000.000 VND, mã CLOUD-2026-11. | [Hai nguồn](01-sources.png) · [Còn A](02-only-a.png) |
| Xem trước | Bảng trống. Hệ thống báo “Dòng 1: thiếu dự án B trong bảng đo CLOUD-2026-11.” | [Thông báo xem trước](03-preview.png) |
| Post khi thiếu B | Hệ thống chặn ghi sổ với cùng thông báo. ProjectCosts còn 4 dòng của TB001, TB002, TB003 và TB005. TB004 có 0 dòng. | [Lỗi Post](04-post.png) · [Toàn sổ](04-register.png) |
| Thêm B và xem trước | Chọn Cloud, thêm phiếu 000000004 vào SourceUsage. A 70 giờ và B 30 giờ cho 7.000.000 và 3.000.000 VND. Tổng 10.000.000 VND, lệch 0. | [Nguồn](05-restored.png) · [Xem trước](05-preview.png) |
| Post | TB004 có 2 dòng Cloud, A 7.000.000 và B 3.000.000 VND. Toàn sổ 6 dòng. | [Lần đầu](06-post.png) |
| Post lại | TB004 vẫn có đúng 2 dòng với cùng số tiền. Toàn sổ 6 dòng. TB005 vẫn ghi 2.000.000 VND cho A. | [Ghi lại](07-repost.png) |

Đối chiếu trực tiếp cột Recorder trên toàn bộ danh sách ProjectCosts qua Go to link với `e1cib/list/AccumulationRegister.ProjectCosts`. Đếm các dòng của chứng từ 000000004 sau lần Post bị chặn và sau mỗi lần Post thành công. Lần kiểm này chưa thử mã CLOUD-INVALID.
