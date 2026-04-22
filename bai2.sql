-- Derived Table là gì: Một Subquery đặt trong mệnh đề FROM, được dùng như một bảng tạm
-- phải có alias vì không có thì không thể tham chiếu
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Students;