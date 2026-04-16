/*
Input cần quét: Bảng CUSTOMERS.
Output cần trả ra: Chỉ những cột phục vụ cho báo cáo quản lý khách hàng, VD:
CustomerID (định danh duy nhất)
FullName (tên khách hàng)
Email (liên hệ)
City (thành phố)
LastPurchaseDate (ngày mua cuối cùng)
Status
Chọn select thì nó sẽ quét toàn bộ  kể cả những cột không cần thiết nghẽn hệ thống
*/
Create database bt3;
use bt3;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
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
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'),
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');

SELECT 
    CustomerID,
    FullName,
    Email,
    City,
    LastPurchaseDate,
    Status
FROM CUSTOMERS
WHERE 
    Email IS NOT NULL
    AND Status = 'Active'
    AND City = N'Hà Nội'
    AND LastPurchaseDate <= DATEADD(DAY, -180, GETDATE());
