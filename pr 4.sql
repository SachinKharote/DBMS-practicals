-- Practical 4: DML Commands (INSERT, UPDATE, DELETE)
CREATE DATABASE Practical4;
USE Practical4;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(1, 'Sachin', 'IT', 30000),
(2, 'Rahul', 'HR', 25000),
(3, 'Amit', 'IT', 35000),
(4, 'Priya', 'Finance', 28000);

SELECT * FROM Employee;

UPDATE Employee
SET salary = 40000
WHERE emp_id = 1;

UPDATE Employee
SET salary = salary + 5000
WHERE department = 'IT';

SELECT * FROM Employee;

DELETE FROM Employee
WHERE emp_id = 4;

SELECT * FROM Employee;
