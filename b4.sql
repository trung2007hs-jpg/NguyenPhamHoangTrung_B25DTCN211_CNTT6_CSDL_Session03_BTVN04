-- 1. TẠO DATABASE
CREATE DATABASE bai4;
USE bai4;

-- 2. TẠO TABLE (SOFT DELETE)
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY auto_increment,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDeleted BIT DEFAULT 0
);

-- 3. INSERT DỮ LIỆU MẪU
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status)
VALUES
(N'Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
(N'Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled'),
(N'Lê Văn C', '2024-05-09', 850000, 'Completed');

-- 4. SOFT DELETE: ĐÁNH DẤU ĐƠN HỦY
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- 5. TRUY VẤN CHO ỨNG DỤNG (CHỈ ĐƠN HỢP LỆ)
SELECT *
FROM ORDERS
WHERE IsDeleted = 0;

-- 6. TRUY VẤN CHO KẾ TOÁN (XEM ĐƠN HỦY)
SELECT *
FROM ORDERS
WHERE Status = 'Canceled';