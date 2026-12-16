-- Practical 1B: Online Banking System
CREATE DATABASE BankingDB;
USE BankingDB;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(15)
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    account_type VARCHAR(30),
    balance DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    transaction_type VARCHAR(30),
    amount DECIMAL(10,2),
    transaction_date DATE,
    account_id INT,
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

-- Relationships:
-- Customer to Account: One-to-Many (1:M)
-- Account to Transactions: One-to-Many (1:M)
