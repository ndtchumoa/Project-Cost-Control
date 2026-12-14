# Báo cáo Project Cost Control v2.1

[Đọc bản PDF đã chốt](Project-Cost-Control-v2.1.pdf) · [Kiểm tra SHA-256 và hồ sơ bàn giao](../docs/submission/index.md)

Bản PDF 45 trang được biên dịch bằng XeLaTeX (TeX Live 2026) ngày 15/12/2026 từ nguồn Prism đã hiệu chỉnh. Phông chữ đậm cho mã định danh dùng tệp `lmmonolt10-bold.otf` trong bộ Latin Modern. Chương 5 trình bày hai báo cáo ở trang 23–28 của tệp PDF. Chương 7 và Phụ lục A liên kết kết quả TC-00 đến TC-09 với minh chứng.

## Chỉnh sửa và biên dịch

- Tệp [main.tex](main.tex) thiết lập bố cục và ghép [trang bìa](cover.tex) với [các chương](sections/). Ảnh minh chứng và biểu tượng nằm trong [figures/](figures/).
- Trên trình soạn thảo trực tuyến, nhập các tệp nguồn và thư mục con, giữ nguyên đường dẫn tương đối. Chọn `main.tex` và trình biên dịch XeLaTeX.
- Trên máy cài TeX Live có XeLaTeX, latexmk và hỗ trợ tiếng Việt, chạy từ thư mục `report/` như sau.

```sh
latexmk -xelatex -halt-on-error -outdir=build main.tex
```

Bản dựng nằm tại `build/main.pdf`. Khi phát hành bản mới, kiểm tra lại số trang, liên kết, các bảng đối chiếu và cập nhật mã SHA-256 trong hồ sơ bàn giao. Tệp dữ liệu 1C được chia sẻ riêng.
