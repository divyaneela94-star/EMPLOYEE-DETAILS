# 💼 Employee Database Management System (EMPLOYEEDB)
# 📘 Overview

This project demonstrates end-to-end SQL operations using a real-world Employee Database System.

It covers fundamental and advanced SQL concepts — including DDL, DML, DCL, constraints, joins, subqueries, and data manipulation techniques.

# 🧩 1️⃣ Database Setup
# Objective:

Create and manage an organized database for employee and departmental information.

# Steps:
CREATE DATABASE EMPLOYEEDB;

USE EMPLOYEEDB;

# 🏢 2️⃣ Table Design
# Department Table

Stores information about all departments.

CREATE TABLE Department (

    Department_ID INT PRIMARY KEY,
    
    Department_Name VARCHAR(100) NOT NULL UNIQUE
    
);

# Location Table

Stores various work locations.

CREATE TABLE Location (

    Location_ID INT AUTO_INCREMENT PRIMARY KEY,
    
    Location VARCHAR(30) NOT NULL UNIQUE
    
);

# Employees Table

Contains all employee details with relationships to departments and locations.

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

# 🧾 3️⃣ Data Insertion

# Departments

INSERT INTO Department VALUES

(1, 'HR'),

(2, 'FINANCE'),

(3, 'IT');


# Locations

INSERT INTO Location (Location) VALUES

('CHENNAI'),

('MADURAI'),

('VELLORE');


# Employees

INSERT INTO Employees VALUES

(101, 'KRITHIK', 'M', 70, '2022-05-06', 'HR Manager', 1, 1, 100000),

(102, 'JAGAN', 'M', 30, '2024-08-15', 'Finance Analyst', 2, 2, 50000),

(103, 'RAM', 'M', 45, '2018-09-12', 'IT Lead', 3, 3, 60000),

(104, 'KALAI', 'F', 30, '2014-08-21', 'HR Executive', 1, 1, 75000),

(105, 'PRIYA', 'F', 35, '2016-05-19', 'Finance Officer', 2, 2, 55000);


# 📊 4️⃣ Data Queries & Analysis
# 🟢 View Distinct Records

SELECT DISTINCT Department_ID FROM Employees;

SELECT DISTINCT Location_ID FROM Employees;

# 🟢 Filter Data

Employees earning more than ₹50,000 and joined before 2016:

SELECT Employee_Name, Salary, Date_Of_Joining

FROM Employees

WHERE Salary > 50000 AND Date_Of_Joining < '2016-01-01';

# 🟢 Sorting Data
SELECT Employee_ID, Employee_Name, Department_ID, Salary

FROM Employees

ORDER BY Department_ID ASC, Salary DESC;

# 🟢 Aggregation Queries
SELECT MIN(Age) AS Minimum_Age FROM Employees;

SELECT Designation, AVG(Salary) AS Avg_Salary

FROM Employees

WHERE Designation LIKE '%Analyst%'

GROUP BY Designation;

# 🟢 Grouping with HAVING
SELECT Department_ID, COUNT(Employee_ID) AS Employee_Count

FROM Employees

GROUP BY Department_ID

HAVING COUNT(Employee_ID) < 3;

# 🔗 5️⃣ JOINS Implementation
# INNER JOIN – Employees with Department
SELECT e.Employee_Name, e.Designation, d.Department_Name

FROM Employees e

INNER JOIN Department d 

ON e.Department_ID = d.Department_ID;

# LEFT JOIN – Department with Employees
SELECT d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count

FROM Department d

LEFT JOIN Employees e 

ON d.Department_ID = e.Department_ID

GROUP BY d.Department_Name;

# RIGHT JOIN – Location with Employees
SELECT l.Location, e.Employee_Name

FROM Employees e

RIGHT JOIN Location l 

ON e.Location_ID = l.Location_ID;

# 🧱 6️⃣ Schema Modifications

# Examples of structure alteration:

ALTER TABLE Employees ADD COLUMN E_mail VARCHAR(50);

ALTER TABLE Employees MODIFY Designation VARCHAR(200);

ALTER TABLE Employees DROP COLUMN Age;

ALTER TABLE Employees RENAME COLUMN Hire_Date TO Date_Of_Joining;


# Rename or reset tables:

RENAME TABLE Department TO Department_Info;

TRUNCATE TABLE Employees;

DROP TABLE Employees;

# 🧮 7️⃣ Key Learnings

✔ Database Design (Normalization, Keys, Constraints)

✔ Data Filtering and Conditional Queries

✔ Joins and Relationships

✔ Aggregation & Grouping

✔ Table Alterations and Renaming

✔ Transaction-safe Data Management
