/*
EXISTS có cơ chế dừng sớm: chỉ cần tìm thấy 1 dòng phù hợp là dừng ngay.
Với mỗi học viên, hệ thống chỉ cần kiểm tra xem có ít nhất 1 payment năm 2024 hay không, không cần quét hết.

Trong khi đó:

NOT IN thường phải tạo toàn bộ tập kết quả rồi mới so sánh → tốn tài nguyên hơn
Có thể sai khi gặp NULL

→ Với dữ liệu lớn (5 triệu user), NOT EXISTS hiệu quả hơn.
*/

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);