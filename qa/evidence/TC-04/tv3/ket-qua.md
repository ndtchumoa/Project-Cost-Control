# TC-04 · TV3 · Đề xuất và hạn mức

## v2.1 có ba icon · 14/12/2026

TV3 kiểm trên **Training 8.3.25.1445**, tệp `HelloWorld_v2.1.dt` khớp [SHA-256](sha256-v2.1.txt) của [hồ sơ nhóm](../../../../docs/submission/index.md). Base phục hồi thành công, CheckConfig không báo lỗi. Cấu hình xuất ra khớp `7d48756` khi bỏ qua xuống dòng, .gitkeep và ConfigDumpInfo.xml.

**Đạt trên 1445. Chưa chạy trên 1560** do máy chưa có bản này. Chờ TV5 xác nhận độc lập. Mỗi bản sao được phục hồi riêng từ cùng tệp. Mã BSL tạm trên các bản sao gọi xử lý chứng từ và báo cáo DCS, nới cột để đọc số, không đổi quy tắc ghi sổ. Admin đọc dữ liệu đối chiếu. Ảnh Director chụp trong Enterprise. Base và tệp gốc được giữ nguyên.

### TC-04 · Flow · 08–12/2026

[Ba icon trên Base, Admin](v21-icons.png) · [PB004, Director](v21-pb004.png) · [Trích số liệu trước thử](v21-nguon.txt)

| Tài khoản và chứng từ | Kỳ vọng | Thực tế | Kết luận |
|---|---|---|---|
| Admin đối chiếu BP và PB001–005 có sẵn | 25 Approved → 5 phiếu đã ghi → 25 hạn mức | 25 nguồn riêng, 50 bước chuyển, 72.500.000 đ. 25/25 dòng khớp. | Đạt |
| Director, PB004 số 000000004, 11/2026 | Sau hủy, A và B còn chi phí, chưa có hạn mức | A 9 triệu, B 3 triệu, cả hai chưa có ngân sách. [Ảnh trước ghi lại](v21-undo.png) | Đạt |
| Director ghi lại PB004, 11/2026 | A 8.500.000 đ, B 4.000.000 đ | Đúng hạn mức, A vượt 500.000 đ, B còn 1.000.000 đ. [Ảnh sau ghi lại](v21-redo.png) | Đạt |

### Đề xuất và người duyệt

Đối chiếu SubmittedBy và ReviewedBy với UUID tài khoản trên bản sao, đếm Transitions. Đây là dữ liệu có sẵn của TV1, TV3 không tạo lại 25 đề xuất.

| Số đề xuất | Dự án | Kỳ | VND | Người gửi | Duyệt | Trạng thái | Bước |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 000000001 | A | 08/2026 | 7.000.000 | PMA | Director | Approved | 2 |
| 000000006 | B | 08/2026 | 3.500.000 | PMB | Director | Approved | 2 |
| 000000011 | C | 08/2026 | 1.000.000 | PMC | Director | Approved | 2 |
| 000000012 | D | 08/2026 | 800.000 | PMC | Director | Approved | 2 |
| 000000013 | E | 08/2026 | 600.000 | PMC | Director | Approved | 2 |
| 000000002 | A | 09/2026 | 7.500.000 | PMA | Director | Approved | 2 |
| 000000007 | B | 09/2026 | 3.500.000 | PMB | Director | Approved | 2 |
| 000000014 | C | 09/2026 | 1.000.000 | PMC | Director | Approved | 2 |
| 000000015 | D | 09/2026 | 800.000 | PMC | Director | Approved | 2 |
| 000000016 | E | 09/2026 | 600.000 | PMC | Director | Approved | 2 |
| 000000003 | A | 10/2026 | 8.000.000 | PMA | Director | Approved | 2 |
| 000000008 | B | 10/2026 | 4.000.000 | PMB | Director | Approved | 2 |
| 000000017 | C | 10/2026 | 1.000.000 | PMC | Director | Approved | 2 |
| 000000018 | D | 10/2026 | 700.000 | PMC | Director | Approved | 2 |
| 000000019 | E | 10/2026 | 800.000 | PMC | Director | Approved | 2 |
| 000000004 | A | 11/2026 | 8.500.000 | PMA | Director | Approved | 2 |
| 000000009 | B | 11/2026 | 4.000.000 | PMB | Director | Approved | 2 |
| 000000020 | C | 11/2026 | 1.200.000 | PMC | Director | Approved | 2 |
| 000000021 | D | 11/2026 | 800.000 | PMC | Director | Approved | 2 |
| 000000022 | E | 11/2026 | 600.000 | PMC | Director | Approved | 2 |
| 000000005 | A | 12/2026 | 9.000.000 | PMA | Director | Approved | 2 |
| 000000010 | B | 12/2026 | 4.500.000 | PMB | Director | Approved | 2 |
| 000000023 | C | 12/2026 | 1.500.000 | PMC | Director | Approved | 2 |
| 000000024 | D | 12/2026 | 900.000 | PMC | Director | Approved | 2 |
| 000000025 | E | 12/2026 | 700.000 | PMC | Director | Approved | 2 |

