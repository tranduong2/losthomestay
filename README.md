# Cozy Homestay - Ứng dụng đặt phòng Homestay (Flutter)

Ứng dụng đặt phòng homestay viết bằng Flutter, quản lý state bằng `provider`. Entry point `lib/main.dart` kết nối Firebase Auth và Firestore; `lib/page_preview.dart` dùng dữ liệu mẫu trong bộ nhớ để xem trước giao diện.

## Chức năng

### Phía khách hàng
- Đăng ký / Đăng nhập / Đăng xuất
- Trang chủ: danh sách phòng, tìm kiếm
- Xem chi tiết phòng (mô tả, tiện nghi, giá, đánh giá)
- Đặt phòng: chọn ngày nhận/trả, số khách
- Nhập & áp dụng mã giảm giá (thử: `WELCOME10`, `SUMMER20`, `HOMESTAY50`)
- Thanh toán (chọn phương thức: thẻ, ví MoMo, chuyển khoản, thanh toán tại homestay)
- Trang giới thiệu homestay
- Lịch sử đặt phòng của tôi (xem, hủy đặt phòng)
- Trang cá nhân

### Phía Admin
- Đăng nhập admin (tài khoản: `admin@homestay.com` / `admin123`)
- Bảng điều khiển: thống kê phòng trống/đang ở/bảo trì, doanh thu, đặt phòng gần đây
- Kiểm tra & cập nhật tình trạng phòng (trống / đang ở / bảo trì)
- Quản lý dọn phòng (đánh dấu: cần dọn / đang dọn / sạch sẽ)
- Lịch đặt phòng dạng calendar, xem đặt phòng theo từng ngày

## Tài khoản demo
| Vai trò | Email | Mật khẩu |
|---|---|---|
| Khách hàng | khach@gmail.com | 123456 |
| Admin | admin@homestay.com | admin123 |

## Cách chạy

1. Cài Flutter SDK (>= 3.19): https://docs.flutter.dev/get-started/install
2. Giải nén project, mở terminal tại thư mục gốc
3. Cài dependency:
   ```
   flutter pub get
   ```
4. Chạy ứng dụng (kết nối thiết bị/emulator trước):
   ```
   flutter run
   ```

Trong VS Code, mở **Run and Debug**, chọn **Homestay Web (Chrome)** rồi nhấn
F5. Không chạy riêng một file trong `lib/screens/`, vì các file màn hình không
có hàm `main()`; entry point của ứng dụng luôn là `lib/main.dart`.

Để chạy riêng một màn hình, trong **Run and Debug** chọn cấu hình bắt đầu bằng
`Preview:` hoặc `Preview Admin:` rồi nhấn F5. Các preview dùng dữ liệu mẫu để
thiết kế và kiểm tra giao diện; cấu hình `Homestay Web (Chrome)` mới kết nối
Firebase thật.

## Cấu trúc thư mục

```
lib/
  models/        -> Room, User, Booking, Discount
  data/          -> Dữ liệu mẫu (mock_data.dart)
  providers/     -> AppProvider (quản lý toàn bộ state: auth, booking, phòng...)
  utils/         -> Theme, formatters (định dạng tiền tệ, ngày tháng)
  widgets/       -> Các widget dùng chung (room card, status badge, button...)
  screens/
    auth/        -> Đăng nhập, đăng ký
    customer/    -> Trang chủ, chi tiết phòng, đặt phòng, thanh toán, lịch sử...
    admin/       -> Dashboard, quản lý phòng, dọn phòng, lịch đặt phòng
```

## Lưu ý
- Các tài khoản mẫu bên trên chỉ dùng trong chế độ demo/preview. Chế độ Firebase dùng tài khoản Firebase Auth và dữ liệu Firestore.
- Ảnh phòng dùng ảnh ngẫu nhiên từ picsum.photos (cần internet để hiển thị).
- Phần thanh toán chỉ mô phỏng giao diện, chưa tích hợp cổng thanh toán thật (VNPay, Momo, Stripe...).

## Dữ liệu demo bổ sung
- 12 phòng, 7 khách hàng và 1 admin; 30 đơn đặt phòng với đủ 4 trạng thái.
- Ngày đặt phòng tự tính theo ngày mở app, có lịch sử và đơn sắp tới.
- Tài khoản bổ sung: khach2@example.com đến khach7@example.com / 123456.
- Dữ liệu demo chỉ tự nạp trong preview; khởi động lại preview sẽ khôi phục bộ mẫu. Chế độ Firebase không khởi tạo dữ liệu demo.

## Chạy để trải nghiệm và kiểm tra độ mượt

Trong VS Code, chọn **Homestay Web (Release - mượt hơn)** rồi nhấn F5, hoặc chạy:

```powershell
flutter run -d chrome --release
```

Bản release dùng để trải nghiệm; khi sửa code và cần hot reload, dùng cấu hình debug **Homestay Web (Chrome)**. Để đo hiệu năng trên điện thoại thật, chạy `flutter run --profile` với thiết bị đã kết nối. Không dùng thời gian chạy widget test làm số đo FPS.

## Kiểm tra và dọn file sinh tự động

```powershell
flutter analyze
flutter test
```

Thư mục `build/` chứa kết quả biên dịch, được Flutter tạo lại khi chạy hoặc build. Không sửa code trong thư mục này. Các thư mục `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` là mã nguồn nền tảng; `firebase/` chứa rules, indexes và công cụ quản lý dữ liệu đang dùng.

