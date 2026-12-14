# TC-08 · TV3 · Kiểm tra ngoại lệ ngân sách

## Nghiệm thu v2.1 có ba icon · Bị chặn

Ngày 14/12/2026, TV3 chưa có tệp riêng `HelloWorld_v2.1.dt` và chưa tìm thấy Training 8.3.25.1560 trên máy. Chưa phục hồi hoặc chạy ca trên bản này. [Hồ sơ chuẩn](../../../../docs/submission/index.md) quy định commit `7d48756` và SHA-256 `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`. Đây là giá trị tham chiếu, chưa phải kết quả băm tệp của TV3.

| Tài khoản dự kiến | Kỳ | Chứng từ | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|---|---|
| Director, PMA, Accountant | 11/2026 và 03/2027 | PB004 và TC08-ZERO-0327 | Chặn trùng, A thiếu hạn mức vẫn chi 9 triệu, hạn mức 0 và chi phí 100 đ phải vượt 100 đ | Chưa có kết quả cá nhân trên bản có icon | Bị chặn | Chưa có ảnh hoặc trích xuất v2.1 của TV3 |

## Lần chạy cũ ngày 13/12/2026

TV3 kiểm trên bộ cá nhân từ V0, cấu hình `a51cea4`, Training 8.3.25.1445. Tệp chuẩn cá nhân `TV3_HelloWorld.dt` có SHA-256 `D3E57CA6FC24BEDEA54B5E25F09D0F8656615819D9FF3333A7A70BB84905D529`. Các ảnh và bảng bên dưới chỉ dùng đối chiếu lịch sử. Chưa có xác nhận độc lập của TV5 cho phiếu này.

| Bản sao / tài khoản | Kỳ và chứng từ | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|---|
| Negative, tái hiện trên Verify · Director | 11/2026 · PB004 số 000000004 và phiếu thứ hai | Chặn ghi trùng tháng | Thông báo tháng đã có chứng từ ngân sách ghi sổ. Vẫn 5 phiếu, 25 hạn mức. | Đạt trên bản cũ | [Thông báo](cu-trung-thang.png) |
| Negative · Director | 11/2026 · PB004 ghi lại chỉ với B–E | A còn 9 triệu chi phí, chưa có ngân sách | A hiện Chưa có ngân sách, chi phí 9.000.000 đ. Còn 24 hạn mức toàn kỳ. | Đạt trên bản cũ | [Báo cáo](cu-thieu-a.png) |
| Zero · PMA, Director | 03/2027 · BP 000000026, phiếu 000000006 | Ghi được dòng hạn mức 0 của A | Có dòng 0, chi phí 0, trạng thái Hết hạn mức | Đạt bước ghi 0 trên bản cũ | [Báo cáo](cu-han-muc-0.png) · [Trích số liệu](trich-cu.txt) |
| Zero · Accountant, Director | 03/2027 · TC08-ZERO-0327 | Thêm 100 đ chi phí Direct, A vượt 100 đ | Chưa thêm hóa đơn trong lần chạy cá nhân | Chưa chạy | Chưa có ảnh cá nhân |

[Nhóm đã kiểm trên bản sao v2](../../kiem-ky-thuat-v2-v2.1.md#tc-08-09) và ghi nhận còn −100 đ, trạng thái Vượt hạn mức. Không dùng kết quả này thay lần chạy v2.1.
