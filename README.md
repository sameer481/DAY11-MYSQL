# MySQL DML – DELETE Statement

## 1. Introduction

The `DELETE` statement in MySQL is a Data Manipulation Language (DML) command used to remove existing records from a table.

It allows us to delete:
- A single record.
- Multiple records.
- Records based on specific conditions.
- All records from a table.

**Important:** The DELETE statement removes records but does not remove the table structure.

## 2. Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

**Explanation:**
- `DELETE FROM`: Specifies the table from which records should be removed.
- `table_name`: Name of the table.
- `WHERE`: Specifies the condition for deleting records.
- `condition`: Determines which records should be deleted.

## 3. Sample Database

For practicing DELETE statements, we use an `employees` table.

```sql
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);
```

### Insert Sample Data

```sql
INSERT INTO employees
(emp_id, emp_name, department, salary, city)
VALUES
(101, 'Rahul', 'IT', 45000, 'Hyderabad'),
(102, 'Priya', 'HR', 35000, 'Warangal'),
(103, 'Kiran', 'IT', 50000, 'Hyderabad'),
(104, 'Sneha', 'Finance', 40000, 'Chennai'),
(105, 'Arjun', 'Sales', 30000, 'Bangalore');
```

View the records:

```sql
SELECT * FROM employees;
```

## 4. Types of DELETE Operations

### 4.1 Delete a Single Record

Deletes a particular employee using their ID.

```sql
DELETE FROM employees
WHERE emp_id = 101;
```

### 4.2 Delete Multiple Records

Deletes all employees belonging to the HR department.

```sql
DELETE FROM employees
WHERE department = 'HR';
```

### 4.3 Delete Using Comparison Operators

Deletes employees whose salary is below 40000.

```sql
DELETE FROM employees
WHERE salary < 40000;
```

### 4.4 Delete Using AND Operator

Deletes employees who belong to IT and earn more than 45000.

```sql
DELETE FROM employees
WHERE department = 'IT'
AND salary > 45000;
```

### 4.5 Delete Using OR Operator

Deletes employees from Chennai or Bangalore.

```sql
DELETE FROM employees
WHERE city = 'Chennai'
OR city = 'Bangalore';
```

### 4.6 Delete Using IN Operator

Deletes employees belonging to HR or Finance.

```sql
DELETE FROM employees
WHERE department IN ('HR', 'Finance');
```

### 4.7 Delete Using BETWEEN Operator

Deletes employees whose salary is between 30000 and 40000, including both limits.

```sql
DELETE FROM employees
WHERE salary BETWEEN 30000 AND 40000;
```

### 4.8 Delete a Limited Number of Records

Deletes only one matching record.

```sql
DELETE FROM employees
WHERE department = 'IT'
LIMIT 1;
```

**Note:** Without an `ORDER BY` clause, MySQL does not guarantee which matching record will be deleted.

### 4.9 Delete All Records

Removes all records from the table.

```sql
DELETE FROM employees;
```

The table structure remains unchanged.

## 5. DELETE Without WHERE Clause

The WHERE clause is optional in MySQL DELETE statements.

Example:

```sql
DELETE FROM employees;
```

**Warning:** This query deletes every record from the employees table.

Always verify the records before executing this command.

## 6. DELETE vs TRUNCATE vs DROP

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Category | DML | DDL | DDL |
| Removes records | Yes | Yes | Yes |
| Removes table structure | No | No | Yes |
| WHERE condition | Yes | No | No |
| Deletes selected rows | Yes | No | No |
| Resets AUTO_INCREMENT | No | Yes | Table removed |

## 7. DELETE Using Transactions

In transactional tables such as InnoDB, DELETE operations can be rolled back before committing.

Example:

```sql
START TRANSACTION;

DELETE FROM employees
WHERE emp_id = 101;

-- Undo the deletion
ROLLBACK;
```

To permanently commit a deletion:

```sql
START TRANSACTION;

DELETE FROM employees
WHERE emp_id = 101;

COMMIT;
```

**Note:** ROLLBACK works only before COMMIT and when the table uses a transactional storage engine such as InnoDB.

## 8. Important Points to Remember

1. DELETE is a DML command.
2. DELETE removes existing rows from a table.
3. WHERE is used to specify deletion conditions.
4. Without WHERE, all rows are deleted.
5. Table structure remains unchanged after DELETE.
6. DELETE supports conditions using AND, OR, IN and BETWEEN.
7. DELETE can be used with transactions in InnoDB.
8. Always verify the WHERE condition before executing DELETE.

## 9. Advantages of DELETE

- Removes unwanted records.
- Supports conditional deletion.
- Allows selective deletion of rows.
- Supports transaction rollback in transactional tables.
- Maintains the existing table structure.

## 10. Practical Applications

**Example 1:** Removing an employee who has left an organization.

**Example 2:** Deleting cancelled orders from an order management system.

## 11. Conclusion

The MySQL DELETE statement is an important DML command used to remove unwanted records from database tables. Understanding conditional deletion, operators, transactions and the importance of the WHERE clause helps perform database operations safely and efficiently.