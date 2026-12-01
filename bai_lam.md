# Bài làm CinemaBox – Database + Backend

Họ tên:Trần Ngọc Linh
Mã sinh viên:
Lớp:HN_KS24_CNTT04

## Pha 1 (không dùng AI)

Tự đánh dấu phần đã xong trước mốc 1 (chỉ để GV tham khảo, không thay cho kết quả chấm):

- [x] I1  - [x] I2  - [x] I3  - [ ] Endpoint GET /api/bookings/{id}
- [x] F1  - [x] F2  - [x] F3  - [ ] API khách hàng (tạo, xem, danh sách, validate, lỗi)

Ghi chú (nếu có):

## Pha 2 (được dùng AI)

### Cách bạn chống bán vượt số ghế khi nhiều người đặt cùng lúc

- Sử dụng khoá bi quan ở tầng cơ sở dữ liệu (`@Lock(LockModeType.PESSIMISTIC_WRITE)` tương đương `SELECT ... FOR UPDATE`) qua phương thức `ShowtimeRepository.findByIdForUpdate(showtimeId)` bên trong giao dịch `@Transactional` của `BookingService.create(...)`.
- Khi nhiều request cùng đặt vé vào một suất chiếu, chỉ một giao dịch giữ khoá dòng `showtimes` tại một thời điểm; các request khác chờ cho đến khi giao dịch trước commit hoặc rollback rồi mới đọc lại số ghế `available_seats` mới nhất. Nhờ đó không bao giờ xảy ra lost update hay bán vượt số ghế, đồng thời không từ chối nhầm bằng `409 NOT_ENOUGH_SEATS` khi giao dịch trước bị lỗi thanh toán và hoàn tác ghế. Các request đặt vào các suất chiếu khác nhau khoá trên các dòng khác nhau nên vẫn chạy song song.
- Bổ sung thêm ràng buộc tầng CSDL `CONSTRAINT ck_showtimes_available_seats CHECK (available_seats >= 0)` trong `schema.sql` làm lớp bảo vệ cuối cùng để `available_seats` không bao giờ nhận giá trị âm.
- Đối với API huỷ vé `POST /api/bookings/{id}/cancel`, khoá bản ghi `bookings` (`findByIdForUpdate`) trước khi kiểm tra trạng thái `CONFIRMED`, sau đó khoá dòng `showtimes` để cộng trả ghế, đảm bảo không thể huỷ trùng 2 lần và không mất cập nhật ghế.

### Cách bạn hoàn tác khi thanh toán lỗi

- Phương thức `BookingService.create(...)` được đánh dấu `@Transactional`. Sau khi trừ `available_seats` và gọi `showtimeRepository.saveAndFlush(showtime)`, hệ thống gọi `paymentGateway.charge(customerId, totalAmount)`.
- Khi cổng thanh toán từ chối và ném `PaymentFailedException` (là một `RuntimeException`), Spring tự động rollback toàn bộ transaction: số ghế `available_seats` của suất chiếu được khôi phục nguyên trạng và không có bản ghi `Booking` nào được lưu xuống CSDL.
- `GlobalExceptionHandler` bắt `PaymentFailedException` và trả về HTTP `402` với mã lỗi `PAYMENT_FAILED` đúng cấu trúc `ApiError`.

### Test bạn đã viết (tên lớp, tên test, mỗi test kiểm tra điều gì)

- Chưa bổ sung lớp test mới (giữ nguyên `TuKiemTraTest.java` theo quy định).

### Nhật ký dùng AI

| # | Bạn hỏi AI điều gì | AI gợi ý gì | Bạn giữ / sửa / bỏ, vì sao |
|---|---|---|---|
| 1 | Rà soát và hoàn thiện các câu SQL tầng Fresher (`f1_promotions.sql`, `f2_doanh_thu_theo_phong.sql`, `f3_phim_ban_chay.sql`) | Sửa lại cột `code VARCHAR(20)` kèm `UNIQUE`, sửa chính tả `discount_percent`, thêm `NOT NULL` cho `valid_from`/`valid_to` và `CHECK (valid_to >= valid_from)` ở F1; dùng `COUNT(DISTINCT s.id)` và `LEFT JOIN` từ `rooms` ở F2; `JOIN` từ `movies -> showtimes -> bookings` với `SUM(b.quantity)` và `HAVING COUNT(b.id) >= 2` ở F3 | Giữ toàn bộ vì đã đối chiếu trực tiếp với lược đồ `schema.sql` và từng tiêu chí DB-F1 đến DB-F3 trong đề |
| 2 | Xây dựng `GlobalExceptionHandler`, API khách hàng (`CustomerController/Service/DTO`) và API chi tiết vé (`GET /api/bookings/{id}`) | Tạo các lớp exception riêng (`BadRequestException`, `DuplicateResourceException`, `NotEnoughSeatsException`, `InvalidStateException`), dùng Bean Validation trên record DTO và sắp xếp phân trang theo `createdAt DESC, id DESC` | Giữ và kiểm tra định dạng ngày `@JsonFormat(pattern = "yyyy-MM-dd'T'HH:mm:ss")` để đảm bảo khớp mẫu `startTime` và `createdAt` của đề |
| 3 | Thiết kế API đặt vé đồng thời (`POST /api/bookings`), huỷ vé (`POST /api/bookings/{id}/cancel`) và ràng buộc `available_seats >= 0` | Chọn `PESSIMISTIC_WRITE` giữ trong `@Transactional` thay vì tách transaction thanh toán ngoài DB để tránh từ chối nhầm `409` khi request khác thanh toán lỗi; tính giảm giá GOLD bằng số nguyên `(subtotal * 85L) / 100L`; thêm `CHECK (available_seats >= 0)` trong `schema.sql` | Giữ và kiểm chứng biên dịch bằng `.\gradlew.bat bootJar` thành công, không sửa các tệp cấm sửa |
