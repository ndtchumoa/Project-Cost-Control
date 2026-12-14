# TC-04 · TV3 · Đề xuất và hạn mức

## Nghiệm thu v2.1 có ba icon · Bị chặn

Ngày 14/12/2026, TV3 chưa có tệp riêng `HelloWorld_v2.1.dt` và chưa tìm thấy Training 8.3.25.1560 trên máy. Chưa phục hồi hoặc chạy ca trên bản này. [Hồ sơ chuẩn](../../../../docs/submission/index.md) quy định commit `7d48756` và SHA-256 `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`. Đây là giá trị tham chiếu, chưa phải kết quả băm tệp của TV3.

| Tài khoản dự kiến | Kỳ | Chứng từ | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|---|---|
| PMA, PMB, PMC, Director | 08–12/2026 | PB001–005 | 25 Approved, 5 phiếu đã ghi, 25 hạn mức khớp nguồn, tổng 72.500.000 đ. PB004 có A 8.500.000 và B 4.000.000 đ | Chưa có kết quả cá nhân trên bản có icon | Bị chặn | Chưa có ảnh hoặc trích xuất v2.1 của TV3 |

## Lần chạy cũ ngày 13/12/2026

TV3 kiểm trên bộ cá nhân từ V0, cấu hình `a51cea4`, Training 8.3.25.1445. Tệp chuẩn cá nhân `TV3_HelloWorld.dt` có SHA-256 `D3E57CA6FC24BEDEA54B5E25F09D0F8656615819D9FF3333A7A70BB84905D529`. Các ảnh và bảng bên dưới chỉ dùng đối chiếu lịch sử. Chưa có xác nhận độc lập của TV5 cho phiếu này.

| Bản / tài khoản | Kỳ và chứng từ | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|---|
| Clean · PMA, PMB, PMC, Director | 08–12/2026 · PB001–005 | 25 đề xuất Approved, 5 phiếu, 25 hạn mức | Đủ 25 nguồn riêng, tổng 72.500.000 đ. Admin đối chiếu lại sau phục hồi trên Verify. | Đạt trên bản cũ | [Phiếu tháng](cu-phieu-thang.png) · [Dữ liệu](doi-chieu-cu.txt) |
| Verify · Director | 11/2026 · PB004 | Hủy ghi không xóa chi phí | A 9 triệu, B 3 triệu, cả hai chưa có ngân sách | Đạt trên bản cũ | [Sau hủy, trước ghi lại](cu-pb004-huy.png) |
| Verify · Director | 11/2026 · PB004 | Ghi lại phục hồi A 8,5 triệu và B 4 triệu | A vượt 500.000 đ, B còn 1.000.000 đ | Đạt trên bản cũ | [Phiếu](cu-pb004.png) · [Sau ghi lại](cu-pb004-ghi-lai.png) |

[Sổ nhóm](../../../test-results.md) ghi nhận TC-04 đạt kỹ thuật trên v2/v2.1 với 50 bước chuyển. TV3 chưa xác minh từng bước trên bản có icon.

### 25 đề xuất và nguồn duyệt

[Danh sách 1](cu-de-xuat-01-16.png) · [Danh sách 2](cu-de-xuat-10-25.png) · [Nhật ký đề xuất A tháng 11](cu-phe-duyet-a.png)

Director là tài khoản chạy bước duyệt hàng loạt. Trích xuất lưu trạng thái, chưa đối chiếu riêng ReviewedBy của từng dòng. PMA phụ trách A, PMB phụ trách B, PMC phụ trách C–E.

| Số đề xuất | Kỳ | Dự án | Số tiền (đ) | Trạng thái | Tài khoản phiên duyệt |
|---|---|---|---:|---|---|
| 000000001 | 08/2026 | A | 7.000.000 | Approved | Director |
| 000000006 | 08/2026 | B | 3.500.000 | Approved | Director |
| 000000011 | 08/2026 | C | 1.000.000 | Approved | Director |
| 000000012 | 08/2026 | D | 800.000 | Approved | Director |
| 000000013 | 08/2026 | E | 600.000 | Approved | Director |
| 000000002 | 09/2026 | A | 7.500.000 | Approved | Director |
| 000000007 | 09/2026 | B | 3.500.000 | Approved | Director |
| 000000014 | 09/2026 | C | 1.000.000 | Approved | Director |
| 000000015 | 09/2026 | D | 800.000 | Approved | Director |
| 000000016 | 09/2026 | E | 600.000 | Approved | Director |
| 000000003 | 10/2026 | A | 8.000.000 | Approved | Director |
| 000000008 | 10/2026 | B | 4.000.000 | Approved | Director |
| 000000017 | 10/2026 | C | 1.000.000 | Approved | Director |
| 000000018 | 10/2026 | D | 700.000 | Approved | Director |
| 000000019 | 10/2026 | E | 800.000 | Approved | Director |
| 000000004 | 11/2026 | A | 8.500.000 | Approved | Director |
| 000000009 | 11/2026 | B | 4.000.000 | Approved | Director |
| 000000020 | 11/2026 | C | 1.200.000 | Approved | Director |
| 000000021 | 11/2026 | D | 800.000 | Approved | Director |
| 000000022 | 11/2026 | E | 600.000 | Approved | Director |
| 000000005 | 12/2026 | A | 9.000.000 | Approved | Director |
| 000000010 | 12/2026 | B | 4.500.000 | Approved | Director |
| 000000023 | 12/2026 | C | 1.500.000 | Approved | Director |
| 000000024 | 12/2026 | D | 900.000 | Approved | Director |
| 000000025 | 12/2026 | E | 700.000 | Approved | Director |

