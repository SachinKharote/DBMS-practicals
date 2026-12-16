-- PRACTICAL 1B: ONLINE BANKING SYSTEM
-- Aim: Draw an E-R model and convert entities/relationships into relational tables.
--
-- E-R MODEL (text representation):
--
-- [CUSTOMER] 1 -------- owns -------- N [ACCOUNT]
--   customer_id (PK)                    account_id (PK)
--   name                                customer_id (FK)
--   email                               balance
--                                           |
-- [ACCOUNT] 1 -------- has -------- N [TRANSACTION]
--                                      transaction_id (PK)
--                                      account_id (FK)
--                                      amount
--                                      type
--                                      timestamp
--
-- CARDINALITY:
-- 1. One Customer can own many Accounts (1:M).
-- 2. One Account can have many Transactions (1:M).
--
-- RELATIONAL MAPPING:
-- CUSTOMERS(customer_id PK, name, email)
-- ACCOUNTS(account_id PK, customer_id FK, balance)
-- TRANSACTIONS(transaction_id PK, account_id FK, amount, type, timestamp)
--
-- Run this script in MySQL Workbench.

CREATE DATABASE IF NOT EXISTS BankingDB;
USE BankingDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    balance DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    `type` VARCHAR(30) NOT NULL,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- SAMPLE DATA
INSERT INTO Customers VALUES
(1, 'Aarav Sharma', 'aarav@example.com'),
(2, 'Diya Patil', 'diya@example.com');

INSERT INTO Accounts VALUES
(1001, 1, 25000.00),
(1002, 1, 12500.00),
(1003, 2, 18000.00);

INSERT INTO Transactions
(transaction_id, account_id, amount, `type`)
VALUES
(5001, 1001, 2000.00, 'Deposit'),
(5002, 1001, 500.00, 'Withdrawal'),
(5003, 1002, 1500.00, 'Deposit'),
(5004, 1003, 3000.00, 'Withdrawal');

-- VERIFY THE RELATIONAL TABLES
SELECT * FROM Customers;
SELECT * FROM Accounts;
SELECT * FROM Transactions;

-- JOIN QUERY TO VIEW CUSTOMER, ACCOUNT AND TRANSACTION DETAILS
SELECT
    c.customer_id,
    c.name,
    c.email,
    a.account_id,
    a.balance,
    t.transaction_id,
    t.amount,
    t.`type`,
    t.`timestamp`
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
ORDER BY c.customer_id, a.account_id, t.transaction_id;
