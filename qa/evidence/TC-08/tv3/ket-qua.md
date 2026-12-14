# TC-08 · TV3 · Kiểm tra ngoại lệ ngân sách

## v2.1 có ba icon · 14/12/2026

TV3 kiểm trên **Training 8.3.25.1445**, tệp `HelloWorld_v2.1.dt` khớp [SHA-256](../../TC-04/tv3/sha256-v2.1.txt) của [hồ sơ nhóm](../../../../docs/submission/index.md). Base phục hồi thành công, CheckConfig không báo lỗi. Cấu hình xuất ra khớp `7d48756` khi bỏ qua xuống dòng, .gitkeep và ConfigDumpInfo.xml.

**Đạt trên 1445. Chưa chạy trên 1560** do máy chưa có bản này. Chờ TV5 xác nhận độc lập. Mỗi bản sao được phục hồi riêng từ cùng tệp. Mã BSL tạm trên các bản sao gọi xử lý chứng từ và báo cáo DCS, nới cột để đọc số, không đổi quy tắc ghi sổ. Admin đọc dữ liệu đối chiếu. Ảnh Director chụp trong Enterprise. Base và tệp gốc được giữ nguyên.

### TC-08 · Ngoại lệ ngân sách

| Bản sao, tài khoản | Kỳ, chứng từ | Kỳ vọng | Thực tế | Kết luận | Ảnh |
|---|---|---|---|---|---|
| Flow, Director | 11/2026, tạo phiếu thứ hai khi PB004 số 000000004 đã ghi | Từ chối trùng tháng | 1C báo tháng đã có chứng từ ngân sách khác ghi sổ. Vẫn 5 phiếu và 25 hạn mức. | Đạt | [Thông báo](v21-dup.png) |
| Missing, Director | 11/2026, hủy và ghi PB004 chỉ với B–E | A chưa có ngân sách, chi phí 9 triệu | A hiện Chưa có ngân sách, chi phí 9.000.000 đ. Còn 24 hạn mức toàn kỳ. | Đạt | [Thiếu A](v21-omit.png) |
| Zero, PMA và Director | 03/2027, đề xuất 000000026 và phiếu 000000006 | Ghi được 0 đ cho A | Có dòng hạn mức 0, chi phí 0, Hết hạn mức | Đạt | [Dòng zero](v21-ngoai-le.txt) |
| Zero, Accountant ghi, Director xem | 03/2027, Direct TC08-ZERO-0327 số 000000006, V002/S002, ngày 05/03 | Chi 100 đ thì vượt 100 đ | Hạn mức 0, chi phí 100, còn −100 đ, Vượt hạn mức | Đạt | [Sau hóa đơn](v21-pay.png) |

[Trích số liệu từng bước](v21-ngoai-le.txt). Ảnh trùng tháng tái hiện trên Flow sau khi ghi lại. Ảnh báo cáo có thể để trống giá trị 0. Dòng PB trong trích xuất xác nhận giá trị 0.

<details>
<summary>Lịch sử từ V0 cá nhân, không dùng làm bằng chứng v2.1</summary>

## Lần chạy cũ ngày 13/12/2026

TV3 kiểm trên bộ cá nhân từ V0, cấu hình `a51cea4`, Training 8.3.25.1445. Tệp chuẩn cá nhân `TV3_HelloWorld.dt` có SHA-256 `D3E57CA6FC24BEDEA54B5E25F09D0F8656615819D9FF3333A7A70BB84905D529`. Các ảnh và bảng bên dưới chỉ dùng đối chiếu lịch sử. Chưa có xác nhận độc lập của TV5 cho phiếu này.

| Bản sao / tài khoản | Kỳ và chứng từ | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|---|
| Negative, tái hiện trên Verify · Director | 11/2026 · PB004 số 000000004 và phiếu thứ hai | Chặn ghi trùng tháng | Thông báo tháng đã có chứng từ ngân sách ghi sổ. Vẫn 5 phiếu, 25 hạn mức. | Đạt trên bản cũ | [Thông báo](cu-trung-thang.png) |
| Negative · Director | 11/2026 · PB004 ghi lại chỉ với B–E | A còn 9 triệu chi phí, chưa có ngân sách | A hiện Chưa có ngân sách, chi phí 9.000.000 đ. Còn 24 hạn mức toàn kỳ. | Đạt trên bản cũ | [Báo cáo](cu-thieu-a.png) |
| Zero · PMA, Director | 03/2027 · BP 000000026, phiếu 000000006 | Ghi được dòng hạn mức 0 của A | Có dòng 0, chi phí 0, trạng thái Hết hạn mức | Đạt bước ghi 0 trên bản cũ | [Báo cáo](cu-han-muc-0.png) · [Trích số liệu](trich-cu.txt) |
| Zero · Accountant, Director | 03/2027 · TC08-ZERO-0327 | Thêm 100 đ chi phí Direct, A vượt 100 đ | Chưa thêm hóa đơn trong lần chạy cá nhân | Chưa chạy | Chưa có ảnh cá nhân |

[Nhóm đã kiểm trên bản sao v2](../../kiem-ky-thuat-v2-v2.1.md#tc-08-09) và ghi nhận còn −100 đ, trạng thái Vượt hạn mức. Không dùng kết quả này thay lần chạy v2.1.

</details>
