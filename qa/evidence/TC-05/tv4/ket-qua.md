# TC-05 — Báo cáo và đối chiếu bộ chuẩn

| Trường | Thông tin |
|---|---|
| Mã ca | TC-05 |
| Người phụ trách | TV4 (theo phân công TC-05 trong tài liệu 03; cần người dùng xác nhận vai trò nếu khác) |
| Ngày lập phiếu | 14/12/2026 |
| Ngày chạy | Chưa xác minh từ ảnh/log; không suy đoán thời điểm chạy |
| Infobase / `.dt` | Infobase Training đã dùng để nhập bộ chuẩn; tên infobase và bản `.dt` chưa được cung cấp |
| Phiên bản cấu hình | Checkout Git hiện tại `6e09fa1`; chưa xác minh đây là commit đã nạp vào infobase kiểm thử |
| Tiền điều kiện | Bộ chuẩn TC-01–04 đã nhập: 5 hóa đơn, 6 ProjectCosts, 5 ProjectBudgets và 25 ApprovedBudgets; ProjectAssignments PMA→A, PMB→B theo dữ liệu đã bàn giao |
| Issue | Chưa có mã Issue. Mô tả lỗi ở cuối phiếu để tạo Issue sau khi tái hiện với đúng bộ lọc |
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
- **Thực tế quan sát:** ảnh PMA hiện chỉ có cột “Trạng thái”, không có dự án hoặc số tiền để đối chiếu. Ảnh đang đặt khoảng 08–12/2026, không phải bộ lọc chính thức 11/2026; vì vậy chưa xác minh được số liệu tháng 11 và phạm vi dự án.
- **Kết luận:** **Không đạt về hiển thị báo cáo**; phạm vi và số liệu của lượt TC-05 lọc riêng tháng 11 **chưa xác minh**.
- **Bằng chứng:** [Ảnh PMA chỉ hiện Trạng thái](pma-report-status-only.png).

### TC-05.4 — ProjectBudgetComparisons / PMB

- **Kỳ vọng:** lọc riêng 11/2026; PMB chỉ thấy B: thực tế 3.000.000 VND, hạn mức 4.000.000 VND, còn 1.000.000 VND; A nằm ngoài phạm vi.
- **Thực tế quan sát:** người kiểm thử xác nhận PMB gặp cùng hiện tượng chỉ hiện “Trạng thái”; chưa có ảnh/log PMB được lưu cùng hồ sơ. Bộ lọc riêng 11/2026 cũng chưa được chứng minh.
- **Kết luận:** **Không đạt tạm ghi theo xác nhận người kiểm thử**; cần ảnh PMB với bộ lọc 11/2026 để hoàn tất bằng chứng và xác minh phạm vi.
- **Bằng chứng:** chưa có tệp đính kèm trong thư mục này.

## Kết luận TC-05

**Không đạt (tạm thời).** Hai lượt PMA/PMB chưa thể đối chiếu đủ các trường dự án, hạn mức, thực tế và còn lại. Lượt PMA có ảnh; lượt PMB hiện mới dựa trên xác nhận bằng lời. TC-05 cần được chạy lại cho PMA và PMB với Start month = End month = 01/11/2026, sau đó lưu ảnh màn hình thể hiện tài khoản, kỳ báo cáo và kết quả.

## Issue đề xuất

- **Tiêu đề:** `TC-05: ProjectBudgetComparisons không hiển thị dữ liệu chi tiết cho PMA/PMB`
- **Trạng thái:** Chưa tạo Issue; chưa có mã.
- **Tái hiện cần thực hiện:** đăng nhập PMA, mở ProjectBudgetComparisons, đặt cả hai tham số kỳ về 01/11/2026 và lập báo cáo; lặp lại bằng PMB.
- **Kỳ vọng:** PMA chỉ thấy A (9.000.000 thực tế / 8.500.000 hạn mức / vượt 500.000); PMB chỉ thấy B (3.000.000 thực tế / 4.000.000 hạn mức / còn 1.000.000). Dự án ngoài phân công không xuất hiện.
- **Thực tế hiện có:** ảnh PMA ở kỳ 08–12/2026 chỉ hiển thị cột Trạng thái; theo xác nhận của người kiểm thử, PMB cũng bị tương tự. Chưa có bằng chứng chạy lại với kỳ 11/2026.
- **Chứng từ liên quan:** PB004 (tháng 11/2026), TB004 (CL-1126), TB005 (IDE-1126), ProjectAssignments PMA→A và PMB→B.

## Việc còn mở trước khi chốt bàn giao

1. Chạy lại PMA và PMB với kỳ riêng 11/2026; lưu mỗi ảnh vào cùng thư mục này.
2. Xác nhận tên infobase, bản `.dt`/phiên bản cấu hình đã nạp và người kiểm.
3. Tạo Issue cho lỗi hiển thị và điền mã Issue vào phiếu.
4. TV5 đối chiếu phiếu cùng bằng chứng và cập nhật `qa/test-results.md` sau khi PR được xác nhận.
