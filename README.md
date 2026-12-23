# Project Cost Control

**Kiểm soát chi phí công nghệ và ngân sách theo dự án trên nền tảng 1C:Enterprise**

[Đọc báo cáo v2.1 (PDF, 45 trang)](report/Project-Cost-Control-v2.1.pdf) · [Mã nguồn LaTeX và hướng dẫn biên dịch](report/README.md)

Dự án 1C:Enterprise của đội Hackathon 2026 mô phỏng cách doanh nghiệp phần mềm **Hello, world!** theo dõi chi phí công nghệ và ngân sách theo dự án.

| Phân hệ v2.1 | Công việc chính |
| --- | --- |
| **Usage Tracking** | Kỹ sư lập phiếu số đo, quản lý dự án xác nhận hoặc trả lại trong phạm vi được giao. |
| **Billing and Allocation** | Kế toán ghi sổ hóa đơn, chọn số đo đã xác nhận, phân bổ chi phí và chạy **Bill Reconciliations**. |
| **Project Budgeting** | PM lập đề xuất, Director duyệt và ghi hạn mức tháng. **Project Budget Comparisons** đối chiếu hạn mức với chi phí thực tế. Admin quản lý **Project Assignments** tại đây. |

## Bản v2.1 dùng để viết báo cáo

Cả nhóm dùng **v2.1 có ba icon phân hệ** để chạy báo cáo, chụp ảnh và viết PDF. TV1 chia sẻ **`HelloWorld_v2.1.dt`** qua kênh riêng của đội. GitHub lưu cấu hình và tài liệu. Tệp `.dt` được giữ ngoài Git và ngoài GitHub Releases.

- **Nền tảng:** 1C:Enterprise Training `8.3.25.1560`.
- **SHA-256:** `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`.
- **Cấu hình:** [commit `7d48756`](https://github.com/ndtchumoa/Project-Cost-Control/commit/7d487569e613645578f7b72018bff44d8cdd4490).
- **Kết quả kỹ thuật:** 5 hóa đơn, 6 phát sinh chi phí, 25 dòng hạn mức. Tổng hạn mức/thực tế/còn lại là **72,5 / 14,4 / 58,1 triệu VND**. Xem [sổ TC-00–09](qa/test-results.md) và [hồ sơ bàn giao v2.1](docs/submission/index.md) để biết phiên bản của từng kết quả và phần TV5 cần kiểm độc lập.

Thành viên viết báo cáo làm theo [hướng dẫn phục hồi v2.1](docs/04-huong-dan-thanh-vien.md#phục-hồi-bản-viết-báo-cáo) vào infobase riêng. Thành viên tái lập dữ liệu từ đầu dùng V0 Root và cấu hình từ Git theo [hướng dẫn thành viên](docs/04-huong-dan-thanh-vien.md). [Release v1.0.0](https://github.com/ndtchumoa/Project-Cost-Control/releases/tag/v1.0.0) lưu ghi chú của mốc trước.

## Tài liệu dự án

| Tài liệu | Nội dung |
| --- | --- |
| [01 — Bài toán và quy trình nghiệp vụ](docs/01-bai-toan-va-quy-trinh-nghiep-vu.md) | Bối cảnh, luồng nghiệp vụ, phân quyền và kết quả cần chứng minh |
| [02 — Mô hình 1C và kiểm thử](docs/02-mo-hinh-1c-va-kiem-thu.md) | Metadata, đường dẫn menu theo vai trò và các ca TC-00–09 |
| [03 — Phân công và bàn giao](docs/03-phan-cong-va-ban-giao.md) | Đầu ra của TV1–TV5 và quy trình chốt PDF |
| [04 — Hướng dẫn thành viên](docs/04-huong-dan-thanh-vien.md) | Phục hồi v2.1 để viết báo cáo, khởi tạo từ V0 và gửi pull request |
| [05 — Bộ dữ liệu mẫu và bàn giao kiểm thử](docs/05-du-lieu-mau-va-ban-giao.md) | Dữ liệu TC-01–05 và tình huống kiểm thử trên bản sao TC-06–09 |
| [Tài liệu tham khảo](docs/references/) | Hướng dẫn của starter về cài đặt, đồng bộ 1C, Git, VS Code và Antigravity |

## Cấu trúc lưu trữ

| Đường dẫn | Nội dung |
| --- | --- |
| `src/cf/` | Cấu hình 1C xuất từ Designer, gồm metadata, icon và mã BSL |
| `qa/` | Sổ kết quả và bằng chứng kiểm thử |
| `scripts/windows/`, `scripts/macos/` | Lệnh kiểm tra môi trường, khôi phục, xuất, nạp và kiểm tra cấu hình |
| `.1c-platform` | Dòng nền tảng dùng chung, hiện là `8.3.25` |
| `1c.env.example` | Mẫu thiết lập để tạo `1c.env` riêng trên từng máy |

Infobase trong `ib/`, log chạy 1C và thông tin đăng nhập trong `1c.env` được lưu cục bộ. Lịch sử thay đổi đi qua Issue và pull request vào `main`. TV1 điều phối tích hợp, TV5 xác nhận bằng chứng nghiệm thu.

Bộ lệnh và tài liệu tham khảo kế thừa từ [1c-vscode-starter](https://github.com/vuongviet2x/1c-vscode-starter).
