# 04 — Hướng dẫn thành viên Project Cost Control

## 1. Chuẩn bị

- Chấp nhận lời mời bằng tài khoản GitHub đã đăng ký với TV1.
- Cài Git, **1C:Enterprise Training 8.3.25.1560** và VS Code hoặc Google Antigravity.
- TV1 gửi **`HelloWorld_v2.1.dt`** có icon qua kênh riêng. Cả nhóm dùng bản này để chụp ảnh và viết báo cáo. Thành viên tái lập bộ dữ liệu nhận riêng **V0 Root**, có 9 tài khoản mẫu và 11 đối tượng nghiệp vụ trống. Nhận thông tin đăng nhập mẫu qua cùng kênh riêng.

Các lệnh bên dưới dùng PowerShell trên Windows. Hướng dẫn starter cho macOS và Antigravity nằm trong [Cài đặt](references/01-cai-dat.md) và [Google Antigravity](references/07-antigravity.md).

## 2. Clone và thiết lập 1C

Mở PowerShell tại thư mục muốn đặt dự án, sau đó chạy:

```powershell
git clone https://github.com/ndtchumoa/Project-Cost-Control.git
Set-Location .\Project-Cost-Control
.\scripts\windows\doctor.cmd
notepad .\1c.env
```

Trong `1c.env`, đặt `V8_VERSION=8.3.25.1560` và giữ `IB_PATH=ib`. Để trống `IB_USER` và `IB_PWD` trong lần khôi phục vào infobase mới. Lưu tệp, chạy lại `doctor.cmd` và xác nhận dòng `[OK] Platform`. Thông báo thiếu infobase ở thời điểm này là bình thường. Nếu script không tìm được bản Training, đặt `V8_PATH` trỏ tới `1cv8t.exe` của bản đó. Dev Mentor có thể cài thêm theo tài liệu tham khảo.

## 3. Khôi phục infobase

<a name="3-khôi-phục-v0-và-chạy-thử"></a>

### Khởi tạo từ V0 và chạy thử

1. Chép bản V0 vào `dt/`. Đóng Designer và 1C:Enterprise nếu đang mở. Nếu tệp nhận được có tên khác, thay tên tệp trong lệnh dưới đây.

   ```powershell
   .\scripts\windows\restore-dt.cmd '.\dt\HelloWorld_v0.dt'
   ```

2. Kiểm tra infobase đích là thư mục `Project-Cost-Control\ib` trên máy mình trước khi xác nhận `Y`. Khôi phục `.dt` thay toàn bộ nội dung infobase đích. Chờ `[restore] OK`.
3. Mở lại `1c.env`, đặt `IB_USER=Admin` và điền `IB_PWD` theo thông tin tài khoản mẫu. Sau đó chạy lần lượt:

   ```powershell
   .\scripts\windows\apply.cmd
   .\scripts\windows\run.cmd
   ```

4. Khi `apply` thành công, mở 1C:Enterprise bằng Admin và kiểm ba phân hệ **Usage Tracking**, **Billing and Allocation** và **Project Budgeting**. Ghi kết quả clone, khôi phục, nạp cấu hình và đăng nhập vào Issue được giao.

**Khi dùng V0 để bắt đầu phát triển, chạy `apply` sau khi khôi phục.** Lệnh này đưa cấu hình từ Git vào infobase. `dump` xuất theo chiều từ Designer ra `src/cf/` và dùng sau khi sửa trong Designer.

### Phục hồi bản viết báo cáo

1. Nhận **`HelloWorld_v2.1.dt`** có icon qua kênh riêng của đội. Tệp này được giữ ngoài Git và GitHub Releases.
2. Chép tệp vào `dt/`. Từ thư mục gốc của repo, chạy:

   ```powershell
   Get-FileHash -Algorithm SHA256 .\dt\HelloWorld_v2.1.dt
   ```

   Cột `Hash` phải khớp `4F836F9AC93AD1793D0FC76E28529DB26F0A04ACC86CAB27901BDEC538E1E5B5`. Nếu mã khác, báo TV1 để lấy lại tệp trước khi phục hồi.
