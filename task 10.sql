CREATE DATABASE RetailManagementDB;

USE RetailManagementDB;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Mouse', 'Accessories', 500),
(3, 'Keyboard', 'Accessories', 1000),
(4, 'Mobile', 'Electronics', 20000),
(5, 'Monitor', 'Electronics', 15000);

INSERT INTO Customers VALUES
(101, 'Ravi', 'Chennai'),
(102, 'Arun', 'Coimbatore'),
(103, 'Priya', 'Madurai'),
(104, 'Kumar', 'Chennai');

INSERT INTO Orders VALUES
(1, 101, 1, 2),
(2, 102, 2, 5),
(3, 103, 3, 3),
(4, 101, 4, 1),
(5, 104, 5, 2),
(6, 102, 1, 1);
SELECT ProductName, Price
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);
SELECT ProductName, Category, Price
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);
SELECT c.CustomerName,
       SUM(o.Quantity * p.Price) AS TotalPurchase
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(o.Quantity * p.Price) = (
    SELECT MAX(TotalAmount)
    FROM (
        SELECT SUM(o2.Quantity * p2.Price) AS TotalAmount
        FROM Orders o2
        JOIN Products p2
        ON o2.ProductID = p2.ProductID
        GROUP BY o2.CustomerID
    ) AS CustomerSales
);
SELECT c.CustomerName,
       SUM(o.Quantity * p.Price) AS TotalSales
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName;
SELECT ProductName, Price
FROM Products
WHERE Price = (
    SELECT MAX(Price)
    FROM Products
);
SELECT ProductName
FROM Products
WHERE ProductID IN (
    SELECT ProductID
    FROM Orders
);
SELECT CustomerName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
);
SELECT p.Category,
       SUM(o.Quantity * p.Price) AS TotalSales
FROM Products p
JOIN Orders o ON p.ProductID = o.ProductID
GROUP BY p.Category;
SELECT
    p.Category,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.Quantity) AS TotalQuantity,
    SUM(o.Quantity * p.Price) AS TotalRevenue,
    AVG(p.Price) AS AveragePrice
FROM Products p
JOIN Orders o ON p.ProductID = o.ProductID
GROUP BY p.Category
ORDER BY TotalRevenue DESC;
