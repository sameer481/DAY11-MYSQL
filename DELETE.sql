-- 1. Create Database
CREATE DATABASE delete_practice;

-- 2. Select Database
USE delete_practice;

-- 3. Create Employees Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);

-- 4. Insert Sample Records
INSERT INTO employees
(emp_id, emp_name, department, salary, city)
VALUES
(101, 'Rahul', 'IT', 45000, 'Hyderabad'),
(102, 'Priya', 'HR', 35000, 'Warangal'),
(103, 'Kiran', 'IT', 50000, 'Hyderabad'),
(104, 'Sneha', 'Finance', 40000, 'Chennai'),
(105, 'Arjun', 'Sales', 30000, 'Bangalore');

-- 5. Display All Records
SELECT * FROM employees;


-- ==========================================
-- DELETE STATEMENT EXAMPLES
-- ==========================================

-- 6. Delete a Single Record
DELETE FROM employees
WHERE emp_id = 105;

-- Verify
SELECT * FROM employees;


-- 7. Delete Records Based on Condition
DELETE FROM employees
WHERE department = 'HR';

-- Verify
SELECT * FROM employees;


-- 8. Delete Records Using Comparison Operator
DELETE FROM employees
WHERE salary < 40000;

-- Verify
SELECT * FROM employees;


-- 9. Delete Records Using AND Operator
DELETE FROM employees
WHERE department = 'IT'
AND salary > 45000;

-- Verify
SELECT * FROM employees;


-- 10. Delete Records Using OR Operator
DELETE FROM employees
WHERE city = 'Chennai'
OR city = 'Bangalore';

-- Verify
SELECT * FROM employees;


-- 11. Delete Records Using IN Operator
DELETE FROM employees
WHERE department IN ('HR', 'Finance');

-- Verify
SELECT * FROM employees;


-- 12. Delete Records Using BETWEEN Operator
DELETE FROM employees
WHERE salary BETWEEN 30000 AND 40000;

-- Verify
SELECT * FROM employees;


-- 13. Delete a Limited Number of Records
DELETE FROM employees
WHERE department = 'IT'
LIMIT 1;

-- Verify
SELECT * FROM employees;


-- 14. Delete All Records from Table
-- WARNING: This removes every row.
-- The table structure remains unchanged.

DELETE FROM employees;

-- Verify
SELECT * FROM employees;


-- 15. Check Table Structure
DESC employees;



