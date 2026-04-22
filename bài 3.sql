SELECT email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND YEAR(p.payment_date) = 2024
);
-- NOT IN có thể bị sai khi gặp NULL và phải quét hết dữ liệu, còn NOT EXISTS dùng cơ chế dừng sớm (short-circuit) nên nhanh và an toàn hơn.
-- Dùng NOT EXISTS kết hợp truy vấn lồng tương quan để kiểm tra “không tồn tại bản ghi thanh toán năm 2024” cho từng học viên.