-- Practical 8: Database, users, roles, GRANT and REVOKE
-- Run using a MySQL account with administrative privileges.
CREATE DATABASE Practical8;
USE Practical8;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

CREATE USER 'student'@'localhost'
IDENTIFIED BY 'Student@123';

CREATE ROLE 'manager';

GRANT SELECT, INSERT, UPDATE
ON Practical8.*
TO 'manager';

GRANT 'manager'
TO 'student'@'localhost';

SET DEFAULT ROLE 'manager'
TO 'student'@'localhost';

GRANT DELETE
ON Practical8.*
TO 'student'@'localhost';

SHOW GRANTS FOR 'student'@'localhost';

REVOKE DELETE
ON Practical8.*
FROM 'student'@'localhost';

REVOKE 'manager'
FROM 'student'@'localhost';

SHOW GRANTS FOR 'student'@'localhost';

DROP USER 'student'@'localhost';
DROP ROLE 'manager';

SHOW DATABASES;
