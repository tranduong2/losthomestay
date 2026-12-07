# Homestay Đà Lạt — kế hoạch phát triển

## Mục tiêu

Hoàn thiện ứng dụng đặt phòng bằng Flutter → REST API Node.js/Express → PostgreSQL trên Supabase. Tận dụng giao diện hiện có. Phạm vi khởi đầu: một đơn vị quản lý nhiều homestay; mỗi booking đặt một phòng cụ thể.

## Hiện trạng kiểm tra ngày 12/09/2026

- Có màn hình khách hàng, admin, model và provider Flutter.
- `main.dart` khởi tạo Firebase; `FirebaseAppProvider` dùng Firebase Auth và Firestore. `AppProvider` phục vụ dữ liệu demo.
- Chưa thấy backend Express hoặc migration PostgreSQL trong ứng dụng.
- README còn mô tả dữ liệu chỉ lưu trong bộ nhớ, chưa phản ánh đầy đủ Firebase hiện tại.
- `FirebaseAppProvider.createBooking` đọc phòng và tính giá ở client rồi ghi booking; cần chuyển kiểm tra giá và chống đặt trùng về backend/database.
- Có bộ widget test; kết quả chạy cần được ghi nhận riêng, không suy ra từ việc có file test.

## Các mốc và điều kiện hoàn thành

1. **Nền tảng backend và dữ liệu**
   - Tạo `server/` cho Express và `supabase/migrations/` cho SQL.
   - Bảng dự kiến: profiles, homestays, room_types, rooms, bookings, payments, reviews.
   - Phân biệt loại phòng và phòng thực tế. Lưu tiền VND bằng số nguyên; ngày lưu trú dùng DATE.
   - Chặn khoảng ngày trùng ở PostgreSQL cho booking đang giữ phòng; ngày trả phòng không chiếm đêm kế tiếp.
   - Hoàn thành khi migration chạy được trên database thử nghiệm và kiểm thử đồng thời chứng minh chỉ một booking được nhận cho cùng phòng/ngày.
2. **Danh sách và chi tiết phòng qua REST**
   - `GET /api/v1/homestays`, `GET /api/v1/rooms`, `GET /api/v1/rooms/:id`.
   - Lọc địa điểm, giá, số khách và khoảng ngày; phân trang, kiểm tra đầu vào.
   - Thêm lớp gọi API Flutter và cấu hình URL theo môi trường.
   - Hoàn thành khi Flutter hiển thị dữ liệu PostgreSQL cùng trạng thái tải, rỗng và lỗi.
3. **Xác thực và booking**
   - Chọn Supabase Auth làm hướng triển khai mới; Express xác minh token và phân quyền. Chưa di chuyển tài khoản Firebase hiện hữu trong bước dựng nền tảng.
   - `POST /api/v1/bookings`, `GET /api/v1/me/bookings`, `POST /api/v1/bookings/:id/cancel`.
   - Backend lấy giá từ database, kiểm tra số khách/ngày, quyền sở hữu và quy tắc hủy.
   - Tách trạng thái booking và thanh toán; quy định thời hạn giữ phòng và tính idempotent khi gửi lại yêu cầu.
   - Hoàn thành khi khách đặt/hủy/xem lịch sử được và không truy cập booking của người khác.
4. **Admin và hoàn thiện**
   - Quản lý homestay, phòng, booking, người dùng và đánh giá bằng quyền admin do server kiểm tra.
   - Doanh thu dựa trên giao dịch thanh toán thành công, có xử lý hoàn tiền.
   - Đánh giá chỉ sau lưu trú; một đánh giá cho mỗi booking.
5. **Thanh toán và điểm nhấn**
   - Tích hợp một cổng thanh toán sandbox, xác minh callback tại backend.
   - Chỉ ghi nhận thanh toán sau xác minh; không tin trạng thái do Flutter gửi.
   - Chọn bản đồ hoặc QR check-in sau khi luồng booking ổn định.

## Nguyên tắc chuyển đổi

- Giữ các thay đổi giao diện và preview đang có trong working tree.
- Xây dựng backend trong thư mục riêng trước khi chuyển provider mặc định.
- Không đưa khóa bí mật database/service role vào Flutter hoặc Git; chỉ cung cấp `.env.example` với giá trị mẫu.
- Kiểm thử bằng dữ liệu thử nghiệm; chuyển dữ liệu Firebase thật là bước riêng cần xác định phạm vi.

## Việc tiếp theo

Dựng Express tối thiểu, cấu hình môi trường mẫu, migration đầu tiên và API đọc phòng. Việc kết nối Supabase thật cần URL dự án và cấu hình server qua biến môi trường; không gửi khóa bí mật trong hội thoại.
