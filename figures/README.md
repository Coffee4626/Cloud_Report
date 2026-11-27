# Hệ hình minh họa cho báo cáo Stratus

Bảng màu: navy `#142A46`, blue `#3978DD`, teal `#168F88`, amber `#D49134`, violet `#7863BB`, coral `#CF7164`.

- `diagrams/`: 11 minh họa vector (thêm `04-architecture` kiến trúc cập nhật ap-southeast-2, `10-service-roles` vai trò dịch vụ, `11-tech-stack`) vẽ bằng TikZ, biểu tượng Font Awesome 5, chữ Be Vietnam Pro (OFL, lưu tại `fonts/`). `style.inc` định nghĩa component, icon, màu, thẻ và đường nối. Mỗi `.tex` tạo một PDF sắc nét để chèn và in.
- `screenshots/`: 6 ảnh chụp trực tiếp frontend production Stratus ngày 27/11/2026, 2940 × 1690 pixel. Ảnh được giữ nguyên; LaTeX chỉ cắt vùng trình duyệt hoặc lấy vùng chi tiết khi đặt trong báo cáo.

## Ảnh chụp

1. Trang chủ: `https://int3319e-cloud-final.binhyb2.workers.dev/`
2. Danh mục: `/#tasks`
3. Không gian làm việc: `/app`
4. Chọn mô hình: `/app/new`, phân loại bảng, bước 2
5. Hợp đồng CSV: `/app/new`, bước 3
6. Hạ tầng: `/app/infrastructure`, phân loại bảng

Các hình có score trên thẻ thị giác/văn bản là nội dung minh họa của giao diện, không được dùng làm kết quả đo mô hình trong báo cáo. Ảnh chó và đường phố trong frontend có nguồn Unsplash, lưu tại `frontend/public/tasks/sources.json`.

Chạy `bash build.sh` từ `Cloud_Report` để biên dịch lại cả hình vector lẫn báo cáo PDF. Không cần dịch vụ sinh ảnh hoặc thư viện raster bên ngoài.
