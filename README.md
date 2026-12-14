# Cửa Sổ Nổi (iOS)

Ứng dụng SwiftUI mô phỏng không gian nhiều cửa sổ bên trong ứng dụng iOS.

## Tính năng hiện có
- Thêm nhiều cửa sổ mẫu.
- Kéo thanh tiêu đề để di chuyển cửa sổ trong khu vực làm việc.
- Thu nhỏ và đóng cửa sổ.
- Dock mở Safari, Ảnh (nếu iOS hỗ trợ URL scheme) và Cài đặt.

## Giới hạn quan trọng của iOS
Ứng dụng bên thứ ba không được phép hiển thị cửa sổ nổi toàn hệ thống đè lên ứng dụng khác như Stage Manager. Các cửa sổ trong bản này chỉ hoạt động bên trong ứng dụng Cửa Sổ Nổi. Dock chỉ yêu cầu iOS mở ứng dụng/đường dẫn tương ứng.

## Build bằng GitHub Actions
1. Mở tab **Actions** của repository.
2. Chọn workflow **Build iOS app**.
3. Nhấn **Run workflow** trên nhánh `main`.
4. Khi chạy xong, tải artifact **CuaSoNoi-unsigned-IPA**.

Workflow tạo IPA **chưa ký (unsigned)** để kiểm tra cấu trúc/build. IPA này chưa thể cài trực tiếp lên iPhone. Muốn cài đặt cần ký bằng chứng chỉ và provisioning profile hợp lệ; GitHub Actions không tự tạo chữ ký Apple Developer cho tài khoản miễn phí.

## Build local
Cần macOS, Xcode và XcodeGen:
```sh
brew install xcodegen
xcodegen generate
xcodebuild -project CuaSoNoi.xcodeproj -scheme CuaSoNoi -sdk iphoneos -configuration Release CODE_SIGNING_ALLOWED=NO build
```
