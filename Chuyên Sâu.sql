CREATE DATABASE listna;
USE listna;

-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),    -- Trạng thái tài khoản (Active, Locked...)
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

-- Phân tích code: Xác định input ở bảng Customers, Output trả ra Column fullname và email.
-- Việc sử dụng lệnh SELECT * trong trường hợp này lại là một sai lầm làm nghẽn cổ chai hệ thống vì nó làm lãng phí tài nguyên vì hệ thống phải đọc toàn bộ dữ liệu từ ổ cứng vào bộ nhớ (RAM), bao gồm cả những cột không cần thiết (Địa chỉ, Ngày sinh, Giới tính...).
SELECT FullName, Email FROM CUSTOMERS
WHERE City = 'Hà Nội' AND Status = 'Active' AND Email IS NOT NULL AND LastPurchaseDate < '2025-10-01';