CREATE DATABASE EMPLOYEEDB;
USE EMPLOYEEDB;

CREATE TABLE Department(
Department_ID INT PRIMARY KEY,
Department_Name  VARCHAR(100)
);

CREATE TABLE Location(
Location_ID INT PRIMARY KEY,
Location VARCHAR(30)
);

CREATE TABLE EMPLOYEES(
Employee_ID INT PRIMARY KEY,
Employee_Name VARCHAR(50),
Gender ENUM("M","F"),
Age INT,
Hire_Date DATE,
Designation VARCHAR(100),
Department_ID INT,
Location_ID INT,
Salary DECIMAL(10,2)
);

ALTER TABLE Employees
ADD COLUMN  E_mail VARCHAR(50);

ALTER TABLE Employees
MODIFY Designation VARCHAR(200);

ALTER TABLE Employees
DROP COLUMN Age;

ALTER TABLE Employees
RENAME COLUMN Hire_Date TO Date_Of_Joining;

RENAME TABLE Department to Department_Info;
RENAME TABLE Location to Locations;

TRUNCATE TABLE EMPLOYEES;
DROP TABLE EMPLOYEES;


-- 1. Drop and recreate database
DROP DATABASE IF EXISTS EMPLOYEEDB;
CREATE DATABASE IF NOT EXISTS EMPLOYEEDB;
USE EMPLOYEEDB;

-- 2. Department Table
CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Location Table
CREATE TABLE Location (
    Location_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(30) NOT NULL UNIQUE
);

-- 4. Employees Table
CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Gender ENUM('M', 'F') NOT NULL,
    Age INT CHECK (Age >= 18),
    Date_Of_Joining DATE DEFAULT (CURRENT_DATE),
    Designation VARCHAR(100),
    Department_ID INT,
    Location_ID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID),
    FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID)
);

-- 5. Insert data into Department
INSERT INTO Department (Department_ID, Department_Name) VALUES
(1, 'HR'),
(2, 'FINANCE'),
(3, 'IT');

-- 6. Insert data into Location
INSERT INTO Location (Location) VALUES
('CHENNAI'),
('MADURAI'),
('VELLORE');

-- 7. Insert data into Employees
INSERT INTO Employees VALUES
(101, 'KRITHIK', 'M', 70, '2022-05-06', 'HR Manager', 1, 1, 100000),
(102, 'JAGAN', 'M', 30, '2024-08-15', 'Finance Analyst', 2, 2, 50000),
(103, 'RAM', 'M', 45, '2018-09-12', 'IT Lead', 3, 3, 60000),
(104, 'KALAI', 'F', 30, '2014-08-21', 'HR Executive', 1, 1, 75000),
(105, 'PRIYA', 'F', 35, '2016-05-19', 'Finance Officer', 2, 2, 55000);

-- 8. Show distinct departments and locations used in Employees
SELECT DISTINCT Department_ID FROM Employees;
SELECT DISTINCT Location_ID FROM Employees;

-- 9. View all data
SELECT * FROM Department; 
SELECT * FROM Location;
SELECT * FROM Employees WHERE Department_ID IS NOT NULL;