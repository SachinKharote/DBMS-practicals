-- Practical 10: Views and Indexes
CREATE DATABASE Practical10;
USE Practical10;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100)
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

INSERT INTO Customers VALUES
(1, 'Sachin', 'sachin@gmail.com'),
(2, 'Rahul', 'rahul@gmail.com'),
(3, 'Priya', 'priya@gmail.com');

INSERT INTO Products VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1500);

INSERT INTO Orders VALUES
(201, 1, '2026-12-01'),
(202, 2, '2026-12-02'),
(203, 1, '2026-12-03');

-- Create and display a simple view
CREATE VIEW Product_View AS
SELECT product_id, product_name, price
FROM Products;

SELECT * FROM Product_View;

-- Create and display a conditional view
CREATE VIEW Expensive_Products AS
SELECT * FROM Products
WHERE price > 1000;

SELECT * FROM Expensive_Products;

-- Create and display a view using JOIN
CREATE VIEW Customer_Orders AS
SELECT Customers.customer_name, Orders.order_id, Orders.order_date
FROM Customers
JOIN Orders ON Customers.customer_id = Orders.customer_id;

SELECT * FROM Customer_Orders;

-- Update through a simple updatable view
UPDATE Product_View
SET price = 550
WHERE product_id = 102;

-- Create indexes
CREATE INDEX idx_product_name ON Products(product_name);
CREATE INDEX idx_product_price ON Products(price);
CREATE UNIQUE INDEX idx_customer_email ON Customers(email);

SHOW INDEX FROM Products;
SHOW INDEX FROM Customers;

-- Search using indexed column
SELECT * FROM Products WHERE product_name = 'Laptop';

-- Drop an index and a view
DROP INDEX idx_product_price ON Products;
DROP VIEW Product_View;

SHOW FULL TABLES WHERE Table_type = 'VIEW';
