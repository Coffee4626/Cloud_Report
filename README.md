# Stratus – báo cáo đồ án Điện toán đám mây

Báo cáo tiếng Việt dựa trên codebase `INT3319E_Cloud_Final`, tổng hợp ngày 27/11/2026.

Báo cáo 33 trang A4, viết theo hướng dễ hiểu: phần thân giải thích vai trò từng dịch vụ và công nghệ bằng ngôn ngữ đời thường. Lệnh chạy, thông số cấu hình, route API và chi tiết cơ chế nằm ở phụ lục (A–D).

## Bìa

Bìa tối giản: logo UET (`figures/uet-logo.png`), tên trường, học phần, đề tài, nhóm sinh viên. Điền danh sách sinh viên và mã lớp ở đầu `sections/00-cover.tex`.

## Hình ảnh

- 11 minh họa vector TikZ, gồm sơ đồ kiến trúc tổng thể, vai trò dịch vụ và tech stack.
- 4 ảnh giao diện thật (tải dữ liệu, hồ sơ dữ liệu, kết quả huấn luyện, Playground) chụp từ Stratus chạy local với dữ liệu minh họa.

Nguồn ảnh, bảng màu và cách tạo lại hình: `figures/README.md`.

## Biên dịch và in

Cần XeLaTeX từ TeX Live/MacTeX hoặc MiKTeX, gồm TikZ, Font Awesome 5, fontspec, titlesec và tcolorbox.

macOS/Linux:

```bash
cd Cloud_Report
bash build.sh
```

Windows:

```powershell
cd Cloud_Report
.\build.ps1
```

Script biên dịch các hình vector, rồi chạy XeLaTeX ba lượt để cập nhật mục lục, hình/bảng và trích dẫn. Bản PDF in A4: **`Stratus_Cloud_Report.pdf`** (bản build đồng thời nằm ở `build/main.pdf`). Mã nguồn chính: `main.tex`; từng phần: `sections/`.

Ảnh màn hình được giữ độ phân giải gốc. Sơ đồ và chữ trong hình là vector để không vỡ khi phóng to/in. Các ước tính chi phí ghi rõ giả thiết; score trang trí trong ảnh giao diện không thay thế kết quả kiểm thử ML.
