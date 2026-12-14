# TC-09 · TV3 · Hủy và ghi lại PB004

## v2.1 có ba icon · 14/12/2026

TV3 kiểm trên **Training 8.3.25.1445**, tệp `HelloWorld_v2.1.dt` khớp [SHA-256](../../TC-04/tv3/sha256-v2.1.txt) của [hồ sơ nhóm](../../../../docs/submission/index.md). Base phục hồi thành công, CheckConfig không báo lỗi. Cấu hình xuất ra khớp `7d48756` khi bỏ qua xuống dòng, .gitkeep và ConfigDumpInfo.xml.

**Đạt trên 1445. Chưa chạy trên 1560** do máy chưa có bản này. Chờ TV5 xác nhận độc lập. Mỗi bản sao được phục hồi riêng từ cùng tệp. Mã BSL tạm trên các bản sao gọi xử lý chứng từ và báo cáo DCS, nới cột để đọc số, không đổi quy tắc ghi sổ. Admin đọc dữ liệu đối chiếu. Ảnh Director chụp trong Enterprise. Base và tệp gốc được giữ nguyên.

### TC-09 · Flow · Director · PB004 số 000000004, tháng 11/2026

| Bước | Kỳ vọng toàn kỳ 08–12/2026 | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|
| Trước hủy | 25 dòng | 25 dòng, 72.500.000 đ | Đạt | [Ban đầu](../../TC-04/tv3/v21-nguon.txt) |
| Hủy ghi | Chỉ bỏ 5 dòng tháng 11 | 20 dòng, 57.400.000 đ. Từng dòng tháng 8, 9, 10, 12 giữ nguyên. | Đạt | [Sau hủy](../../TC-04/tv3/v21-undo.png) |
| Ghi lại | Khôi phục đủ 25 dòng | 25 dòng, 72.500.000 đ. Khớp từng nguồn, dự án, kỳ và số tiền ban đầu. | Đạt | [Sau ghi lại](../../TC-04/tv3/v21-redo.png) |

[Đối chiếu từng dòng](v21-bien-dong.txt). initial, undo, redo là ba mốc chính. final là lần đọc lại sau khi tái hiện ca để chụp ảnh và thử trùng tháng. Không còn sai lệch.

<details>
<summary>Lịch sử từ V0 cá nhân, không dùng làm bằng chứng v2.1</summary>

## Lần chạy cũ ngày 13/12/2026

TV3 kiểm trên bộ cá nhân từ V0, cấu hình `a51cea4`, Training 8.3.25.1445. Tệp chuẩn cá nhân `TV3_HelloWorld.dt` có SHA-256 `D3E57CA6FC24BEDEA54B5E25F09D0F8656615819D9FF3333A7A70BB84905D529`. Các ảnh và bảng bên dưới chỉ dùng đối chiếu lịch sử. Chưa có xác nhận độc lập của TV5 cho phiếu này.

Bản sao Negative, Director thao tác với phiếu 000000004 tháng 11/2026. Admin đọc dữ liệu toàn kỳ 08–12/2026. Ảnh chụp lại trên Verify cùng bộ cá nhân.

| Bước | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|
| Trước hủy | 25 hạn mức | 25 dòng, 72.500.000 đ | Đạt trên bản cũ | [Nguồn ban đầu](../../TC-04/tv3/doi-chieu-cu.txt) |
| Hủy ghi | Chỉ bỏ 5 dòng tháng 11 | 20 dòng, 57.400.000 đ. Kỳ 08, 09, 10 và 12 không đổi. | Đạt trên bản cũ | [Ảnh](../../TC-04/tv3/cu-pb004-huy.png) |
| Ghi lại | Khôi phục toàn bộ nguồn | 25 dòng, 72.500.000 đ. Tháng 11 có 5 dòng, 15.100.000 đ. | Đạt trên bản cũ | [Ảnh](../../TC-04/tv3/cu-pb004-ghi-lai.png) |

[Trích từng dòng theo bước](bien-dong-cu.txt) · [Nhóm kiểm trên v2](../../kiem-ky-thuat-v2-v2.1.md#tc-08-09)

</details>
