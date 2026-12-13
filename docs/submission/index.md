# Hồ sơ nộp v1.0.0

**Người chốt:** TV5, phối hợp TV1. **Trạng thái:** bản `.dt` đã qua kiểm thử kỹ thuật. TV5 cần đối chiếu PDF và ghi xác nhận nộp. Xem [phân công và quy trình bàn giao](../03-phan-cong-va-ban-giao.md).

## Danh mục tệp

| Hạng mục | Thông tin kiểm soát phiên bản |
|---|---|
| Bản 1C nộp | `HelloWorld_v1.dt`. TV1 gửi qua kênh riêng của đội. |
| Phiên bản nền tảng | 1C:Enterprise Training `8.3.25.1560`. |
| SHA-256 của `.dt` | `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A` |
| Phiên bản trên GitHub | [Release v1.0.0](https://github.com/ndtchumoa/Project-Cost-Control/releases/tag/v1.0.0) · [Commit cấu hình `0d23ddc`](https://github.com/ndtchumoa/Project-Cost-Control/commit/0d23ddcb1da9e47c4c3a28b8b30a70814170f021). Release công bố ghi chú và SHA-256. |
| PDF báo cáo | TV5 điền tên tệp PDF cuối và ngày chốt sau khi đối chiếu. Lưu cùng bản `.dt` qua kênh chia sẻ riêng của đội. |
| Xác nhận nộp | TV5 ghi ngày giờ, người nộp, tên hai tệp đã nộp và mã xác nhận của BTC nếu có. |

## Kết quả đã kiểm trên v1

Bản `.dt` đã được phục hồi vào infobase độc lập. `CheckConfig` báo `No errors found`. Xem [sổ kiểm thử TC-00–09](../../qa/test-results.md) để tra phiên bản và trạng thái của từng ca.

| Ca | Kết luận | Kết quả đối chiếu |
|---|---|---|
| [TC-05 — Báo cáo](../../qa/evidence/TC-05/tv1/ket-qua-v1.md) | **Đạt** | Accountant đối chiếu 5 hóa đơn kỳ 10–11/2026, tiền nguồn và phân bổ cùng **14.400.000 VND**, chênh lệch **0**. Director đối chiếu **25 dòng** kỳ 08–12/2026, hạn mức **72.500.000**, thực tế **14.400.000**, còn lại **58.100.000 VND**. Tháng 11, PMA chỉ thấy A và vượt **500.000 VND**, PMB chỉ thấy B và còn **1.000.000 VND**. Báo cáo của cả hai PM hiện đủ cột. |
| [TC-07 — Quyền và vòng đời](../../qa/evidence/TC-07/tv1/ket-qua-v1.md) | **Đạt** | Kiểm đúng phạm vi dự án, quyền đọc phiếu theo trạng thái và quyền ghi sổ. Ca trả lại BP-X02 trên bản sao kiểm thử ghi đúng người thao tác và lý do. |

Khi chốt, TV5 rà các ca còn mở hoặc chưa có bằng chứng trên chính phiên bản nộp. Ghi rõ phiên bản của mọi kết quả lấy từ V0, RC1 hoặc bản kiểm trước đó.

## Checklist TV5 trước khi nộp

- [ ] Nhận đúng `HelloWorld_v1.dt` và PDF cuối. Chạy `Get-FileHash -Algorithm SHA256 .\HelloWorld_v1.dt` trong thư mục chứa tệp và so cột `Hash` với bảng trên.
- [ ] Phục hồi tệp vừa kiểm vào **infobase riêng** trên 1C Training `8.3.25.1560`. Kiểm đúng đích trước khi xác nhận. Ghi kết quả phục hồi, `CheckConfig`, ngày chạy và người kiểm. Xem [hướng dẫn phục hồi v1](../04-huong-dan-thanh-vien.md#phục-hồi-bản-v1-đã-phát-hành).
- [ ] Kiểm đếm 5 dự án, 5 nhà cung cấp, 5 dịch vụ, 8 phân công, 5 phiếu số đo, 5 hóa đơn, 6 phát sinh chi phí, 25 đề xuất đã duyệt, 5 phiếu ngân sách tháng và 25 dòng hạn mức.
- [ ] Chạy lại hai báo cáo và so số liệu PDF với TC-05. Kiểm bộ lọc kỳ, vai trò đăng nhập, ảnh PMA chỉ thấy A và ảnh PMB chỉ thấy B trong tháng 11/2026.
- [ ] So chứng từ minh họa trong PDF với bản phục hồi. TB004 phân bổ A **7.000.000**, B **3.000.000 VND**. TB005 ghi **2.000.000 VND** cho A. PB004 có hạn mức A **8.500.000** và B **4.000.000 VND**. Chạy lại PB-01 và quyền chéo trên bản sao kiểm thử riêng, rồi lưu bằng chứng theo đúng phiên bản.
- [ ] Mở PDF cuối và rà đủ bảy phần theo [tài liệu bài toán](../01-bai-toan-va-quy-trinh-nghiep-vu.md). Kiểm tên dự án, tag hoặc commit, tên `.dt`, ảnh và số liệu xuyên suốt. Ghi rõ ca chưa chốt nếu còn.
- [ ] TV1 và TV5 xác nhận đúng cặp tệp sẽ nộp. Điền tên PDF và xác nhận nộp vào bảng, lưu biên nhận theo kênh BTC.
