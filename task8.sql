CREATE DATABASE student;
USE student;
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_mode VARCHAR(30),
    amount DECIMAL(10,2)
);

INSERT INTO Customer VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Madurai'),
(3, 'Kumar', 'Salem'),
(4, 'Divya', 'Trichy');

INSERT INTO Product VALUES
(101, 'Laptop', 50000),
(102, 'Mobile', 20000),
(103, 'Keyboard', 1000);

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2026-10-01'),
(1002, 2, 102, 2, '2026-10-02'),
(1003, 1, 103, 1, '2026-10-03'),
(1004, 3, 101, 1, '2026-10-04');

INSERT INTO Payment VALUES
(501, 1001, 'UPI', 50000),
(502, 1002, 'Cash', 40000),
(503, 1003, 'Card', 1000);

SELECT C.customer_name, P.product_name, O.order_id,
       O.quantity, Pay.payment_mode, Pay.amount
FROM Customer C
INNER JOIN Orders O ON C.customer_id = O.customer_id
INNER JOIN Product P ON O.product_id = P.product_id
INNER JOIN Payment Pay ON O.order_id = Pay.order_id;

SELECT C.customer_name, O.order_id
FROM Customer C
LEFT JOIN Orders O ON C.customer_id = O.customer_id;

SELECT C.customer_name, O.order_id
FROM Orders O
RIGHT JOIN Customer C ON O.customer_id = C.customer_id;

SELECT O.order_id, C.customer_name, P.product_name,
       O.quantity, P.price, Pay.payment_mode, Pay.amount
FROM Orders O
JOIN Customer C ON O.customer_id = C.customer_id
JOIN Product P ON O.product_id = P.product_id
LEFT JOIN Payment Pay ON O.order_id = Pay.order_id;

SELECT C.customer_name, P.product_name,
       O.quantity, O.order_date
FROM Customer C
JOIN Orders O ON C.customer_id = O.customer_id
JOIN Product P ON O.product_id = P.product_id
ORDER BY C.customer_name;

SELECT C.customer_name,
       COUNT(O.order_id) AS total_orders,
       SUM(O.quantity * P.price) AS total_purchase
FROM Customer C
LEFT JOIN Orders O ON C.customer_id = O.customer_id
LEFT JOIN Product P ON O.product_id = P.product_id
GROUP BY C.customer_id, C.customer_name;
