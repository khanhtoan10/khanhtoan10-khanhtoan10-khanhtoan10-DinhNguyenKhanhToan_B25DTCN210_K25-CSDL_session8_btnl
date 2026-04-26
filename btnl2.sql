DROP DATABASE IF EXISTS btnl;
USE btnl;

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(200),
    Price DECIMAL(18,2),
    StockQuantity INT,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(200),
    Address VARCHAR(500),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATETIME,
    Status VARCHAR(50),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(18,2),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

INSERT INTO Category (CategoryID, CategoryName) VALUES
(1, 'Nước giải khát'), (2, 'Đồ ăn nhanh');

INSERT INTO Product (ProductID, ProductName, Price, StockQuantity, CategoryID) VALUES
(101, 'Trà xanh không độ', 12000, 50, 1),
(102, 'Coca Cola', 10000, 100, 1),
(103, 'Sting dâu', 15000, 0, 1),
(104, 'Bánh mì thịt', 25000, 10, 2);

INSERT INTO Customer (CustomerID, FullName, Address, Email, PhoneNumber) VALUES
(1, 'Nguyễn Văn An', 'Thanh Xuân, Hà Nội', 'an@gmail.com', '0912'),
(2, 'Trần Bình', 'Cầu Giấy, Hà Nội', 'binh@gmail.com', '0987'),
(3, 'Lê Đức', 'Đà Nẵng', 'duc@gmail.com', '0944');

INSERT INTO Orders (OrderID, OrderDate, Status, CustomerID) VALUES
(501, '2026-04-20 10:30:00', 'Đã giao', 1),
(502, '2026-04-25 15:45:00', 'Đang xử lý', 2);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice) VALUES
(501, 101, 2, 12000),
(502, 102, 5, 10000);

SELECT p.ProductID, p.ProductName, p.Price, p.StockQuantity
FROM Product p
JOIN Category c ON p.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Nước giải khát'
  AND p.Price BETWEEN 10000 AND 50000
  AND p.StockQuantity > 0;

SELECT *
FROM Customer
WHERE FullName LIKE 'Nguyễn %'
   OR Address LIKE '%Hà Nội%';

SELECT o.OrderID, o.OrderDate, o.Status, c.FullName AS CustomerName
FROM Orders o
JOIN Customer c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate DESC;

SELECT 
    c.FullName AS CustomerName, 
    o.OrderDate, 
    p.ProductName, 
    od.Quantity, 
    od.UnitPrice,
    (od.Quantity * od.UnitPrice) AS TotalPrice
FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Customer c ON o.CustomerID = c.CustomerID
JOIN Product p ON od.ProductID = p.ProductID;

SELECT c.CustomerID, c.FullName, c.Email, c.PhoneNumber
FROM Customer c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;