-- 1. Table Creation
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

-- 2. Data Insertion
INSERT INTO employees (employee_id, first_name, last_name, department, salary) VALUES
(1, 'Alice', 'Smith', 'IT', 65000.00),
(2, 'Bob', 'Jones', 'HR', 55000.00),
(3, 'Charlie', 'Brown', 'IT', 58000.00),
(4, 'David', 'Miller', 'IT', 72000.00),
(5, 'Emma', 'Davis', 'Marketing', 60000.00);

-- 3. Solution Query
SELECT first_name, last_name, salary 
FROM employees 
WHERE department = 'IT' AND salary >= 60000;
