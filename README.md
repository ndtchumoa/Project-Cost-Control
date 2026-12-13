# Project Cost Control

Dự án 1C:Enterprise của đội Hackathon 2026 mô phỏng cách doanh nghiệp phần mềm **Hello, world!** theo dõi chi phí công nghệ và ngân sách theo dự án.

- **Chi phí công nghệ:** Nhân viên gửi số đo sử dụng dịch vụ, quản lý dự án xác nhận, kế toán ghi nhận hóa đơn và phân bổ chi phí cho từng dự án.
- **Ngân sách:** Quản lý dự án gửi đề xuất, giám đốc duyệt và ghi sổ phiếu ngân sách tháng để cập nhật hạn mức.
- **Báo cáo:** Đối chiếu hóa đơn với chi phí đã phân bổ và so sánh hạn mức với chi phí thực tế theo dự án, tháng.

## Bắt đầu

Thành viên mới làm theo [04 — Hướng dẫn thành viên](docs/04-huong-dan-thanh-vien.md). Đội dùng **1C:Enterprise Training 8.3.25.1560**, Git và VS Code hoặc Google Antigravity. TV1 chia sẻ bản **V0 Root** qua kênh riêng của đội. Sau khi clone repo và khôi phục V0 vào infobase cá nhân, chạy `apply` để nạp cấu hình từ Git.

## Bản phát hành v1.0.0

TV1 gửi riêng tệp **`HelloWorld_v1.dt`** cho thành viên. [Release v1.0.0](https://github.com/ndtchumoa/Project-Cost-Control/releases/tag/v1.0.0) công bố ghi chú và kết quả kiểm thử. Tệp gửi cho đội mang tên `HelloWorld_v1.dt`, còn ghi chú Release ghi tên lúc xuất là `Project-Cost-Control-v1.dt`. Việc đổi tên giữ nguyên SHA-256.

Trước khi phục hồi, mở PowerShell ở thư mục chứa tệp và chạy:

```powershell
Get-FileHash -Algorithm SHA256 .\HelloWorld_v1.dt
```

Cột `Hash` phải khớp `4E46AA94CBA411F8751F1D965286F23FB68FFB703E82871D4202FA2ACF83E75A`. Khi mã khớp, làm theo [hướng dẫn phục hồi v1](docs/04-huong-dan-thanh-vien.md#phục-hồi-bản-v1-đã-phát-hành) vào infobase riêng. Nếu mã khác, liên hệ TV1 để nhận lại tệp.

## Tài liệu dự án

| Tài liệu | Nội dung |
|---|---|
| [01 — Bài toán và quy trình nghiệp vụ](docs/01-bai-toan-va-quy-trinh-nghiep-vu.md) | Bối cảnh, luồng nghiệp vụ, phân quyền và kết quả cần chứng minh |
| [02 — Mô hình 1C và kiểm thử](docs/02-mo-hinh-1c-va-kiem-thu.md) | Metadata, dữ liệu mẫu, trình tự nạp và các ca TC-00–09 |
| [03 — Phân công và bàn giao](docs/03-phan-cong-va-ban-giao.md) | Trách nhiệm của TV1–TV5, đầu ra cụ thể và các mốc M0–M4 |
| [04 — Hướng dẫn thành viên](docs/04-huong-dan-thanh-vien.md) | Cài đặt, khôi phục V0 hoặc v1 và gửi pull request đầu tiên |
| [05 — Bộ dữ liệu mẫu và bàn giao kiểm thử](docs/05-du-lieu-mau-va-ban-giao.md) | Bảng nhập liệu TC-01–05 và dữ liệu kiểm thử trên bản sao TC-06–09 |
| [Tài liệu tham khảo](docs/references/) | Hướng dẫn của starter về cài đặt, đồng bộ 1C, Git, VS Code và Antigravity |

## Cấu trúc lưu trữ

| Đường dẫn | Nội dung |
|---|---|
| `src/cf/` | Cấu hình 1C xuất từ Designer, gồm metadata XML và mã BSL |
| `scripts/windows/`, `scripts/macos/` | Lệnh kiểm tra môi trường, khôi phục, xuất, nạp và kiểm tra cấu hình |
| `.1c-platform` | Dòng nền tảng dùng chung, hiện là `8.3.25` |
| `1c.env.example` | Mẫu thiết lập để tạo `1c.env` riêng trên từng máy |

Infobase trong `ib/`, bản sao `.dt`, log chạy 1C và thông tin đăng nhập trong `1c.env` được lưu cục bộ. GitHub quản lý phiên bản cấu hình và tài liệu. Lịch sử thay đổi đi qua Issue và pull request vào `main`. TV1 điều phối tích hợp, TV5 xác nhận bằng chứng nghiệm thu.

Bộ lệnh và tài liệu tham khảo kế thừa từ [1c-vscode-starter](https://github.com/vuongviet2x/1c-vscode-starter).
