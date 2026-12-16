-- Practical 3: View databases/tables; UPDATE and DELETE records
CREATE DATABASE Practical3;
USE Practical3;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO Student VALUES
(1, 'Sachin', 'Pune'),
(2, 'Rahul', 'Mumbai'),
(3, 'Amit', 'Nagpur');

SHOW DATABASES;
USE Practical3;
SHOW TABLES;
DESCRIBE Student;
SELECT * FROM Student;

UPDATE Student
SET city = 'Nashik'
WHERE student_id = 2;

SELECT * FROM Student;

DELETE FROM Student
WHERE student_id = 3;

SELECT * FROM Student;