### Phiếu đã ghi sổ và SourceProposal theo từng dự án

| Phiếu | Kỳ | A | B | C | D | E | Tổng VND |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 000000001 | 08/2026 | 000000001 | 000000006 | 000000011 | 000000012 | 000000013 | 12.900.000 |
| 000000002 | 09/2026 | 000000002 | 000000007 | 000000014 | 000000015 | 000000016 | 13.400.000 |
| 000000003 | 10/2026 | 000000003 | 000000008 | 000000017 | 000000018 | 000000019 | 14.500.000 |
| 000000004 | 11/2026 | 000000004 | 000000009 | 000000020 | 000000021 | 000000022 | 15.100.000 |
| 000000005 | 12/2026 | 000000005 | 000000010 | 000000023 | 000000024 | 000000025 | 16.600.000 |

### ApprovedBudgets và nguồn

Ghép SourceBudget và dự án với BudgetLines, rồi đối chiếu SourceProposal theo số, dự án, kỳ, số tiền và trạng thái.

| Kỳ | Dự án | SourceBudget | SourceProposal | Hạn mức VND | So nguồn |
| --- | --- | --- | --- | --- | --- |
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


<details>
<summary>Lịch sử từ V0 cá nhân, không dùng làm bằng chứng v2.1</summary>

## Lần chạy cũ ngày 13/12/2026

TV3 kiểm trên bộ cá nhân từ V0, cấu hình `a51cea4`, Training 8.3.25.1445. Tệp chuẩn cá nhân `TV3_HelloWorld.dt` có SHA-256 `D3E57CA6FC24BEDEA54B5E25F09D0F8656615819D9FF3333A7A70BB84905D529`. Các ảnh và bảng bên dưới chỉ dùng đối chiếu lịch sử. Chưa có xác nhận độc lập của TV5 cho phiếu này.

| Bản / tài khoản | Kỳ và chứng từ | Kỳ vọng | Thực tế | Kết luận | Bằng chứng |
|---|---|---|---|---|---|
| Clean · PMA, PMB, PMC, Director | 08–12/2026 · PB001–005 | 25 đề xuất Approved, 5 phiếu, 25 hạn mức | Đủ 25 nguồn riêng, tổng 72.500.000 đ. Admin đối chiếu lại sau phục hồi trên Verify. | Đạt trên bản cũ | [Phiếu tháng](cu-phieu-thang.png) · [Dữ liệu](doi-chieu-cu.txt) |
| Verify · Director | 11/2026 · PB004 | Hủy ghi không xóa chi phí | A 9 triệu, B 3 triệu, cả hai chưa có ngân sách | Đạt trên bản cũ | [Sau hủy, trước ghi lại](cu-pb004-huy.png) |
| Verify · Director | 11/2026 · PB004 | Ghi lại phục hồi A 8,5 triệu và B 4 triệu | A vượt 500.000 đ, B còn 1.000.000 đ | Đạt trên bản cũ | [Phiếu](cu-pb004.png) · [Sau ghi lại](cu-pb004-ghi-lai.png) |

[Sổ nhóm](../../../test-results.md) ghi nhận TC-04 đạt kỹ thuật trên v2/v2.1 với 50 bước chuyển. Số liệu của lần chạy cá nhân bên dưới thuộc bản cũ.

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

</details>
