
-- WEEK 2: MASTER SQL BOOTCAMP
-- Date: November 14, 2026
-- Topic: DDL - Data Definition Language

-- 1. Create a database
CREATE DATABASE SQLbootcamp;


-- 2. Make SQLbootcamp the active database
USE SQLbootcamp;


-- 3. Create our first table
CREATE TABLE Customer (
    CustomerID INT,
    CustomerName VARCHAR(30),
    [State] VARCHAR(20)
);


-- 4. View records in the Customer table
SELECT * FROM Customer;


-- 5. Create a Student table with constraints
CREATE TABLE Student (
    StdID INT PRIMARY KEY IDENTITY(1,1),
    StudentName VARCHAR(20) NOT NULL,
    StateOfOrigin VARCHAR(10) NULL,
    Age INT CHECK (Age >= 18),
    Gender VARCHAR(10) DEFAULT 'Neutral'
);
GO

-- 6. Drop the Student table
DROP TABLE Student;
GO

-- 7. Add an Address column to Customer
ALTER TABLE Customer
ADD [Address] VARCHAR(20);
GO

-- 8. Remove the State column from Customer
ALTER TABLE Customer
DROP COLUMN [State];
GO

-- 9. Delete the SQLbootcamp database
-- WARNING: This permanently removes the database and its objects.
-- Run this section only after completing the practical exercises.

USE master;
GO

DROP DATABASE SQLbootcamp;
GO
