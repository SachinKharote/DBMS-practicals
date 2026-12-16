-- Practical 9: Transaction control (COMMIT, ROLLBACK, SAVEPOINT)
CREATE DATABASE Practical9;
USE Practical9;

CREATE TABLE Bank (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50),
    balance DECIMAL(10,2)
) ENGINE = InnoDB;

INSERT INTO Bank VALUES
(1, 'Sachin', 50000),
(2, 'Rahul', 40000),
(3, 'Amit', 30000);

SELECT * FROM Bank;

-- COMMIT: permanently save the transaction
START TRANSACTION;

UPDATE Bank
SET balance = balance - 5000
WHERE account_id = 1;

UPDATE Bank
SET balance = balance + 5000
WHERE account_id = 2;

COMMIT;
SELECT * FROM Bank;

-- ROLLBACK: undo the current transaction
START TRANSACTION;

UPDATE Bank
SET balance = balance - 10000
WHERE account_id = 1;

ROLLBACK;
SELECT * FROM Bank;

-- SAVEPOINT and partial rollback
START TRANSACTION;

UPDATE Bank
SET balance = balance + 1000
WHERE account_id = 1;

SAVEPOINT sp1;

UPDATE Bank
SET balance = balance + 2000
WHERE account_id = 2;

SAVEPOINT sp2;

UPDATE Bank
SET balance = balance + 3000
WHERE account_id = 3;

ROLLBACK TO sp1;
COMMIT;

SELECT * FROM Bank;

-- BACKUP AND RECOVERY (performed through MySQL Workbench, not SQL):
-- Backup: Server > Data Export > select schema > Export to Self-Contained File > Start Export.
-- Recovery: Server > Data Import > Import from Self-Contained File > select file > Start Import.
