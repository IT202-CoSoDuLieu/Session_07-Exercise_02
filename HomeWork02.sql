-- 1. Phân tích kiến thức: Derived Table là gì?
-- Khái niệm
-- Derived Table (Bảng dẫn xuất) là một truy vấn con (Subquery) nằm trong mệnh đề FROM. Thay vì truy vấn trực tiếp từ một bảng vật lý trên ổ đĩa, SQL sẽ thực hiện truy vấn con đó trước để tạo ra một "bảng tạm thời" trong bộ nhớ, sau đó truy vấn chính sẽ lấy dữ liệu từ bảng tạm này.

-- Tại sao phải đặt Alias (Bí danh)?
-- SQL (đặc biệt là MySQL) bắt buộc mọi Derived Table phải có tên gọi riêng (Alias) vì các lý do sau:

-- Định danh: Trong mệnh đề FROM, mọi đối tượng cung cấp dữ liệu đều phải có tên để hệ thống có thể tham chiếu đến các cột của nó. Nếu không có tên, truy vấn bên ngoài sẽ không biết total_spent thuộc về thực thể nào.

-- Tránh xung đột: Trong các câu lệnh phức tạp (như JOIN nhiều bảng dẫn xuất), việc có Alias giúp phân biệt các cột có cùng tên đến từ các nguồn khác nhau.

-- 2. Thực thi

CREATE DATABASE IF NOT EXISTS HomeWork02_Session07_db;
USE HomeWork02_Session07_db;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name NVARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(18, 2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (student_id, student_name) VALUES 
(1, N'Nguyễn Văn A'),
(2, N'Trần Thị B'),
(3, N'Lê Văn C');

INSERT INTO Payments (payment_id, student_id, amount, payment_date) VALUES 
(101, 1, 6000000, '2023-01-01'),
(102, 1, 5000000, '2023-02-01'),
(103, 2, 8000000, '2023-01-15'),
(104, 3, 12000000, '2023-03-01');

SELECT SUM(total_spent) AS grand_total_from_vips
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;
