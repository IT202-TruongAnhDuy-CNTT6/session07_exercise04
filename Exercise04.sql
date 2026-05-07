CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;

SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);

/*
NOT IN gặp NULL sẽ làm phép so sánh trở thành UNKNOWN theo Boolean Logic.
Ví dụ:
id NOT IN (1, 2, NULL)
tương đương:
id <> 1
AND id <> 2
AND id <> NULL
Nhưng:
id <> NULL
không trả về TRUE hay FALSE mà là UNKNOWN.
Khi kết hợp bằng AND, toàn bộ điều kiện trở thành UNKNOWN → query không trả dữ liệu.
*/