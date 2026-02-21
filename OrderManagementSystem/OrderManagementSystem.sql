-- ============================================
-- ORDER MANAGEMENT SYSTEM
-- SQL Server Database Script
-- ============================================

-- Create Database
CREATE DATABASE OrderManagementDB;
GO

USE OrderManagementDB;
GO

-- ============================================
-- TABLE CREATION
-- ============================================

-- Customers Table
CREATE TABLE Customers (
    CustomerId INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Phone NVARCHAR(15),
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- Products Table
CREATE TABLE Products (
    ProductId INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

-- Orders Table
CREATE TABLE Orders (
    OrderId INT PRIMARY KEY IDENTITY(1,1),
    CustomerId INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

-- OrderItems Table
CREATE TABLE OrderItems (
    OrderItemId INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);

-- Payments Table
CREATE TABLE Payments (
    PaymentId INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT UNIQUE,
    PaymentDate DATETIME DEFAULT GETDATE(),
    Amount DECIMAL(10,2),
    PaymentMethod NVARCHAR(50),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId)
);

-- ============================================
-- SAMPLE DATA INSERTION
-- ============================================

INSERT INTO Customers (FullName, Email, Phone)
VALUES
('Suraj Yadu', 'suraj@email.com', '9999999991'),
('Rahul Sharma', 'rahul@email.com', '9999999992'),
('Amit Verma', 'amit@email.com', '9999999993'),
('Priya Singh', 'priya@email.com', '9999999994'),
('Neha Gupta', 'neha@email.com', '9999999995');

INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Laptop', 60000, 10),
('Mouse', 500, 100),
('Keyboard', 1500, 50),
('Monitor', 12000, 20),
('Headphones', 2000, 40);

INSERT INTO Orders (CustomerId, OrderDate, Status)
VALUES
(1, DATEADD(DAY,-5,GETDATE()), 'Completed'),
(1, DATEADD(DAY,-20,GETDATE()), 'Completed'),
(2, DATEADD(DAY,-10,GETDATE()), 'Completed'),
(3, DATEADD(DAY,-40,GETDATE()), 'Completed'),
(4, DATEADD(DAY,-2,GETDATE()), 'Pending'),
(5, DATEADD(DAY,-15,GETDATE()), 'Completed'),
(2, DATEADD(DAY,-3,GETDATE()), 'Completed'),
(3, DATEADD(DAY,-7,GETDATE()), 'Completed'),
(4, DATEADD(DAY,-25,GETDATE()), 'Completed'),
(5, DATEADD(DAY,-1,GETDATE()), 'Pending');

INSERT INTO OrderItems (OrderId, ProductId, Quantity)
VALUES
(1,1,1),(1,2,2),
(2,3,1),
(3,1,1),
(4,4,1),
(5,5,2),
(6,2,5),
(7,3,2),
(8,1,1),
(9,4,1),
(10,5,3);

INSERT INTO Payments (OrderId, Amount, PaymentMethod)
VALUES
(1,61000,'Card'),
(2,1500,'UPI'),
(3,60000,'Card'),
(4,12000,'Cash'),
(6,2500,'UPI'),
(7,3000,'Card'),
(8,60000,'Card'),
(9,12000,'Cash');

-- ============================================
-- REQUIRED QUERIES
-- ============================================

-- 1. Top 3 Customers by Orders
SELECT TOP 3 
    C.FullName,
    COUNT(O.OrderId) AS TotalOrders
FROM Customers C
JOIN Orders O ON C.CustomerId = O.CustomerId
GROUP BY C.FullName
ORDER BY TotalOrders DESC;

-- 2. Orders in Last 30 Days
SELECT *
FROM Orders
WHERE OrderDate >= DATEADD(DAY,-30,GETDATE());

-- 3. Total Revenue per Product
SELECT 
    P.ProductName,
    SUM(OI.Quantity * P.Price) AS TotalRevenue
FROM OrderItems OI
JOIN Products P ON OI.ProductId = P.ProductId
GROUP BY P.ProductName
ORDER BY TotalRevenue DESC;