create database session06_ex01;
use session06_ex01;

-- 1. Phân tích lỗi:
/*
 SQL Execution Order:
 FROM -> WHERE -> GROUP BY -> HAVING -> SELECT

 WHERE được chạy trước GROUP BY
 nên lúc này SUM(total_price) chưa tồn tại.
 Vì vậy không thể dùng hàm tổng hợp trong WHERE.

 Aggregate Function như SUM(), COUNT(), AVG()
 phải dùng trong HAVING.
*/

-- 2. Câu SQL đúng:

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;
