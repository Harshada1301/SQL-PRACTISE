-- =====================================================================
-- SQL Practice 01: Basic to Intermediate Queries (Rounds 1-3)
-- Author: Harshada Borse
-- Topics: SELECT, DISTINCT, WHERE, ORDER BY, LIMIT/OFFSET, BETWEEN, IN,
--         LIKE/ILIKE, COUNT, GROUP BY, AVG/SUM/MIN/MAX, HAVING
-- Database: PostgreSQL (ILIKE is PostgreSQL-specific; use LIKE in MySQL)
-- =====================================================================

-- ---------- Setup ----------
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    id         INT PRIMARY KEY,
    name       VARCHAR(50),
    department VARCHAR(30),
    salary     INT,
    age        INT,
    city       VARCHAR(30)
);

INSERT INTO employees (id, name, department, salary, age, city) VALUES
(1, 'Aarav',  'Sales', 45000, 28, 'Pune'),
(2, 'Diya',   'IT',    70000, 32, 'Mumbai'),
(3, 'Rohan',  'HR',    40000, 26, 'Pune'),
(4, 'Sneha',  'IT',    85000, 35, 'Delhi'),
(5, 'Karan',  'Sales', 52000, 30, 'Mumbai'),
(6, 'Meera',  'HR',    48000, 29, 'Pune'),
(7, 'Vikram', 'IT',    70000, 40, 'Delhi'),
(8, 'Anaya',  'Sales', 61000, 27, 'Mumbai');

-- =====================================================================
-- ROUND 1: Fundamentals
-- =====================================================================

-- Q1. All columns and rows
SELECT * FROM employees;

-- Q2. Only name and salary
SELECT name, salary FROM employees;

-- Q3. Unique departments
SELECT DISTINCT department FROM employees;

-- Q4. Employees in the IT department
SELECT * FROM employees WHERE department = 'IT';

-- Q5. Name and age of employees earning more than 50000
SELECT name, age FROM employees WHERE salary > 50000;

-- Q6. Pune employees, highest salary first
SELECT * FROM employees WHERE city = 'Pune' ORDER BY salary DESC;

-- Q7. Salary between 45000 and 70000 (BETWEEN is inclusive)
SELECT name, salary FROM employees WHERE salary BETWEEN 45000 AND 70000;

-- Q8. Top 3 highest-paid employees
SELECT * FROM employees ORDER BY salary DESC LIMIT 3;

-- Q9. Number of employees in Sales
SELECT COUNT(*) FROM employees WHERE department = 'Sales';

-- Q10. IT employees earning more than 60000, sorted by name A-Z
SELECT name, department, salary
FROM employees
WHERE department = 'IT' AND salary > 60000
ORDER BY name ASC;

-- Q11. Distinct cities of employees aged 28 to 35, sorted A-Z
SELECT DISTINCT city
FROM employees
WHERE age BETWEEN 28 AND 35
ORDER BY city;

-- Q12. Two lowest-paid employees in Pune or Mumbai
SELECT name, salary
FROM employees
WHERE city IN ('Pune', 'Mumbai')
ORDER BY salary ASC
LIMIT 2;

-- =====================================================================
-- ROUND 2: Harder combinations
-- =====================================================================

-- Q1. Salary NOT between 45000 and 70000
SELECT name, salary FROM employees WHERE salary NOT BETWEEN 45000 AND 70000;

-- Q2. Sort by department A-Z, then salary high to low
SELECT name, department, salary
FROM employees
ORDER BY department ASC, salary DESC;

-- Q3. (Sales OR HR) AND salary < 50000  -> parentheses are required
SELECT name, department, salary
FROM employees
WHERE (department = 'Sales' OR department = 'HR') AND salary < 50000;

-- Q4. Three oldest employees
SELECT name, city FROM employees ORDER BY age DESC LIMIT 3;

-- Q5. Number of different cities
SELECT COUNT(DISTINCT city) FROM employees;

-- Q6. Older than 28, salary at least 50000, outside Pune
SELECT name, age, salary
FROM employees
WHERE age > 28 AND salary >= 50000 AND city <> 'Pune'
ORDER BY salary DESC;

-- Q7. Pagination: salary 40000-60000, skip 2 rows, return next 2
SELECT *
FROM employees
WHERE salary BETWEEN 40000 AND 60000
ORDER BY salary ASC
LIMIT 2 OFFSET 2;

-- Q8. Unique department and city combinations
SELECT DISTINCT department, city
FROM employees
ORDER BY department ASC, city ASC;

-- Q9. Not IT, salary > 45000, in Pune or Mumbai
SELECT name, department, salary
FROM employees
WHERE department <> 'IT'
  AND salary > 45000
  AND city IN ('Pune', 'Mumbai')
ORDER BY salary DESC;

-- Q10. Highest-paid employee younger than 35
SELECT name, department, salary, age
FROM employees
WHERE age < 35
ORDER BY salary DESC
LIMIT 1;

-- =====================================================================
-- ROUND 3: IN, LIKE / ILIKE, GROUP BY, aggregates, HAVING
-- =====================================================================

-- Q1. Employees in Pune or Delhi
SELECT * FROM employees WHERE city IN ('Pune', 'Delhi');

-- Q2. Names starting with 'A'
SELECT name FROM employees WHERE name LIKE 'A%';

-- Q3. Names ending with 'a'
SELECT name FROM employees WHERE name LIKE '%a';

-- Q4. Names containing 'an' in any letter case (PostgreSQL)
SELECT name FROM employees WHERE name ILIKE '%an%';

-- Q5. Employees per department
SELECT department, COUNT(*) AS emp_count
FROM employees
GROUP BY department;

-- Q6. Average salary per city
SELECT city, AVG(salary) AS avg_salary
FROM employees
GROUP BY city;

-- Q7. Highest and lowest salary per department
SELECT department, MAX(salary) AS max_salary, MIN(salary) AS min_salary
FROM employees
GROUP BY department;

-- Q8. Total salary per department, highest first
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
ORDER BY SUM(salary) DESC;

-- Q9. Cities with more than 2 employees (HAVING filters groups)
SELECT city, COUNT(*) AS emp_count
FROM employees
GROUP BY city
HAVING COUNT(*) > 2;

-- Q10. Departments with average salary above 50000
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000
ORDER BY AVG(salary) DESC;

-- Q11. WHERE (before grouping) + HAVING (after grouping)
SELECT city, SUM(salary) AS total_salary
FROM employees
WHERE department IN ('IT', 'Sales')
GROUP BY city
HAVING SUM(salary) > 100000;

-- Q12. Departments with at least 2 employees whose name contains 'a'
SELECT department, COUNT(*) AS emp_count
FROM employees
WHERE name ILIKE '%a%'
GROUP BY department
HAVING COUNT(*) >= 2
ORDER BY emp_count DESC;
