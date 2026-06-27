CREATE DATABASE SELF_LEARN_1;

-- I create database using CREATE DATABASE self_learn_1
-- database names are not case sensitive in MySQL mostly

USE self_learn_1;

-- USE query tells MySQL which database currently active
-- all operations now perform on self_learn_1 database



-- =========================================================
-- DDL(Data Definition Language)
-- used to define/manage structure of database
--
-- Different DDL Commands
-- 1.CREATE
-- 2.ALTER
-- 3.DROP
-- 4.RENAME
-- 5.TRUNCATE
-- =========================================================




-- =========================================================
-- CREATE COMMAND
-- =========================================================

-- CREATE TABLE used to create new table

CREATE TABLE Student(
    Id INT PRIMARY KEY AUTO_INCREMENT,
    
    -- PRIMARY KEY means unique + not null
    -- AUTO_INCREMENT automatically generate next id
    
    Student_Name VARCHAR(200),
    
    Course VARCHAR(200),
    
    Section VARCHAR(100),
    
    Roll_No INT
    
    -- no comma at last column
);

-- SELECT * FROM Student;
-- used to check table created successfully



-- =========================================================
-- create table with constraints and foreign key
-- Customer and Product table relation
-- one customer can have many products
-- =========================================================



-- DROP TABLE Customer;

CREATE TABLE Customer(
    Cust_Id INT PRIMARY KEY,
    
    -- PRIMARY KEY automatically means NOT NULL + UNIQUE
    
    Cust_Name VARCHAR(200),
    
    Email VARCHAR(100) UNIQUE,
    
    -- UNIQUE means duplicate emails not allowed
    
    Age INT CHECK(Age >= 18)
    
    -- CHECK constraint ensures age minimum 18
);



CREATE TABLE Product(
    Id INT PRIMARY KEY AUTO_INCREMENT,
    
    Price VARCHAR(100),
    
    Rating VARCHAR(50),
    
    Cust_Id INT,
    
    FOREIGN KEY (Cust_Id)
    REFERENCES Customer(Cust_Id)
    
    -- FOREIGN KEY creates relationship
    -- Cust_Id in Product must exist in Customer table
);



-- =========================================================
-- ALTER TABLE
-- used to modify structure of existing table
-- =========================================================



-- =========================================================
-- 1. ADD COLUMN
-- =========================================================

ALTER TABLE Student
ADD COLUMN Hoby VARCHAR(150);

-- add new column named Hoby


ALTER TABLE Student
ADD COLUMN Dream VARCHAR(150);

-- add another column



-- =========================================================
-- 2. DROP COLUMN
-- =========================================================

ALTER TABLE Student
DROP COLUMN Dream;

-- remove Dream column from table



-- =========================================================
-- 3. MODIFY COLUMN
-- =========================================================

ALTER TABLE Student
MODIFY COLUMN Hoby VARCHAR(50);

-- modify datatype/size of Hoby column



-- =========================================================
-- 4. RENAME COLUMN
-- =========================================================

ALTER TABLE Student
RENAME COLUMN Section TO Sec;

-- rename column name Section to Sec



-- =========================================================
-- 5. ADD CONSTRAINT
-- =========================================================

ALTER TABLE Student
ADD COLUMN Phone VARCHAR(15) UNIQUE;

-- add unique constraint on phone column



-- =========================================================
-- 6. DROP CONSTRAINT
-- =========================================================

-- MySQL syntax for dropping unique index

ALTER TABLE Student
DROP INDEX Phone;

-- remove UNIQUE constraint



-- =========================================================
-- DROP COMMAND
-- used to permanently remove database objects
-- =========================================================



-- DROP TABLE

DROP TABLE Product;

-- delete complete Product table



-- DROP DATABASE

-- DROP DATABASE self_learn_1;

-- delete complete database



-- =========================================================
-- RENAME COMMAND
-- used to change table name
-- =========================================================

RENAME TABLE Student TO Students;

-- table Student renamed to Students



-- rename again back to original

RENAME TABLE Students TO Student;



-- =========================================================
-- TRUNCATE COMMAND
-- delete all rows quickly
-- structure remain same
-- =========================================================

TRUNCATE TABLE Student;


-- ok
-- =========================================================
-- DIFFERENCE
-- =========================================================

-- DELETE
-- remove rows only
-- structure remains same

-- TRUNCATE
-- remove all rows quickly
-- structure remains same

-- DROP
-- remove both structure and data