CREATE DATABASE SalesDB;
USE SalesDB;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
INSERT INTO Customers VALUES
(1, 'Ravi', 'Chennai'),
(2, 'Arun', 'Madurai'),
(3, 'Priya', 'Coimbatore'),
(4, 'Kumar', 'Chennai');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mouse', 'Accessories', 500),
(103, 'Mobile', 'Electronics', 20000),
(104, 'Keyboard', 'Accessories', 1000);

INSERT INTO Sales VALUES
(1, 1, 101, 1, 50000),
(2, 2, 102, 2, 1000),
(3, 3, 103, 1, 20000),
(4, 1, 104, 2, 2000),
(5, 4, 101, 1, 50000),
(6, 2, 103, 1, 20000);
SELECT COUNT(*) AS TotalSales FROM Sales;

SELECT SUM(TotalAmount) AS TotalRevenue FROM Sales;

SELECT AVG(TotalAmount) AS AverageSales FROM Sales;

SELECT MIN(TotalAmount) AS MinimumSale FROM Sales;

SELECT MAX(TotalAmount) AS MaximumSale FROM Sales;
SELECT 
    COUNT(*) AS TotalOrders,
    SUM(Quantity) AS TotalQuantity,
    SUM(TotalAmount) AS TotalSales
FROM Sales;
SELECT 
    C.CustomerName,
    SUM(S.TotalAmount) AS TotalPurchase
FROM Customers C
JOIN Sales S
ON C.CustomerID = S.CustomerID
GROUP BY C.CustomerName
ORDER BY TotalPurchase DESC;
SELECT 
    P.ProductName,
    SUM(S.Quantity) AS TotalSold
FROM Products P
JOIN Sales S
ON P.ProductID = S.ProductID
GROUP BY P.ProductName
ORDER BY TotalSold DESC;
SELECT 
    P.Category,
    SUM(S.TotalAmount) AS CategorySales,
    SUM(S.Quantity) AS TotalQuantity
FROM Products P
JOIN Sales S
ON P.ProductID = S.ProductID
GROUP BY P.Category;
