-- Task 8: Set Operations (UNION, INTERSECT, EXCEPT)

-- Note:
-- Some SQL engines (Oracle, PostgreSQL, SQL Server) support INTERSECT and EXCEPT directly.
-- MySQL does NOT support INTERSECT/EXCEPT, so you must use alternatives.
-- Below, both versions are included.

-- =========================================
-- SAMPLE TABLES (use your own if needed)
-- =========================================

CREATE TABLE Employees (
    EmployeeID INT,
    Name VARCHAR(100)
);

CREATE TABLE ProjectEmployees (
    EmployeeID INT,
    ProjectName VARCHAR(100)
);

-- Dummy data
INSERT INTO Employees VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David');

INSERT INTO ProjectEmployees VALUES
(2, 'Project A'),
(3, 'Project B'),
(5, 'Project C');

-- =========================================
-- 1️⃣ UNION → returns unique rows from both tables
-- =========================================
SELECT EmployeeID FROM Employees
UNION
SELECT EmployeeID FROM ProjectEmployees;

-- =========================================
-- 2️⃣ INTERSECT → rows that appear in BOTH tables
-- (MySQL alternative included)
-- =========================================

-- Standard SQL (PostgreSQL / Oracle / SQL Server):
-- SELECT EmployeeID FROM Employees
-- INTERSECT
-- SELECT EmployeeID FROM ProjectEmployees;

-- MySQL equivalent:
SELECT e.EmployeeID
FROM Employees e
INNER JOIN ProjectEmployees p
    ON e.EmployeeID = p.EmployeeID;

-- =========================================
-- 3️⃣ EXCEPT → rows in Employees but NOT in ProjectEmployees
-- (MySQL alternative included)
-- =========================================

-- Standard SQL:
-- SELECT EmployeeID FROM Employees
-- EXCEPT
-- SELECT EmployeeID FROM ProjectEmployees;

-- MySQL equivalent:
SELECT e.EmployeeID
FROM Employees e
LEFT JOIN ProjectEmployees p
    ON e.EmployeeID = p.EmployeeID
WHERE p.EmployeeID IS NULL;
