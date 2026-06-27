
-- =========================================================
-- CREATE DATABASE
-- =========================================================

CREATE DATABASE Join_Practice;

USE Join_Practice;

-- =========================================================
-- CREATE DEPARTMENT TABLE
-- =========================================================

CREATE TABLE Department(
    Dept_Id INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

-- =========================================================
-- CREATE EMPLOYEE TABLE
-- =========================================================

CREATE TABLE Employee(
    Emp_Id INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary INT,
    Dept_Id INT,
    Manager_Id INT
);

-- =========================================================
-- INSERT DATA INTO DEPARTMENT
-- =========================================================

INSERT INTO Department VALUES
(101,'IT'),
(102,'HR'),
(103,'Sales'),
(104,'Finance');

-- =========================================================
-- INSERT DATA INTO EMPLOYEE
-- =========================================================

INSERT INTO Employee VALUES
(1,'Aman',60000,101,NULL),
(2,'Priya',45000,102,1),
(3,'Mohit',80000,101,1),
(4,'Riya',50000,NULL,2),
(5,'Arjun',40000,105,3);

-- =========================================================
-- VIEW TABLES
-- =========================================================

SELECT * FROM Employee;

SELECT * FROM Department;

-- =========================================================
-- 1. INNER JOIN
-- Returns only matching rows
-- =========================================================

SELECT Employee.Name, Department.Dept_Name
FROM Employee
INNER JOIN Department
ON Employee.Dept_Id = Department.Dept_Id;

-- =========================================================
-- INNER JOIN USING ALIAS
-- e = Employee
-- d = Department
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- INNER JOIN WITH MULTIPLE COLUMNS
-- =========================================================

SELECT e.Name, e.Salary, d.Dept_Name,d.dept_id
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- INNER JOIN WITH WHERE
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
WHERE e.Salary > 50000;

-- =========================================================
-- 2. LEFT JOIN
-- Returns all rows from left table
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- LEFT JOIN WITH SALARY
-- =========================================================

SELECT e.Name, e.Salary, d.Dept_Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- EMPLOYEES WITHOUT DEPARTMENT
-- =========================================================

SELECT e.Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_Id = d.Dept_Id
WHERE d.Dept_Id IS NULL;

-- =========================================================
-- 3. RIGHT JOIN
-- Returns all rows from right table
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- DEPARTMENTS WITHOUT EMPLOYEES
-- =========================================================

SELECT d.Dept_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Dept_Id = d.Dept_Id
WHERE e.Emp_Id IS NULL;

-- =========================================================
-- 4. FULL OUTER JOIN
-- MySQL does not support directly
-- Use LEFT JOIN + UNION + RIGHT JOIN
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_Id = d.Dept_Id

UNION

SELECT e.Name, d.Dept_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- 5. CROSS JOIN
-- Creates all possible combinations
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
CROSS JOIN Department d;

-- =========================================================
-- COUNT ROWS IN CROSS JOIN
-- =========================================================

SELECT COUNT(*)
FROM Employee
CROSS JOIN Department;

-- =========================================================
-- 6. SELF JOIN
-- Table joins with itself
-- =========================================================

SELECT 
e1.Name AS Employee,
e2.Name AS Manager
FROM Employee e1
LEFT JOIN Employee e2
ON e1.Manager_Id = e2.Emp_Id;

-- =========================================================
-- SELF JOIN WITH SALARY
-- =========================================================

SELECT
e1.Name AS Employee,
e1.Salary AS Employee_Salary,
e2.Name AS Manager
FROM Employee e1
LEFT JOIN Employee e2
ON e1.Manager_Id = e2.Emp_Id;

-- =========================================================
-- INNER JOIN + GROUP BY
-- =========================================================

SELECT d.Dept_Name, COUNT(*) AS Total_Employees
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
GROUP BY d.Dept_Name;

-- =========================================================
-- AVG SALARY DEPARTMENT WISE
-- =========================================================

SELECT d.Dept_Name, AVG(e.Salary) AS Avg_Salary
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
GROUP BY d.Dept_Name;

-- =========================================================
-- HAVING WITH JOIN
-- =========================================================

SELECT d.Dept_Name, COUNT(*) AS Total_Employees
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
GROUP BY d.Dept_Name
HAVING COUNT(*) > 1;

-- =========================================================
-- ORDER BY WITH JOIN
-- =========================================================

SELECT e.Name, d.Dept_Name, e.Salary
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
ORDER BY e.Salary DESC;

-- =========================================================
-- DISTINCT WITH JOIN
-- =========================================================

SELECT DISTINCT d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id;

-- =========================================================
-- MULTIPLE CONDITIONS IN JOIN
-- =========================================================

SELECT e.Name, d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
WHERE e.Salary > 50000
AND d.Dept_Name = 'IT';

-- =========================================================
-- TOTAL EMPLOYEES IN EACH DEPARTMENT
-- =========================================================

-- COUNT(*) means it count all the rows Count(Emp_id) it count only not null id in the given table
SELECT d.Dept_Name, COUNT(e.Emp_Id) -- it execute in top to bottom manner like first generate table using join
                                    -- then perform operation group by
FROM Department d
LEFT JOIN Employee e
ON d.Dept_Id = e.Dept_Id
GROUP BY d.Dept_Name;

-- =========================================================
-- HIGHEST SALARY DEPARTMENT WISE
-- =========================================================

SELECT d.Dept_Name, MAX(e.Salary)
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
GROUP BY d.Dept_Name;

-- =========================================================
-- LOWEST SALARY DEPARTMENT WISE
-- =========================================================

SELECT d.Dept_Name, MIN(e.Salary)
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
GROUP BY d.Dept_Name;

-- =========================================================
-- SUM OF SALARY DEPARTMENT WISE
-- =========================================================

SELECT d.Dept_Name, SUM(e.Salary)
FROM Employee e
INNER JOIN Department d
ON e.Dept_Id = d.Dept_Id
GROUP BY d.Dept_Name;

