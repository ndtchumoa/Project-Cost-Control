# TC-06 (PB-01) — Bỏ nguồn B và ghi lại TB004

| Mục | Thông tin |
|---|---|
| Ngày kiểm | 14/12/2026 |
| Thực hiện / nhận bàn giao | TV1 / TV5 |
| Phiên bản nền | 1C:Enterprise Training `8.3.25.1560`, bản v1 có SHA-256 `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A` |
| Infobase | `Hackathon2026_round2_test_v1` được cập nhật quyền. Ca kỹ thuật chạy trên bản chẩn đoán tách từ chính infobase này với cùng thay đổi quyền. |
| Tài khoản, chứng từ | `Accountant`, TB004 số `000000004`, InvoiceNumber `CL-1126`, kỳ `01/11/2026`, Cloud `CLOUD-2026-11`, tiền nguồn **10.000.000 VND**. |
| Thay đổi kiểm thử | Bật `InteractiveChangeOfPosted` cho `Accountant` trên `Document.TechnologyBills`. Kiểm quyền lúc chạy trả **Yes**. |
| Kết luận | **Đạt kiểm kỹ thuật trên bản sao đã sửa quyền**. TV1 đã chạy lại trên giao diện và bổ sung bằng chứng. TV5 kiểm độc lập trước khi chốt hồ sơ. |

## Quan sát trên v1 phát hành

TB004 đã ghi sổ và báo cáo cho thấy đã phân bổ **10.000.000 VND**. Lệnh **Cancel posting** bị mờ với `Accountant` và dùng được với `Admin`. Cấu hình v1 có quyền hủy ghi sổ nhưng thiếu quyền chỉnh sửa chứng từ đã ghi sổ trên loại hóa đơn này.

## Kết quả chạy lại

| Bước | Kỳ vọng | Thực tế |
|---|---|---|
| Kiểm nền và hủy ghi sổ | A 70 giờ, B 30 giờ, cả hai nguồn Confirmed. Hủy chỉ xóa phát sinh TB004. | TB004 từ 2 xuống 0 dòng, toàn sổ từ 6 xuống 4 dòng. |
| Bỏ dòng B rồi ghi sổ trực tiếp | Giữ phiếu nguồn B Confirmed. Ghi sổ bị chặn trước khi xem trước. | Báo thiếu dự án B trong `CLOUD-2026-11`. TB004 chưa ghi sổ, vẫn 0 dòng. |
| Xem trước khi thiếu B | Báo thiếu B, bảng xem trước trống. | Đúng lỗi thiếu B, 0 dòng xem trước. |
| Chọn lại B, xem trước | A 7.000.000, B 3.000.000, chênh 0. | A **7.000.000**, B **3.000.000 VND**, tổng **10.000.000**, chênh **0**. |
| Ghi sổ và ghi sổ lại | Mỗi lần đều 2 dòng TB004, 6 dòng toàn sổ và TB005 giữ 2 triệu cho A. | Khớp cả hai lần ghi. TB005 giữ **2.000.000 VND** cho A. |
| Đổi mã bảng đo khi xem trước | Từ chối `CLOUD-INVALID`, 0 dòng xem trước. | Báo không có phiếu đã xác nhận cho mã này. Mã thử không được lưu. |

**Phương pháp:** 1C:Enterprise chạy phiên `Accountant` trên bản chẩn đoán. Bộ kiểm gọi API ghi/hủy ghi sổ và handler **Xem trước phân bổ** của form, sau đó đối chiếu các dòng `ProjectCosts`. Đây là bằng chứng log của lần chạy kỹ thuật. TV5 dùng bản `_test_v1` đã cập nhật để kiểm lại thao tác trên menu, lưu ảnh với tài khoản và số chứng từ hiển thị rõ.

**Bằng chứng:** [Trích log quyền và kết quả TC-06](trich-log-tc-06.txt).

## Kiểm trên giao diện bằng Accountant

Phiên kiểm dùng TB004 số `000000004`, hóa đơn `CL-1126`, trên bản sao đã sửa quyền. Giữ kết quả kiểm kỹ thuật ở bảng trên và đối chiếu riêng các thao tác thực hiện trên giao diện dưới đây.

| Bước | Kết quả quan sát | Minh chứng |
|---|---|---|
| Hủy ghi sổ | Dòng TB004 mất dấu tích xanh trong khi các hóa đơn khác vẫn đã ghi sổ. | [Danh sách sau khi hủy ghi sổ](01-tb004-huy-ghi-so.png) |
| Bỏ nguồn B | Bảng số đo của TB004 chỉ còn A, 70 giờ. Dòng Cloud 10.000.000 VND vẫn dùng mã `CLOUD-2026-11`. | [TB004 sau khi bỏ dòng B](02-tb004-chi-con-nguon-a.png) |
| Thử Post trực tiếp | 1C báo “Dòng 1: thiếu dự án B trong bảng đo CLOUD-2026-11.” | [Thông báo chặn ghi sổ](03-tb004-thieu-b-bi-chan-post.png) |
| Chọn lại B, xem trước | Nguồn B số `000000004`, 30 giờ. Bảng xem trước chia A **7.000.000**, B **3.000.000 VND**, chênh lệch **0**. | [Xem trước phân bổ đủ A/B](04-tb004-xem-truoc-du-ab.png) |
| Ghi sổ sau khi khôi phục | TB004 có lại dấu tích xanh trong danh sách. | [Danh sách sau khi ghi sổ](05-tb004-ghi-so-thanh-cong.png) |
| Post lại và kiểm `ProjectCosts` | Theo xác nhận của TV1, lọc theo TB004 sau lần Post lại vẫn có đúng **2 dòng**, A **7.000.000** và B **3.000.000 VND**. Kết quả khớp trích log kiểm kỹ thuật. | [Trích log ghi sổ lại](trich-log-tc-06.txt). Chưa có ảnh register sau lần Post lại. |

**Bàn giao TV5:** dùng các ảnh trên để kiểm lại đường thao tác của `Accountant`. Khi kiểm độc lập, chụp `ProjectCosts` với bộ lọc `Recorder = TB004 (000000004)` sau lần Post lại để bổ sung bằng chứng đếm dòng trên giao diện.
