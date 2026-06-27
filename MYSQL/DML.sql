CREATE DATABASE Self_Learn_2;

USE Self_Learn_2;
-- ok
-- =========================================================
-- now we learn DML command
-- DML(Data Manipulation Language)
-- used to manipulate/manage data inside tables
--
-- 1.INSERT
-- 2.UPDATE
-- 3.DELETE
-- 4.SELECT
-- =========================================================



-- =========================================================
-- CREATE TABLE
-- =========================================================

CREATE TABLE Student(
    Id INT PRIMARY KEY AUTO_INCREMENT, 
    
    -- auto increment automatically generate next id
    -- PRIMARY KEY means unique + not null
    
    Student_Name VARCHAR(200),
    
    Course VARCHAR(100),
    
    Section VARCHAR(50),
    
    Age INT
);

-- DROP TABLE Student;



-- =========================================================
-- INSERT COMMAND
-- used to insert/add new rows
-- =========================================================


-- insert multiple rows manually with id

INSERT INTO Student(Id,Student_Name,Course,Section,Age)
VALUES
(1,"Avinash","CSE","B",21),
(2,"Rohan","CSE","D",28),
(3,"Raghu","Mtech","H",29);



-- insert only some specific columns

INSERT INTO Student(Student_Name,Age)
VALUES
("Mohan",15),
("Sohan",22),
("Rahul",20);



-- view all inserted data

SELECT * FROM Student;



-- insert using all column order same as table

INSERT INTO Student
VALUES
(9,"Karan","Civil","A",24);



-- insert without id because AUTO_INCREMENT handles id automatically

INSERT INTO Student(Student_Name,Course,Section,Age)
VALUES
("Amit","ECE","C",23);



-- =========================================================
-- UPDATE COMMAND
-- used to modify existing rows
-- =========================================================



-- disable safe update mode

SET SQL_SAFE_UPDATES = 0;

-- MySQL blocks some updates/deletes for safety
-- this command disable that safety checking



-- update course for students whose age > 20

UPDATE Student
SET Course ="A"
WHERE Age > 20;



-- update multiple columns together

UPDATE Student
SET Course = "B",
    Section = "abc"
WHERE Id = 1 AND Age = 21;



-- update all rows

UPDATE Student
SET Section = "MECH";



-- update using OR condition

UPDATE Student
SET Course = "IT"
WHERE Id = 2 OR Id = 3;



-- increase age by 1 for everyone

UPDATE Student
SET Age = Age + 1;



-- =========================================================
-- DELETE COMMAND
-- used to remove rows from table
-- =========================================================



-- delete single row

DELETE FROM Student
WHERE Id = 9;



-- delete multiple rows

DELETE FROM Student
WHERE Age < 18;



-- delete using AND condition

DELETE FROM Student
WHERE Course = "A" AND Age > 25;



-- delete using OR condition

DELETE FROM Student
WHERE Id = 2 OR Id = 3;



-- delete rows between range

DELETE FROM Student
WHERE Age BETWEEN 20 AND 22;



-- delete rows having NULL values

DELETE FROM Student
WHERE Course IS NULL;



-- delete all rows from table
-- table structure remains same

DELETE FROM Student;



-- TRUNCATE delete all rows quickly

TRUNCATE TABLE Student;



-- =========================================================
-- SELECT COMMAND
-- used to retrieve/fetch data
-- =========================================================



-- select all columns

SELECT * FROM Student;



-- select specific columns

SELECT Student_Name, Course
FROM Student;



-- select students whose age > 20

SELECT *
FROM Student
WHERE Age > 20;



-- AND condition

SELECT *
FROM Student
WHERE Age > 20 AND Course = "A";



-- OR condition

SELECT *
FROM Student
WHERE Age < 18 OR Course = "B";



-- BETWEEN used for range

SELECT *
FROM Student
WHERE Age BETWEEN 20 AND 25;



-- IN used for multiple values

SELECT *
FROM Student
WHERE Age IN(20,21,22);



-- LIKE used for pattern matching

-- names starting with A

SELECT *
FROM Student
WHERE Student_Name LIKE "A%";



-- names ending with h

SELECT *
FROM Student
WHERE Student_Name LIKE "%h";



-- names containing 'an'

SELECT *
FROM Student
WHERE Student_Name LIKE "%an%";



-- DISTINCT remove duplicate values

SELECT DISTINCT Course
FROM Student;



-- ORDER BY ascending

SELECT *
FROM Student
ORDER BY Age ASC;



-- ORDER BY descending

SELECT *
FROM Student
ORDER BY Age DESC;



-- LIMIT restrict number of rows

SELECT *
FROM Student
LIMIT 3;



-- =========================================================
-- AGGREGATE FUNCTIONS
-- =========================================================



-- COUNT total rows

SELECT COUNT(*)
FROM Student;



-- MAX age

SELECT MAX(Age)
FROM Student;



-- MIN age

SELECT MIN(Age)
FROM Student;



-- AVG age

SELECT AVG(Age)
FROM Student;



-- SUM of all ages

SELECT SUM(Age)
FROM Student;



-- =========================================================
-- GROUP BY
-- create groups of same values
-- =========================================================

SELECT Course, COUNT(*)
FROM Student
GROUP BY Course;



-- HAVING filter groups

SELECT Course, COUNT(*)
FROM Student
GROUP BY Course
HAVING COUNT(*) > 1;



-- =========================================================
-- EXECUTION ORDER OF SELECT QUERY
-- =========================================================

-- FROM
-- WHERE
-- GROUP BY
-- HAVING
-- SELECT
-- ORDER BY
-- LIMIT