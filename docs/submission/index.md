# Hồ sơ bàn giao v2.1

**Người chốt:** TV5, phối hợp TV1. Cả nhóm dùng v2.1 có icon để chạy báo cáo, chụp ảnh và viết PDF. Tệp đã qua phục hồi kỹ thuật và `CheckConfig`. Hai báo cáo đã khớp bản PDF Prism theo [phiếu đối chiếu TC-09](../../qa/evidence/kiem-chot-v2.1-2026-12-14.md#đối-chiếu-pdf-ngày-15122026). Xem [phân công](../03-phan-cong-va-ban-giao.md).

## Danh mục tệp

| Hạng mục | Thông tin |
| --- | --- |
| Tệp 1C làm báo cáo | `HelloWorld_v2.1.dt`, có ba icon. TV1 chia sẻ qua kênh riêng của đội. Tệp `.dt` nằm ngoài Git và GitHub Releases. |
| Nền tảng | 1C:Enterprise Training `8.3.25.1560`. |
| SHA-256 của .dt | `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5` |
| Cấu hình trên GitHub | [Commit `7d48756`](https://github.com/ndtchumoa/Project-Cost-Control/commit/7d487569e613645578f7b72018bff44d8cdd4490) chứa ba phân hệ, icon và quyền tương ứng. |
| PDF báo cáo | **Project Cost Control**, bản PDF biên dịch bằng XeLaTeX ngày 15/12/2026 sau khi hiệu chỉnh phông chữ và bố cục, 45 trang. Hai báo cáo được đối chiếu ở trang in 22–27, tương ứng trang 23–28 của tệp PDF. Hình 5.3 ở trang in 26, tương ứng trang 27 của tệp PDF. [Tải PDF](../../report/Project-Cost-Control-v2.1.pdf) · [Mã nguồn LaTeX](../../report/README.md). TV1 chia sẻ riêng tệp `.dt`. |
| SHA-256 của PDF cuối | `E5FFFE8EEB6DD18D66BF55ED0890CE2F9BC361B8022552E9D2C7915493541E62` |
| Xác nhận nộp | TV5 điền ngày giờ, người nộp, tên hai tệp và mã xác nhận của BTC khi có. |

## Số liệu đối chiếu

| Đường dẫn trong v2.1 | Vai trò và kỳ | Kết quả kỹ thuật |
| --- | --- | --- |
| **Billing and Allocation → Reports → Bill Reconciliations** | Accountant, 10–11/2026 | 5 hóa đơn, nguồn và phân bổ đều 14.400.000 VND, chênh lệch 0. |
| **Project Budgeting → Reports → Project Budget Comparisons** | Director, 08–12/2026 | 25 dòng. Hạn mức 72.500.000 VND, thực tế 14.400.000 VND, còn lại 58.100.000 VND. |
| **Project Budgeting → Reports → Project Budget Comparisons** | PMA và PMB, 11/2026 | PMA thấy A và vượt 500.000 VND. PMB thấy B và còn 1.000.000 VND. |

TC-06 và TC-07 đã được kiểm hồi quy trên v2.1 trước khi thêm icon. Bản có icon đã được phục hồi và đối chiếu cấu hình, menu và dữ liệu. Kết quả tình huống trùng, hạn mức thiếu hoặc bằng 0, làm tròn và hủy/ghi lại PB004 đến từ bản sao v2. Xem [sổ TC-00–09](../../qa/test-results.md) và [phiếu tổng hợp kiểm kỹ thuật](../../qa/evidence/kiem-ky-thuat-v2-v2.1.md).

## Checklist TV5 trước khi chốt

- [ ] Nhận `HelloWorld_v2.1.dt` qua kênh riêng và tải PDF từ bảng trên. Chạy `Get-FileHash -Algorithm SHA256 .\HelloWorld_v2.1.dt` rồi so với bảng trên.
- [ ] [Phục hồi v2.1 vào infobase riêng](../04-huong-dan-thanh-vien.md#phục-hồi-bản-viết-báo-cáo). Ghi ngày, người kiểm, kết quả phục hồi và `CheckConfig`.
- [ ] Kiểm 5 dự án, 5 nhà cung cấp, 5 dịch vụ, 8 phân công, 5 phiếu số đo, 5 hóa đơn, 6 phát sinh, 25 đề xuất đã duyệt, 5 phiếu ngân sách tháng và 25 hạn mức.
- [x] Chạy hai báo cáo và đối chiếu bộ lọc, số liệu với PDF. Kiểm phạm vi PMA chỉ thấy A và PMB chỉ thấy B bằng kết xuất DCS. [Phiếu đối chiếu và số trang](../../qa/evidence/kiem-chot-v2.1-2026-12-14.md#đối-chiếu-pdf-ngày-15122026).
- [x] Kiểm tra Hình 5.3 trong PDF cuối. Cả hai ảnh hiển thị đủ tài khoản, kỳ 11/2026, dòng dự án và dòng tổng. PMA chỉ thấy A, PMB chỉ thấy B.
- [ ] Đối chiếu ảnh menu theo vai trò khi hoàn thiện hồ sơ nộp.
- [ ] Rà chứng từ trong PDF. TB004 có A 7 triệu và B 3 triệu VND. TB005 có 2 triệu VND cho A. PB004 có hạn mức A 8,5 triệu và B 4 triệu VND. Dùng bản sao riêng để kiểm PB-01 và quyền chéo, rồi cập nhật [sổ QA](../../qa/test-results.md) theo lần chạy.
- [ ] TV1 và TV5 đối chiếu PDF theo [bảy phần của tài liệu bài toán](../01-bai-toan-va-quy-trinh-nghiep-vu.md). Ghi tên cặp tệp đã chốt, ca còn mở nếu có và xác nhận nộp của BTC.
