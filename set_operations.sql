-- SQL Task 8: Set Operations
-- UNION, INTERSECT, EXCEPT examples

-- 1. List all unique employee IDs present in either table
SELECT EmployeeID FROM Employees
UNION
SELECT EmployeeID FROM ProjectEmployees;

-- 2. List employee IDs present in both tables
SELECT EmployeeID FROM Employees
INTERSECT
SELECT EmployeeID FROM ProjectEmployees;

-- 3. List employee IDs present in Employees but NOT in ProjectEmployees
SELECT EmployeeID FROM Employees
EXCEPT
SELECT EmployeeID FROM ProjectEmployees;
