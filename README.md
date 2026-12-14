# Cửa Sổ Nổi — bản làm lại

Ứng dụng SwiftUI tạo không gian nhiều cửa sổ **bên trong ứng dụng**.

## Tính năng
- Thêm cửa sổ mẫu: Ghi chú, Trình phát, Công cụ, Thông tin.
- Kéo thanh tiêu đề để di chuyển cửa sổ.
- Thu nhỏ hoặc đóng cửa sổ.
- Dock mở Safari, Ảnh và Cài đặt.

## Giới hạn iOS
iOS không cho ứng dụng thông thường tạo cửa sổ nổi toàn hệ thống đè lên game hoặc ứng dụng khác. Các cửa sổ ở bản này chỉ hoạt động bên trong ứng dụng Cửa Sổ Nổi.

## Build
Nhánh làm lại: `rebuild-clean`.
GitHub Actions sẽ tạo artifact `CuaSoNoi-unsigned-IPA` khi build thành công.

**Lưu ý:** IPA tạo ra chưa được ký. Chưa thể cài trực tiếp lên iPhone cho đến khi được ký bằng phương thức phù hợp.
