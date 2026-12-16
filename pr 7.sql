-- Practical 7: Search conditions, summary queries and subqueries
CREATE DATABASE Practical7;
USE Practical7;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);

INSERT INTO Customers VALUES
(1, 'Sachin', 'Pune'),
(2, 'Rahul', 'Mumbai'),
(3, 'Priya', 'Pune'),
(4, 'Amit', 'Nagpur');

INSERT INTO Products VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1500),
(104, 'Monitor', 12000);

INSERT INTO Orders VALUES
(201, 1, '2026-12-01'),
(202, 2, '2026-12-02'),
(203, 3, '2026-12-03');

-- Search conditions
SELECT * FROM Products WHERE price > 1000;
SELECT * FROM Products WHERE price > 1000 AND price < 20000;
SELECT * FROM Customers WHERE city = 'Pune' OR city = 'Mumbai';
SELECT * FROM Products WHERE price BETWEEN 500 AND 15000;
SELECT * FROM Customers WHERE customer_name LIKE 'S%';
SELECT * FROM Customers WHERE city IN ('Pune', 'Mumbai');
SELECT * FROM Customers WHERE city IS NULL;
SELECT * FROM Products ORDER BY price DESC;

-- Summary queries
SELECT COUNT(*) FROM Products;
SELECT AVG(price) FROM Products;
SELECT SUM(price) FROM Products;

-- Scalar subquery
SELECT product_name, price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

-- IN subquery
SELECT customer_name
FROM Customers
WHERE customer_id IN (SELECT customer_id FROM Orders);

-- EXISTS subquery
SELECT customer_name
FROM Customers C
WHERE EXISTS (
    SELECT 1 FROM Orders O
    WHERE O.customer_id = C.customer_id
);

-- NOT EXISTS subquery
SELECT customer_name
FROM Customers C
WHERE NOT EXISTS (
    SELECT 1 FROM Orders O
    WHERE O.customer_id = C.customer_id
);