3. Dùng **1C Training 8.3.25.1560**. Đóng Designer và 1C:Enterprise, đặt `IB_PATH=ib\v2.1-report` trong `1c.env` để dùng infobase riêng cho bản viết báo cáo. Để trống `IB_USER` và `IB_PWD` nếu infobase này chưa được tạo. Chạy:

   ```powershell
   New-Item -ItemType Directory -Force .\ib | Out-Null
   .\scripts\windows\restore-dt.cmd '.\dt\HelloWorld_v2.1.dt'
   ```

   Kiểm tra thư mục đích `ib\v2.1-report` trước khi bấm `Y`. Khôi phục sẽ thay toàn bộ nội dung infobase đích.
4. Sau `[restore] OK`, đặt lại thông tin đăng nhập mẫu trong `1c.env` rồi chạy `run.cmd`. Dùng trực tiếp cấu hình vừa phục hồi để viết báo cáo. Nếu cần `apply.cmd` để thử một nhánh Git, dùng infobase phát triển riêng.
5. Mở **Billing and Allocation → Reports → Bill Reconciliations** bằng Accountant. Mở **Project Budgeting → Reports → Project Budget Comparisons** bằng Director hoặc PM. Kỹ sư mở **Usage Tracking → Usage Submissions**. Báo cáo và ảnh PDF dùng đúng bản v2.1 theo [hồ sơ bàn giao](submission/index.md).

## 4. Nhận việc và gửi pull request

1. Xem đối tượng 1C, mã TC và đầu ra trong Issue. Khi thư mục làm việc đã sạch, cập nhật `main` và tạo nhánh riêng. Ví dụ với Issue #2:

   ```powershell
   git switch main
   git pull --ff-only
   git switch -c feat/2-ngan-sach
   .\scripts\windows\apply.cmd
   ```

2. Nếu sửa metadata hoặc biểu mẫu trong Designer, lưu, đóng Designer rồi chạy `dump.cmd`. Nếu sửa BSL trong IDE, chạy `check.cmd` để kiểm tra cú pháp. Sau đó dùng `apply.cmd` và `run.cmd` để chạy ca nghiệp vụ trên infobase riêng. Đóng cả Designer và 1C:Enterprise trước khi nạp lại.
3. Dùng `git status --short` và `git diff` để xem thay đổi. Chỉ đưa các tệp liên quan vào commit. Giữ `1c.env`, `ib/`, `dt/`, bản sao lưu và log trên máy. Viết tiêu đề theo mẫu `<type>(<scope>): <description>`, ví dụ `fix(allocation): reject incomplete usage sources`.
4. Đẩy nhánh công việc lên GitHub và mở pull request vào `main`. Ghi Issue, các đối tượng đã sửa, mã ca kiểm và thực tế quan sát được. Khi chỉnh `Configuration.xml`, quyền hoặc register dùng chung, báo TV1 để thống nhất thứ tự gộp.

## 5. Phối hợp nạp dữ liệu và bàn giao

TV1 điều phối **TC-01** trên infobase tích hợp để có danh mục và phân công dự án. TV2 và TV3 nạp, kiểm hai luồng nghiệp vụ rồi bàn giao nguồn cho TV4 chạy báo cáo. TV5 đối chiếu [sổ TC-00–09](../qa/test-results.md) với v2.1 và dùng bản sao riêng cho các ca TC-06–09 có thay đổi dữ liệu. Giữ infobase cá nhân để thử thay đổi, và dùng bộ dữ liệu do TV1 chốt khi đối chiếu kết quả cả đội.

Lấy các bảng nhập liệu và dữ liệu kiểm thử trên bản sao từ [05 — Bộ dữ liệu mẫu và bàn giao kiểm thử](05-du-lieu-mau-va-ban-giao.md). Đọc [mô hình và ca kiểm thử](02-mo-hinh-1c-va-kiem-thu.md) để tra quy tắc, vai trò và kết quả mong đợi của từng TC. Xem [phân công và bàn giao](03-phan-cong-va-ban-giao.md) để biết người bàn giao và người xác nhận ở mỗi mốc.
