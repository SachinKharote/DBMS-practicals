-- PRACTICAL 1A: COLLEGE MANAGEMENT SYSTEM
-- Aim: Draw an E-R model and convert entities/relationships into relational tables.
--
-- E-R MODEL (text representation):
--
-- [DEPARTMENT] 1 -------- has -------- N [STUDENT]
--      |                                  |
--   dept_id (PK)                      student_id (PK)
--   dept_name                         student_name
--                                     dept_id (FK)
--
-- [STUDENT] 1 -------- N [ENROLLMENT] N -------- 1 [COURSE]
--                              |
--                         student_id (PK, FK)
--                         course_id  (PK, FK)
--                                      [COURSE]
--                                      course_id (PK)
--                                      course_name
--
-- CARDINALITY:
-- 1. One Department can have many Students (1:M).
-- 2. One Student can enroll in many Courses and one Course can have
--    many Students (M:N). The M:N relationship is resolved using ENROLLMENT.
--
-- RELATIONAL MAPPING:
-- DEPARTMENT(dept_id PK, dept_name)
-- STUDENT(student_id PK, student_name, dept_id FK)
-- COURSE(course_id PK, course_name)
-- ENROLLMENT(student_id PK/FK, course_id PK/FK)
--
-- Run this script in MySQL Workbench.

CREATE DATABASE IF NOT EXISTS CollegeDB;
USE CollegeDB;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- SAMPLE DATA
INSERT INTO Department VALUES
(1, 'Computer Engineering'),
(2, 'Information Technology');

INSERT INTO Student VALUES
(101, 'Aarav', 1),
(102, 'Diya', 1),
(103, 'Kabir', 2);

INSERT INTO Course VALUES
(201, 'Database Management Systems'),
(202, 'Computer Networks'),
(203, 'Operating Systems');

INSERT INTO Enrollment VALUES
(101, 201),
(101, 202),
(102, 201),
(103, 203);

-- VERIFY THE RELATIONAL TABLES
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- JOIN QUERY TO VIEW STUDENT, DEPARTMENT AND COURSE DETAILS
SELECT
    s.student_id,
    s.student_name,
    d.dept_name,
    c.course_name
FROM Student s
JOIN Department d ON s.dept_id = d.dept_id
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_id;