### Năm phiếu tháng và SourceProposal của từng dự án

| Nhãn | Số phiếu | Kỳ | A | B | C | D | E | Tổng (đ) |
|---|---|---|---|---|---|---|---|---:|
| PB001 | 000000001 | 08/2026 | 000000001 | 000000006 | 000000011 | 000000012 | 000000013 | 12.900.000 |
| PB002 | 000000002 | 09/2026 | 000000002 | 000000007 | 000000014 | 000000015 | 000000016 | 13.400.000 |
| PB003 | 000000003 | 10/2026 | 000000003 | 000000008 | 000000017 | 000000018 | 000000019 | 14.500.000 |
| PB004 | 000000004 | 11/2026 | 000000004 | 000000009 | 000000020 | 000000021 | 000000022 | 15.100.000 |
| PB005 | 000000005 | 12/2026 | 000000005 | 000000010 | 000000023 | 000000024 | 000000025 | 16.600.000 |

### Đối chiếu ApprovedBudgets

[Danh sách đầu](cu-han-muc-1.png) · [Danh sách cuối](cu-han-muc-2.png)

Truy từ SourceBudget và dự án tới dòng BudgetLines, lấy SourceProposal rồi so dự án, kỳ và số tiền với đề xuất Approved. Số chứng từ chỉ áp dụng cho bản cá nhân.

| Kỳ | Dự án | SourceBudget | SourceProposal | Hạn mức (đ) | So nguồn |
|---|---|---|---|---:|---|
| 08/2026 | A | 000000001 | 000000001 | 7.000.000 | Khớp |
| 08/2026 | B | 000000001 | 000000006 | 3.500.000 | Khớp |
| 08/2026 | C | 000000001 | 000000011 | 1.000.000 | Khớp |
| 08/2026 | D | 000000001 | 000000012 | 800.000 | Khớp |
| 08/2026 | E | 000000001 | 000000013 | 600.000 | Khớp |
| 09/2026 | A | 000000002 | 000000002 | 7.500.000 | Khớp |
| 09/2026 | B | 000000002 | 000000007 | 3.500.000 | Khớp |
| 09/2026 | C | 000000002 | 000000014 | 1.000.000 | Khớp |
| 09/2026 | D | 000000002 | 000000015 | 800.000 | Khớp |
| 09/2026 | E | 000000002 | 000000016 | 600.000 | Khớp |
| 10/2026 | A | 000000003 | 000000003 | 8.000.000 | Khớp |
| 10/2026 | B | 000000003 | 000000008 | 4.000.000 | Khớp |
| 10/2026 | C | 000000003 | 000000017 | 1.000.000 | Khớp |
| 10/2026 | D | 000000003 | 000000018 | 700.000 | Khớp |
| 10/2026 | E | 000000003 | 000000019 | 800.000 | Khớp |
| 11/2026 | A | 000000004 | 000000004 | 8.500.000 | Khớp |
| 11/2026 | B | 000000004 | 000000009 | 4.000.000 | Khớp |
| 11/2026 | C | 000000004 | 000000020 | 1.200.000 | Khớp |
| 11/2026 | D | 000000004 | 000000021 | 800.000 | Khớp |
| 11/2026 | E | 000000004 | 000000022 | 600.000 | Khớp |
| 12/2026 | A | 000000005 | 000000005 | 9.000.000 | Khớp |
| 12/2026 | B | 000000005 | 000000010 | 4.500.000 | Khớp |
| 12/2026 | C | 000000005 | 000000023 | 1.500.000 | Khớp |
| 12/2026 | D | 000000005 | 000000024 | 900.000 | Khớp |
| 12/2026 | E | 000000005 | 000000025 | 700.000 | Khớp |
