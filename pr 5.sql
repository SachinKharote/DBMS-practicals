-- Practical 5: Simple queries, aggregate, GROUP BY, HAVING,
-- date, string and mathematical functions
CREATE DATABASE Practical5;
USE Practical5;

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
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES
(1, 'Sachin', 'Pune'),
(2, 'Rahul', 'Mumbai'),
(3, 'Priya', 'Pune');

INSERT INTO Products VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1500);

INSERT INTO Orders VALUES
(201, 1, '2026-12-01'),
(202, 2, '2026-12-02'),
(203, 1, '2026-12-03');

INSERT INTO Order_Items VALUES
(1, 201, 101, 1),
(2, 201, 102, 2),
(3, 202, 103, 1),
(4, 203, 102, 3);

-- Simple SELECT queries
SELECT * FROM Products;
SELECT product_name, price FROM Products;

-- Aggregate functions
SELECT COUNT(*) FROM Products;
SELECT SUM(price) FROM Products;
SELECT AVG(price) FROM Products;
SELECT MAX(price) FROM Products;
SELECT MIN(price) FROM Products;

-- GROUP BY and HAVING
SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;

SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city
HAVING COUNT(*) > 1;

-- Date functions
SELECT CURDATE();
SELECT NOW();
SELECT YEAR(order_date) FROM Orders;
SELECT MONTH(order_date) FROM Orders;
SELECT DAY(order_date) FROM Orders;
SELECT DATEDIFF(CURDATE(), order_date) FROM Orders;

-- String functions
SELECT UPPER(customer_name) FROM Customers;
SELECT LOWER(customer_name) FROM Customers;
SELECT LENGTH(customer_name) FROM Customers;
SELECT CONCAT(customer_name, ' - ', city) FROM Customers;
SELECT SUBSTRING(customer_name, 1, 3) FROM Customers;

-- Mathematical functions
SELECT ROUND(25.678, 2);
SELECT CEIL(25.3);
SELECT FLOOR(25.9);
SELECT ABS(-50);
SELECT MOD(10, 3);
