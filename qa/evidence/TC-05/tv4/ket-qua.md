# TC-05 — Báo cáo và đối chiếu bộ chuẩn

| Trường | Thông tin |
|---|---|
| Mã ca | TC-05 |
| Người phụ trách | TV4 (theo phân công TC-05 trong tài liệu 03; cần người dùng xác nhận vai trò nếu khác) |
| Ngày lập/cập nhật phiếu | 14/12/2026 |
| Ngày chạy | Ảnh PMA/PMB mang ngày 14/12/2026; thời điểm chạy chính xác chưa xác minh |
| Infobase / `.dt` | Infobase Training đã dùng để nhập bộ chuẩn; tên infobase và bản `.dt` chưa được cung cấp |
| Phiên bản cấu hình | Checkout Git hiện tại `6e09fa1`; chưa xác minh đây là commit đã nạp vào infobase kiểm thử |
| Tiền điều kiện | Bộ chuẩn TC-01–04 đã nhập: 5 hóa đơn, 6 ProjectCosts, 5 ProjectBudgets và 25 ApprovedBudgets; ProjectAssignments PMA→A, PMB→B theo dữ liệu đã bàn giao |
| Issue | Chưa có mã Issue; thông tin tái hiện ghi ở cuối phiếu |
| Người kiểm | Chưa cung cấp |

## Kết quả theo từng lượt

### TC-05.1 — BillReconciliations / Accountant

- **Kỳ vọng:** lọc 10–11/2026; 5 hóa đơn; tổng nguồn và phân bổ đều 14.400.000 VND; chênh lệch 0.
- **Thực tế quan sát:** báo cáo hiển thị các hóa đơn API-1026, LT-1026, GS-1026, CL-1126, IDE-1126. Tổng nguồn = 14.400.000 VND; đã phân bổ = 14.400.000 VND; chênh lệch = 0.
- **Kết luận:** **Đạt**.
- **Bằng chứng:** [Ảnh BillReconciliations](bill-reconciliations.png).

### TC-05.2 — ProjectBudgetComparisons / Director

- **Kỳ vọng:** lọc 08–12/2026; 25 dòng tháng–dự án; hạn mức 72.500.000 VND; thực tế 14.400.000 VND; còn lại 58.100.000 VND.
- **Thực tế quan sát:** báo cáo hiển thị dữ liệu các tháng 08–12/2026; tổng hạn mức 72.500.000 VND, thực tế 14.400.000 VND, còn lại 58.100.000 VND. Tháng 11 cho thấy A vượt 500.000 VND và B còn 1.000.000 VND.
- **Kết luận:** **Đạt**.
- **Bằng chứng:** [Ảnh chi tiết báo cáo Director](director-report-detail.png) · [Ảnh tổng báo cáo Director](director-report-total.png).

### TC-05.3 — ProjectBudgetComparisons / PMA

- **Kỳ vọng:** lọc riêng 11/2026; PMA chỉ thấy A: thực tế 9.000.000 VND, hạn mức 8.500.000 VND, vượt 500.000 VND; B nằm ngoài phạm vi.
- **Thực tế quan sát:** ảnh ngày 14/12 cho thấy Start month = 08/01/2026 và End month = 12/01/2026. Báo cáo có 5 dòng chỉ với cột “Trạng thái” (4 “Còn hạn mức”, 1 “Vượt hạn mức”); không có dự án hoặc số tiền để đối chiếu. Do kỳ đang lọc rộng hơn TC-05, phạm vi dự án và số liệu riêng tháng 11 chưa được xác minh.
- **Kết luận:** **Không đạt về hiển thị báo cáo**; phần phạm vi/số liệu với bộ lọc riêng 11/2026 **chưa chạy/chưa xác minh**.
- **Bằng chứng:** [Ảnh PMA](pma-report-status-only.png).

### TC-05.4 — ProjectBudgetComparisons / PMB

- **Kỳ vọng:** lọc riêng 11/2026; PMB chỉ thấy B: thực tế 3.000.000 VND, hạn mức 4.000.000 VND, còn 1.000.000 VND; A nằm ngoài phạm vi.
- **Thực tế quan sát:** ảnh ngày 14/12 cũng lọc 08/01/2026–12/01/2026. Báo cáo có 5 dòng chỉ với cột “Trạng thái”; cả 5 dòng đều là “Còn hạn mức”. Dự án và số tiền không hiển thị, nên chưa xác minh được phạm vi/số liệu riêng tháng 11.
- **Kết luận:** **Không đạt về hiển thị báo cáo**; phần phạm vi/số liệu với bộ lọc riêng 11/2026 **chưa chạy/chưa xác minh**.
- **Bằng chứng:** [Ảnh PMB](pmb-report-status-only.png).

## Kết luận TC-05

**Không đạt (về hiển thị báo cáo PMA/PMB).** Cả hai ảnh PM đều cho thấy báo cáo chỉ hiện trạng thái, không hiện dự án và các số tiền cần đối chiếu. Hai ảnh dùng bộ lọc 08–12/2026, trong khi TC-05 yêu cầu PMA và PMB chạy riêng 11/2026. Vì vậy, kết luận lỗi hiển thị có bằng chứng ở cả hai vai trò; còn việc xác nhận phạm vi A/B và số tiền chính xác trong tháng 11 vẫn cần chạy lại đúng kỳ.

## Issue đề xuất

- **Tiêu đề:** `TC-05: ProjectBudgetComparisons chỉ hiện Trạng thái cho PMA/PMB`
- **Trạng thái:** Chưa tạo Issue; chưa có mã.
- **Tái hiện đã quan sát:** đăng nhập PMA hoặc PMB, mở ProjectBudgetComparisons, lập báo cáo với Start month = 08/01/2026 và End month = 12/01/2026.
- **Kỳ vọng:** báo cáo có các cột dự án, hạn mức, thực tế, còn lại và trạng thái; dữ liệu được giới hạn theo phân công dự án.
- **Thực tế:** ở cả PMA và PMB, báo cáo chỉ có cột Trạng thái, mỗi ảnh có 5 dòng; không thấy dự án hay số tiền.
- **Tái hiện bổ sung cần làm theo TC-05:** lặp lại với Start month = End month = 11/01/2026 để xác minh chính xác scope và các số liệu tháng 11.
- **Số liệu chuẩn cần đối chiếu:** PMA/A = 9.000.000 thực tế, 8.500.000 hạn mức, vượt 500.000; PMB/B = 3.000.000 thực tế, 4.000.000 hạn mức, còn 1.000.000. Dự án ngoài phân công không được hiển thị.
- **Chứng từ liên quan:** PB004 (tháng 11/2026), TB004 (CL-1126), TB005 (IDE-1126), ProjectAssignments PMA→A và PMB→B.

## Việc còn mở trước khi chốt bàn giao

1. Chạy lại PMA và PMB với Start month = End month = 01/11/2026; lưu ảnh mỗi vai trò vào thư mục này.
2. Xác nhận tên infobase, bản `.dt`/commit đã nạp vào infobase và người kiểm.
3. Tạo Issue cho lỗi hiển thị, rồi điền mã Issue vào phiếu.
4. TV5 đối chiếu phiếu cùng bằng chứng và cập nhật `qa/test-results.md` sau khi PR được xác nhận.
