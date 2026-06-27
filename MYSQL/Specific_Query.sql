


-- =========================================================
-- CREATE DATABASE
-- =========================================================

CREATE DATABASE self_learn_3;

USE self_learn_3;

-- =========================================================
-- CREATE TABLE
-- =========================================================

CREATE TABLE Employee(
    Id INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(30),
    Salary INT,
    City VARCHAR(30),
    Experience INT,
    Email VARCHAR(100),
    Status VARCHAR(20)
);

-- =========================================================
-- INSERT SAMPLE DATA
-- =========================================================

INSERT INTO Employee VALUES
(1,'Aman',22,'Male','IT',60000,'Delhi',2,'aman@gmail.com','Active'),
(2,'Priya',25,'Female','HR',45000,'Mumbai',3,'priya@gmail.com','Active'),
(3,'Karan',28,'Male','Finance',70000,'Pune',5,NULL,'Inactive'),
(4,'Sneha',21,'Female','IT',55000,'Delhi',1,'sneha@gmail.com','Active'),
(5,'Arjun',30,'Male','Sales',40000,'Patna',6,NULL,'Inactive'),
(6,'Riya',24,'Female','HR',50000,'Kolkata',2,'riya@gmail.com','Active'),
(7,'Mohit',27,'Male','IT',80000,'Mumbai',4,'mohit@gmail.com','Active'),
(8,'Anjali',23,'Female','Finance',62000,'Delhi',2,'anjali@gmail.com','Active'),
(9,'Rahul',26,'Male','Sales',35000,'Pune',3,NULL,'Inactive'),
(10,'Sagar',29,'Male','IT',90000,'Bangalore',7,'sagar@gmail.com','Active');



-- =========================================================
-- 1. WHERE
-- Used to filter rows
-- =========================================================

-- Employees having salary greater than 50000

SELECT *
FROM Employee
WHERE Salary > 50000;

-- Employees from IT department

SELECT *
FROM Employee
WHERE Department = 'IT';

-- Show name and city whose age is 25 or more

SELECT Name, City
FROM Employee
WHERE Age >= 25;

-- Employees whose status is inactive

SELECT *
FROM Employee
WHERE Status = 'Inactive';



-- =========================================================
-- 2. BETWEEN
-- Used for range values (inclusive)
-- =========================================================

-- Employees whose age is between 22 and 28

SELECT *
FROM Employee
WHERE Age BETWEEN 22 AND 28;

-- Employees whose salary is between 40000 and 70000

SELECT *
FROM Employee
WHERE Salary BETWEEN 40000 AND 70000;

-- Employees having experience between 2 and 5 years

SELECT *
FROM Employee
WHERE Experience>=2 AND Experience <=4;



-- =========================================================
-- 3. IN
-- Used instead of multiple OR conditions
-- =========================================================

-- Employees from Delhi and Mumbai

SELECT *
FROM Employee
WHERE City IN ('Delhi','Mumbai');

-- Employees from IT and HR departments

SELECT *
FROM Employee
WHERE Department IN ('IT','HR');

-- Employees whose age is 21,24,29

SELECT *
FROM Employee
WHERE Age IN (21,24,29);



-- =========================================================
-- 4. AND
-- Both conditions must be true
-- =========================================================

-- IT employees having salary greater than 60000

SELECT *
FROM Employee
WHERE Department = 'IT'
AND Salary > 60000;

-- Employees from Delhi whose age is less than 25

SELECT *
FROM Employee
WHERE City = 'Delhi'
AND Age < 25;

-- Active employees having experience >= 3

SELECT *
FROM Employee
WHERE Status = 'Active'
AND Experience >= 3;



-- =========================================================
-- 5. OR
-- At least one condition must be true
-- =========================================================

-- Employees from Patna or Pune

SELECT *
FROM Employee
WHERE City = 'Patna'
OR City = 'Pune';

-- Employees from HR or Finance department

SELECT *
FROM Employee
WHERE Department = 'HR'
OR Department = 'Finance';

-- Employees whose salary < 40000 or experience > 5

