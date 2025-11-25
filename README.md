# SQL Task 8 – Set Operations

This task covers the three important SQL Set Operators:

---

## 🔹 1. UNION
- Combines results from two SELECT queries  
- Removes duplicates  
- Both SELECT queries must have same number of columns

**Example:**
```sql
SELECT EmployeeID FROM Employees
UNION
SELECT EmployeeID FROM ProjectEmployees;
