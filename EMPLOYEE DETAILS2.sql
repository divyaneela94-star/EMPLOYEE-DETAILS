create database if not exists employeedb;
use employeedb;
select* from location;
select*from Employees;
select*from department;

SELECT DISTINCT Salary
FROM Employees;

SELECT 
    Employee_Name, 
    Age AS Employee_Age, 
    Salary AS Employee_Salary
FROM Employees;

SELECT 
    Employee_Name, 
    Salary, 
    Date_Of_Joining
FROM Employees
WHERE Salary > 50000 
  AND Date_Of_Joining < '2016-01-01';
  
 INSERT INTO Employees
(Employee_ID, Employee_Name, Age, Gender, Designation, Salary, Date_Of_Joining, Department_ID, Location_ID)
VALUES
(1, 'Amit Sharma', 32, 'M', 'Data Analyst', 55000, '2015-06-20', 1, 1),
(2, 'Priya Mehta', 28, 'F', 'Business Analyst', 60000, '2018-03-14', 2, 2),
(3, 'Ravi Kumar', 45, 'M', 'Manager', 90000, '2012-09-05', 1, 1),
(4, 'Sneha Patel', 25, 'F', NULL, 48000, '2019-11-01', 3, 3),
(5, 'Anil Verma', 38, 'M', 'Financial Analyst', 72000, '2017-07-09', 2, 2),
(6, 'Riya Sen', 29, 'F', 'Data Scientist', 51000, '2018-01-22', 1, 1),
(7, 'Vikram Singh', 41, 'M', 'Developer', 75000, '2014-10-12', 3, 3),
(8, 'Nisha Roy', 26, 'F', 'HR Analyst', 46000, '2018-04-15', 2, 2),
(9, 'Manoj Das', 35, 'M', 'Accountant', 55000, '2016-09-18', 2, 2),
(10, 'Kiran Gupta', 30, 'F', 'System Analyst', 58000, '2018-05-11', 3, 3);


UPDATE Employees
SET Designation = 'Data Scientist'
WHERE Employee_ID IN (
    SELECT Employee_ID FROM (
        SELECT Employee_ID FROM Employees WHERE Designation IS NULL
    ) AS t
);

SELECT 
    Employee_ID, 
    Employee_Name, 
    Department_ID, 
    Salary
FROM Employees
ORDER BY Department_ID ASC, Salary DESC;

SELECT 
    Employee_ID, 
    Employee_Name, 
    Date_Of_Joining
FROM Employees
WHERE YEAR(Date_Of_Joining) = 2018
ORDER BY Date_Of_Joining
LIMIT 5;

SELECT 
    SUM(Salary) AS Total_Finance_Salary
FROM Employees e
JOIN Department d ON e.Department_ID = d.Department_ID
WHERE d.Department_Name = 'FINANCE';

SELECT 
    MIN(Age) AS Minimum_Age
FROM Employees;

SELECT 
    l.Location, 
    MAX(e.Salary) AS Max_Salary
FROM Employees e
JOIN Location l ON e.Location_ID = l.Location_ID
GROUP BY l.Location;

SELECT 
    Designation, 
    AVG(Salary) AS Avg_Salary
FROM Employees
WHERE Designation LIKE '%Analyst%'
GROUP BY Designation;

SELECT 
    Department_ID, 
    COUNT(Employee_ID) AS Employee_Count
FROM Employees
GROUP BY Department_ID
HAVING COUNT(Employee_ID) < 3;

SELECT 
    Location_ID, 
    AVG(Age) AS Avg_Female_Age
FROM Employees
WHERE Gender = 'F'
GROUP BY Location_ID
HAVING AVG(Age) < 30;

SELECT 
    e.Employee_Name, 
    e.Designation, 
    d.Department_Name
FROM Employees e
INNER JOIN Department d 
    ON e.Department_ID = d.Department_ID;
    
    SELECT 
    d.Department_Name, 
    COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employees e 
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_Name;

SELECT 
    l.Location, 
    e.Employee_Name
FROM Employees e
RIGHT JOIN Location l 
    ON e.Location_ID = l.Location_ID;





