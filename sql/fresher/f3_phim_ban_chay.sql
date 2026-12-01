-- F3. Phim bán chạy (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
SELECT c.title,
       COUNT(b.id)         AS so_luot_dat,
       SUM(b.total_amount) AS tong_ve
FROM showtime c
JOIN bookings b ON b.showtime_id = c.id
WHERE b.status = 'CONFIRMED'
GROUP BY c.id, c.title
HAVING SUM(b.id) >= 2
ORDER BY tong_ve DESC, c.title ASC;