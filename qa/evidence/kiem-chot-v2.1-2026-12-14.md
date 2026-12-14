# Kiểm chốt TC-00–09 ngày 14/12/2026

- Tệp nghiệm thu `HelloWorld_v2.1.dt` (v2.1 có ba icon). Tệp được chia sẻ riêng trong đội.
- SHA-256 đối chiếu với [hồ sơ bàn giao](../../docs/submission/index.md) và tính lại từ tệp đã phục hồi: `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`.
- 1C: **Training 8.3.25.1560**. Commit cấu hình [`7d48756`](https://github.com/ndtchumoa/Project-Cost-Control/commit/7d487569e613645578f7b72018bff44d8cdd4490).
- Khôi phục vào infobase độc lập và chạy `CheckConfig` trên cấu hình gốc. Sau đó nạp bộ chạy kiểm thử vào bản sao để kiểm kê, kết xuất hai báo cáo DCS và chạy các tình huống ghi/hủy. Kiểm kê và báo cáo chuẩn được chạy trước khi sửa dữ liệu thử.

## Đối chiếu theo ca

| Ca | Tài khoản, kỳ, chứng từ | Kỳ vọng | Thực tế và kết luận |
| --- | --- | --- | --- |
| TC-00 | Admin, mốc V0 Root | Phục hồi bộ khung, kiểm cấu hình và dữ liệu trống | **Đạt mốc V0** theo [phiếu và log TV1](TC-00/tv1/ket-qua.md). |
| TC-01 | Admin, PMA/PMB/PMC, danh mục bộ chuẩn | 5 dự án, 5 nhà cung cấp, 5 dịch vụ, 8 phân công. Phạm vi A, B, C/D/E theo tài khoản. | **Đạt kỹ thuật** trên v2.1. Số đếm 5/5/5/8 và phạm vi A, B, C/D/E khớp. [Phiếu TV1](TC-01/tv1/ket-qua-v2.1.md) |
| TC-02 | Admin kiểm dữ liệu lưu của US-01–05 (11/2026, 01–02/2027) | 5 phiếu, 7 chuyển trạng thái. US-01/02 xác nhận, 70/30 giờ tháng 11. US-03 đã gửi, US-04 trả lại, US-05 nháp 50. | **Đạt kỹ thuật qua đối chiếu dữ liệu** trên v2.1. US-01/02 là số 000000001/000000004, cùng bảng đo `CLOUD-2026-11`. US-03/04/05 là 000000002/000000005/000000003. Số chuyển 2/2/1/2/0. Lý do trả US-04 là “Bổ sung bảng đo gốc”. |
| TC-03 | Admin kiểm register, Accountant kết xuất báo cáo, 10–11/2026, TB001–TB005 | 5 hóa đơn ghi sổ, 6 dòng chi phí. TB004 chia A/B 7/3 triệu VND. | **Đạt kỹ thuật** trên v2.1. Tổng nguồn và chi phí 14.400.000 VND. [Register TV2](TC-06/tv2/07-repost.png) |
| TC-04 | Admin kiểm dữ liệu, Director ghi/hủy PB004, 08–12/2026, PB001–PB005 | 25 đề xuất duyệt, 5 phiếu tháng ghi sổ, 25 dòng hạn mức. | **Đạt** trên v2.1. Có 50 bước chuyển và tổng hạn mức 72.500.000 VND qua báo cáo. PB004 có 25 → 20 → 25 dòng toàn kỳ. [Phiếu TV3](TC-04/tv3/ket-qua.md) |
| TC-05 | Accountant, Director, PMA, PMB, 10–11/2026 (PM kiểm tháng 11) | Nguồn bằng phân bổ. Hạn mức và chi phí đúng phạm vi tài khoản. | **Đạt** trên v2.1. Accountant 14.400.000/14.400.000 VND, lệch 0. Director hạn mức/thực tế/còn lại 72.500.000/14.400.000/58.100.000 VND. PMA chỉ A (−500.000 VND), PMB chỉ B (+1.000.000 VND). [Phiếu TV4](TC-05/tv4/ket-qua.md) |
| TC-06 | Accountant, 11/2026, TB004 / CL-1126 | Chặn thiếu B và sai mã bảng đo. Ghi lại khi đủ nguồn phải khôi phục đúng hai dòng. | **Đạt** theo [TV2](TC-06/tv2/ket-qua.md) và [TV5](TC-06/tv5/ket-qua.md) trên bản v2.1 có icon. Lượt kiểm này xác nhận thêm thao tác hủy/ghi lại TB004 trên 8.3.25.1560. |
| TC-07 | EngineerA, PMA/PMB, Accountant, Director, dữ liệu phạm vi A/B và BP-X02 | Quyền nghiệp vụ và phạm vi báo cáo đúng vai trò. | **Đạt** theo [TV4](TC-07/tv4/ket-qua.md) và [TV5](TC-07/tv5/ket-qua.md) trên bản v2.1 có icon. Lượt kiểm này xác nhận thêm phạm vi PMA/PMB trên báo cáo và register. |
| TC-08 | Accountant, PMA, Director, CL-1126 và PB004 (11/2026), ca hạn mức 0 (03/2027) | Chặn trùng hóa đơn và phiếu tháng. Giữ chi phí khi thiếu hạn mức. Hạn mức 0 với chi phí 100 VND phải vượt hạn mức. | **Đạt** trên v2.1. Chuỗi ` cl-1126 ` bị chặn sau chuẩn hóa, hai phát sinh gốc giữ nguyên. Phiếu ngân sách trùng tháng bị chặn. A thiếu hạn mức vẫn hiện 9.000.000 VND. Hạn mức 0 chưa có chi phí hiện “Hết hạn mức”, sau chi phí 100 VND hiện “Vượt hạn mức”. |
| TC-09 | Admin, Accountant, Director và các tài khoản tạo/duyệt số đo A/B/C. TB004/PB004 (11/2026), hóa đơn thử (04/2027), báo cáo (10–11/2026). | Chia 100 thành 34/33/33. Hủy/ghi TB004 và PB004 khôi phục đủ phát sinh. Phục hồi, kiểm số và đối chiếu PDF nộp cuối. | **Đạt phần kỹ thuật** trên v2.1. TB004 có 2 → 0 → 2 dòng và tổng register 6 → 4 → 6. PB004 có 25 → 20 → 25 hạn mức. Hóa đơn thử chia 34/33/33, đúng tổng 100 VND. Phục hồi, CheckConfig, kiểm kê và hai báo cáo đều khớp. Bước PDF chờ tệp tại thời điểm kiểm ngày 14/12. Ngày 15/12/2026, đối chiếu PDF Prism khớp và **đóng TC-09**. |

## Trích log của lượt kiểm v2.1

```text
Infobase successfully restored
No errors found
PASS TC-05 accountant; query rows=5
PASS TC-05 director; query rows=25
PASS TC-05 pma; query rows=1
PASS TC-05 pmb; query rows=1
PASS rejected: Số hóa đơn đã tồn tại
PASS TC-08 duplicate normalized; original costs intact
PASS rejected: Tháng này đã có chứng từ ngân sách khác ghi sổ
PASS TC-08 missing A November; DCS: Chưa có ngân sách; actual=9000000
PASS TC-08 zero budget posted, DCS: Hết hạn mức
PASS TC-08 zero limit plus 100 VND cost -> Vượt hạn mức
Baseline: posted=Yes; bill rows=2; total rows=6; amounts=A=7000000, B=3000000
Unposted: posted=No; bill rows=0; total rows=4; amounts=
Reposted: posted=Yes; bill rows=2; total rows=6; amounts=A=7000000, B=3000000
PASS TC-09 PB004 total limits 25 -> 20 -> 25
PASS TC-09 A=34; B=33; C=33; total=100; 3 records
```

## Đối chiếu PDF ngày 15/12/2026

- Bản đối chiếu là PDF thuyết minh **Project Cost Control** biên dịch trên Prism với mục lục màu đen, 45 trang A4. SHA-256 của PDF `A49A8148670CBA0ACE34D0DC95FB0698BB78D656F52065B5A1CA934CD7E761E2`.
- Bản PDF hiệu chỉnh bằng XeLaTeX ngày 15/12/2026 có SHA-256 `E5FFFE8EEB6DD18D66BF55ED0890CE2F9BC361B8022552E9D2C7915493541E62`. Bản này giữ nguyên 45 trang A4 và vị trí các báo cáo trong bảng dưới. Đã kiểm tra lại PDF sau khi sửa phông chữ và độ rộng cột. Không chạy lại nghiệp vụ 1C trong lần hiệu chỉnh này.
- Đã tính lại SHA-256 của `HelloWorld_v2.1.dt` và xác nhận khớp mã ở đầu phiếu. Đối chiếu với log kết xuất DCS trước khi sửa dữ liệu thử, từ infobase phục hồi riêng trên 1C Training 8.3.25.1560. Log phục hồi và `CheckConfig` đều thành công.
- Trang in là số ở chân trang. Số trang của tệp PDF tính từ trang bìa là trang 1.

| Báo cáo và bộ lọc | Trang in / trang tệp PDF | Thực tế trên infobase phục hồi và đối chiếu PDF | Kết quả |
| --- | --- | --- | --- |
| Bill Reconciliations · Accountant · 10–11/2026 | **22–24 / 23–25**, Bảng 5.1–5.2 và Hình 5.1 | 5 hóa đơn API-1026, LT-1026, GS-1026, CL-1126 và IDE-1126 tương ứng 1.000.000, 800.000, 600.000, 10.000.000 và 2.000.000 VND. Cộng tháng 10 là 2.400.000 VND, tháng 11 là 12.000.000 VND. Nguồn và phân bổ đều 14.400.000 VND, chênh lệch 0. | **Khớp** |
| Project Budget Comparisons · Director · 08–12/2026 | **22–23, 25 / 23–24, 26**, Bảng 5.1, Mục 5.2 và Hình 5.2 | 25 dòng dữ liệu trên infobase. Dòng tổng trong ảnh và phần thuyết minh khớp hạn mức 72.500.000 VND, thực tế 14.400.000 VND, còn lại 58.100.000 VND. | **Khớp** |
| Project Budget Comparisons · PMA và PMB · 11/2026 | **25–27 / 26–28**, Mục 5.3, Hình 5.3 và Bảng 5.3 | DCS trả về một dòng mỗi tài khoản. PMA chỉ thấy A, hạn mức/thực tế/còn lại 8.500.000/9.000.000/−500.000 VND. PMB chỉ thấy B, 4.000.000/3.000.000/+1.000.000 VND. Phần thuyết minh và Bảng 5.3 khớp kết xuất DCS. Hình 5.3 ở trang in 26 (trang 27 của PDF) hiển thị đủ tài khoản, bộ lọc, dòng dự án và dòng tổng cho cả PMA và PMB. | **Khớp** |

**Kết luận TC-09 ngày 15/12/2026: Đạt, đã đóng.** Kết quả này xác nhận đối chiếu kỹ thuật với bản PDF nêu trên. Thông tin nộp và biên nhận của BTC ghi trong [hồ sơ bàn giao](../../docs/submission/index.md).
