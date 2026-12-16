-- Practical 2: DDL Commands (CREATE, ALTER, DROP)
CREATE DATABASE Practical2;
USE Practical2;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT
);

INSERT INTO Student VALUES
(1, 'Sachin', 21),
(2, 'Rahul', 20);

ALTER TABLE Student ADD email VARCHAR(100);
ALTER TABLE Student MODIFY student_name VARCHAR(100);
ALTER TABLE Student RENAME COLUMN age TO student_age;

DESCRIBE Student;
SELECT * FROM Student;

DROP TABLE Student;
SHOW TABLES;
