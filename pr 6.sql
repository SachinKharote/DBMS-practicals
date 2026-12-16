-- Practical 6: SQL Joins
CREATE DATABASE Practical6;
USE Practical6;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    account_type VARCHAR(30),
    balance DECIMAL(10,2),
    customer_id INT
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    amount DECIMAL(10,2),
    account_id INT
);

INSERT INTO Customer VALUES
(1, 'Sachin'),
(2, 'Rahul'),
(3, 'Priya');

INSERT INTO Account VALUES
(101, 'Savings', 50000, 1),
(102, 'Current', 75000, 2),
(103, 'Savings', 30000, 1);

INSERT INTO Transactions VALUES
(201, 5000, 101),
(202, 3000, 102),
(203, 2000, 103);

-- INNER JOIN
SELECT Customer.customer_name, Account.account_type
FROM Customer
INNER JOIN Account
ON Customer.customer_id = Account.customer_id;

-- LEFT JOIN
SELECT Customer.customer_name, Account.account_type
FROM Customer
LEFT JOIN Account
ON Customer.customer_id = Account.customer_id;

-- RIGHT JOIN
SELECT Customer.customer_name, Account.account_type
FROM Customer
RIGHT JOIN Account
ON Customer.customer_id = Account.customer_id;

-- CROSS JOIN
SELECT Customer.customer_name, Account.account_type
FROM Customer
CROSS JOIN Account;

-- NATURAL JOIN (common column: customer_id)
SELECT *
FROM Customer
NATURAL JOIN Account;

-- SELF JOIN
SELECT A.customer_name, B.customer_name
FROM Customer A
JOIN Customer B
ON A.customer_id <> B.customer_id;

-- FULL OUTER JOIN simulation in MySQL (LEFT + RIGHT JOIN)
SELECT Customer.customer_name, Account.account_type
FROM Customer
LEFT JOIN Account
ON Customer.customer_id = Account.customer_id
UNION
SELECT Customer.customer_name, Account.account_type
FROM Customer
RIGHT JOIN Account
ON Customer.customer_id = Account.customer_id;

-- Three-table JOIN
SELECT Customer.customer_name, Account.account_type, Transactions.amount
FROM Customer
JOIN Account
ON Customer.customer_id = Account.customer_id
JOIN Transactions
ON Account.account_id = Transactions.account_id;