SELECT *
FROM Employee
WHERE Salary < 40000
OR Experience > 5;



-- =========================================================
-- 6. NOT
-- Used to exclude conditions
-- =========================================================

-- Employees not from HR and Sales department

SELECT *
FROM Employee
WHERE Department NOT IN ('HR','Sales');

-- Employees whose salary is not less than 50000

SELECT *
FROM Employee
WHERE NOT Salary < 50000;

-- Employees not from Delhi

SELECT *
FROM Employee
WHERE City NOT IN ('Delhi');



-- =========================================================
-- 7. IS NULL
-- Used to check NULL values
-- =========================================================

-- Employees whose email is NULL

SELECT *
FROM Employee
WHERE Email IS NULL;

-- Show name and department whose email is NULL

SELECT Name, Department
FROM Employee
WHERE Email IS NULL;



-- =========================================================
-- 8. LIKE %
-- % means any number of characters
-- =========================================================

-- Names starting with A

SELECT *
FROM Employee
WHERE Name LIKE 'A%';

-- Names ending with a

SELECT *
FROM Employee
WHERE Name LIKE '%a';

-- Names containing 'ar'

SELECT *
FROM Employee
WHERE Name LIKE '%ar%';

-- Gmail users

SELECT *
FROM Employee
WHERE Email LIKE '%gmail.com';



-- =========================================================
-- 9. LIKE _
-- _ means exactly one character
-- =========================================================

-- Second letter must be 'a'

SELECT *
FROM Employee
WHERE Name LIKE '_a%';

-- Names having exactly 5 letters

SELECT *
FROM Employee
WHERE Name LIKE '_____';

-- Names starting with A and exactly 4 letters

SELECT *
FROM Employee
WHERE Name LIKE 'A___';



-- =========================================================
-- 10. ORDER BY
-- Used for sorting data
-- =========================================================

-- Salary ascending order

SELECT *
FROM Employee
ORDER BY Salary ASC;

-- Salary descending order

SELECT *
FROM Employee
ORDER BY Salary DESC;

SELECT *
FROM Employee
WHERE salary>=50000
ORDER BY salary DESC;

-- Sort by age

SELECT *
FROM Employee
ORDER BY Age ASC;

-- First sort by department then salary descending

SELECT *
FROM Employee
ORDER BY Department ASC, Salary DESC;



-- =========================================================
-- 11. DISTINCT
-- Remove duplicate values
-- =========================================================

-- Unique departments

SELECT DISTINCT Department
FROM Employee;

-- Unique cities

SELECT DISTINCT City
FROM Employee;



-- =========================================================
-- 12. LIMIT
-- Restrict number of rows
-- =========================================================

-- Show first 3 rows

SELECT *
FROM Employee
LIMIT 3;

-- Top 5 highest salary employees

SELECT *
FROM Employee
ORDER BY Salary DESC
LIMIT 5;



-- =========================================================
-- 13. AGGREGATE FUNCTIONS
-- =========================================================

-- Total employees count -- count total rows

SELECT COUNT(*)
FROM Employee;


-- Maximum salary

SELECT MAX(Salary)
FROM Employee;

-- Minimum age

SELECT MIN(Age)
FROM Employee;

-- Average salary

SELECT AVG(Salary)
FROM Employee;

-- Sum of all salaries

SELECT SUM(Salary)
FROM Employee;




-- =========================================================
-- 14. GROUP BY
-- Used to create groups
-- =========================================================

-- Count employees department wise
-- this query create unique group of department and count total employee in each group

SELECT Department, COUNT(*)
FROM Employee
GROUP BY Department;



-- Average salary city wise

SELECT City, AVG(Salary)
FROM Employee
GROUP BY City;



-- =========================================================
-- 15. HAVING
-- Used to filter groups
-- =========================================================

-- Departments having more than 2 employees

SELECT Department, COUNT(*)
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 2;

-- Cities having average salary greater than 50000 it check avg of each cities and find each average

SELECT City, AVG(Salary)
FROM Employee
GROUP BY City
HAVING AVG(Salary) > 50000;


