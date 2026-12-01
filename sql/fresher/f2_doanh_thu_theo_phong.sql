-- F2. Doanh thu theo phòng chiếu (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
SELECT m.room_name,
       COALESCE(SUM(b.quantity), 0)     AS so_suat,
       COALESCE(SUM(b.total_amount), 0) AS doanh_thu
FROM room m
         LEFT JOIN showtimes s ON s.room_id = m.id
         LEFT JOIN bookings b  ON b.showtime_id = s.id AND b.status = 'CONFIRMED'
GROUP BY m.id, m.room_name
ORDER BY doanh_thu DESC, m.room_name ASC;