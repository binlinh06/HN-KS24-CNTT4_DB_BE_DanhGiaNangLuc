-- I2. Suất chiếu giá từ 90.000 đến 110.000 còn ghế (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
SELECT m.title,
       r.name AS room_name,
       s.start_time,
       s.available_seats,
       p.price
FROM showtimes s
         JOIN movies m ON m.id = s.movie_id
         JOIN rooms r  ON r.id = s.room_id
WHERE p.price >= '90.000'
  AND p.price <  '110.000'
  AND s.available_seats >= 1
ORDER BY p.price DESC , s.start_time ASC;