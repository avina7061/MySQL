
-- =========================================================
-- CREATE DATABASE
-- =========================================================

CREATE DATABASE Set_Operators;

USE Set_Operators;

-- =========================================================
-- CREATE TABLE A
-- =========================================================

CREATE TABLE Student_A(
    Name VARCHAR(50),
    City VARCHAR(50)
);

-- =========================================================
-- CREATE TABLE B
-- =========================================================

CREATE TABLE Student_B(
    Name VARCHAR(50),
    City VARCHAR(50)
);

-- =========================================================
-- INSERT DATA INTO STUDENT_A
-- =========================================================

INSERT INTO Student_A VALUES
('Aman','Delhi'),
('Aman','Mumbai'),
('Priya','Delhi'),
('Mohit','Pune'),
('Rahul','Patna');

-- =========================================================
-- INSERT DATA INTO STUDENT_B
-- =========================================================

INSERT INTO Student_B VALUES
('Aman','Delhi'),
('Rahul','Patna'),
('Sneha','Mumbai'),
('Riya','Kolkata'),
('Priya','Mumbai');

-- =========================================================
-- VIEW TABLES
-- =========================================================

SELECT * FROM Student_A;

SELECT * FROM Student_B;

-- =========================================================
-- 1. UNION
-- Combines both tables
-- Removes duplicate rows
-- =========================================================

SELECT Name, City
FROM Student_A

UNION

SELECT Name, City
FROM Student_B;

-- =========================================================
-- EXPLANATION
-- Duplicate combinations removed
-- ('Aman','Delhi') appears once
-- ('Rahul','Patna') appears once
-- =========================================================



-- =========================================================
-- 2. UNION ALL
-- Combines both tables
-- Keeps duplicates
-- =========================================================

SELECT Name, City
FROM Student_A

UNION ALL

SELECT Name, City
FROM Student_B;

-- =========================================================
-- EXPLANATION
-- Duplicate rows are NOT removed
-- Faster than UNION
-- =========================================================



-- =========================================================
-- 3. INTERSECT
-- Returns only common rows
-- =========================================================

SELECT Name, City
FROM Student_A
WHERE (Name, City) IN (
    SELECT Name, City
    FROM Student_B
);

-- =========================================================
-- COMMON ROWS
-- ('Aman','Delhi')
-- ('Rahul','Patna')
-- =========================================================



-- =========================================================
-- IMPORTANT
-- Older MySQL versions do not support INTERSECT
-- Use alternative below
-- =========================================================



-- =========================================================
-- INTERSECT ALTERNATIVE IN MYSQL
-- =========================================================
-- INTERSECT is not any query
SELECT Name, City
FROM Student_A
WHERE (Name, City) IN (
    SELECT Name, City
    FROM Student_B
);

-- =========================================================
-- EXPLANATION
-- Checks complete combination:
-- (Name, City)
-- =========================================================



-- =========================================================
-- 4. EXCEPT / MINUS
-- Returns rows present in first table only
-- =========================================================
-- EXCEPT is not any query
SELECT Name, City
FROM Student_A
WHERE (Name, City) NOT IN (
    SELECT Name, City
    FROM Student_B
);

-- =========================================================
-- OUTPUT
-- Rows from Student_A not present in Student_B
-- =========================================================



-- =========================================================
-- IMPORTANT
-- MySQL does not support EXCEPT directly
-- Use alternative below
-- =========================================================



-- =========================================================
-- EXCEPT / MINUS ALTERNATIVE IN MYSQL
-- =========================================================

SELECT Name, City
FROM Student_A
WHERE (Name, City) NOT IN (
    SELECT Name, City
    FROM Student_B
);

-- =========================================================
-- EXPLANATION
-- Removes matching complete combinations
-- =========================================================



-- =========================================================
-- DISTINCT WITH MULTIPLE COLUMNS
-- =========================================================

SELECT DISTINCT Name, City
FROM Student_A;

-- =========================================================
-- DISTINCT checks:
-- (Name, City)
-- complete combination
-- =========================================================



-- =========================================================
-- UNION WITH 3 COLUMNS
-- =========================================================

CREATE TABLE Employee_A(
    Name VARCHAR(50),
    City VARCHAR(50),
    Department VARCHAR(50)
);

CREATE TABLE Employee_B(
    Name VARCHAR(50),
    City VARCHAR(50),
    Department VARCHAR(50)
);

-- =========================================================
-- INSERT DATA
-- =========================================================

INSERT INTO Employee_A VALUES
('Aman','Delhi','IT'),
('Priya','Mumbai','HR'),
('Mohit','Pune','Finance');

INSERT INTO Employee_B VALUES
('Aman','Delhi','IT'),
('Rahul','Patna','Sales'),
('Priya','Mumbai','HR');

-- =========================================================
-- UNION ON 3 COLUMNS
-- =========================================================

SELECT Name, City, Department
FROM Employee_A

UNION

SELECT Name, City, Department
FROM Employee_B;

-- =========================================================
-- SQL checks duplicates using:
-- (Name, City, Department)
-- =========================================================



-- =========================================================
-- UNION ALL ON 3 COLUMNS
-- =========================================================

SELECT Name, City, Department
FROM Employee_A

UNION ALL

SELECT Name, City, Department
FROM Employee_B;



-- =========================================================
-- INTERSECT ALTERNATIVE WITH 3 COLUMNS
-- =========================================================

SELECT Name, City, Department
FROM Employee_A
WHERE (Name, City, Department) IN (
    SELECT Name, City, Department
    FROM Employee_B
);



-- =========================================================
-- EXCEPT ALTERNATIVE WITH 3 COLUMNS
-- =========================================================

SELECT Name, City, Department
FROM Employee_A
WHERE (Name, City, Department) NOT IN (
    SELECT Name, City, Department
    FROM Employee_B
);



-- =========================================================
-- IMPORTANT RULES
-- =========================================================

-- Both SELECT queries must have:
-- 1. Same number of columns
-- 2. Similar data types
-- 3. Same order of columns



-- =========================================================
-- CORRECT QUERY
-- =========================================================

SELECT Name, City
FROM Student_A

UNION

SELECT Name, City
FROM Student_B;



-- =========================================================
-- WRONG QUERY
-- =========================================================

-- ERROR: Different number of columns

-- SELECT Name, City
-- FROM Student_A

-- UNION

-- SELECT Name
-- FROM Student_B;



-- =========================================================
-- PRACTICE QUERIES
-- =========================================================

-- Find all unique students

SELECT Name
FROM Student_A

UNION

SELECT Name
FROM Student_B;



-- Find duplicate/common students

SELECT Name
FROM Student_A
WHERE Name IN (
    SELECT Name
    FROM Student_B
);



-- Find students present only in Student_A

SELECT Name
FROM Student_A
WHERE Name NOT IN (
    SELECT Name
    FROM Student_B
);



-- Count total rows after UNION ALL

SELECT COUNT(*)
FROM (
    SELECT Name, City
    FROM Student_A

    UNION ALL

    SELECT Name, City
    FROM Student_B
) AS temp;

