CREATE DATABASE bai3;
USE bai3;

-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),   -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); -- Lỗi: Sai thành phố

SELECT * FROM CUSTOMERS WHERE LastPurchaseDate < '2025-10-01' AND Status = 'Active' AND City = 'Hà Nội' AND Email != TRUE;

-- Input cần quét ở bảng CUSTOMERS , output trả ra những cột : CustomerID , FullName , Email , City , LastPurchaseDate , Status , Gender , DateOfBirth , Points , Address
-- SELECT * có thể lúc đầu chỉ viết không có lọc dữ liệu theo điều kiện 
--  : lấy ngày 01/04/2026 trừ đi 6 tháng rồi xét điều kiện là cho LastPurchaseDate < ngày vừa được trừ 
--  : nếu những tài khoản nào có status là Active thì hiển thị 
--  : nếu những tài khoản nào có City là Hà nội thì hiển thị 
--  : Nếu email khác TRUE(vì trong sql NULL trả về TRUE còn NOT NULL trả về FALSE nên mới xét khác TRUE hoặc = FALSE) thì hiển thị