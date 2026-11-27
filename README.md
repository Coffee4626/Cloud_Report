# Báo cáo BTL – Điện toán đám mây (Stratus)

Mã nguồn LaTeX của báo cáo bài tập lớn cho dự án Stratus – Cloud AutoML Studio (repo `Cloud_Frontend`).

## Cấu trúc

```text
main.tex              Khai báo gói, font, thứ tự các phần
sections/00-cover.tex Trang bìa (điền tên trường, lớp, thành viên)
sections/01-...06-... Từng mục của báo cáo
figures/              Hình vẽ (sơ đồ kiến trúc)
build.ps1             Script biên dịch
```

## Biên dịch

Cần MiKTeX (đã bật tự cài package khi thiếu):

```powershell
winget install MiKTeX.MiKTeX --scope user
```

Biên dịch ra `build/main.pdf`:

```powershell
.\build.ps1
```

Dùng XeLaTeX + font Times New Roman nên tiếng Việt hiển thị đúng mà không cần gói `vietnam`.
