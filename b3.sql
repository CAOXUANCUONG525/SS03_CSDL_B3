-- Input (dữ liệu cần quét):
-- Bảng: CUSTOMERS
-- Các cột cần dùng để lọc:
-- City
-- LastPurchaseDate
-- Email
-- Status
-- Output (kết quả cần trả):
-- Chỉ cần:
-- FullName
-- Email
-- Vì sao không dùng SELECT *?
-- Bảng có hàng chục cột, hàng triệu bản ghi → lấy toàn bộ dữ liệu là dư thừa
-- Không đúng yêu cầu vì sếp chỉ cần 2 cột
-- Cần lọc theo các điều kiện:
-- Khách hàng ở Hà Nội
-- Không mua hàng hơn 6 tháng
-- → Trước ngày: 2025-10-01
-- Có Email (loại NULL)
-- Tài khoản đang hoạt động (Status = 'Active')
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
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

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = N'Hà Nội'
    AND LastPurchaseDate < '2025-10-01'
    AND Email IS NOT NULL
    AND Status = 'Active';