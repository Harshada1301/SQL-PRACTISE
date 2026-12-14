-- =====================================================================
-- SQL Practice 02: JOINs (Round 4)
-- Author: Harshada Borse
-- Topics: INNER / LEFT / RIGHT / FULL JOIN, anti-join, self join,
--         JOIN with GROUP BY, HAVING and COALESCE
-- Database: PostgreSQL (FULL JOIN is not supported in MySQL)
-- =====================================================================

-- ---------- Setup ----------
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(30),
    location  VARCHAR(30)
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    name       VARCHAR(50),
    salary     INT,
    dept_id    INT REFERENCES departments(dept_id),
    manager_id INT
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'Sales',   'Pune'),
(2, 'IT',      'Mumbai'),
(3, 'HR',      'Delhi'),
(4, 'Finance', 'Pune');   -- no employees on purpose

INSERT INTO employees (emp_id, name, salary, dept_id, manager_id) VALUES
(1, 'Aarav',  45000, 1,    5),
(2, 'Diya',   70000, 2,    4),
(3, 'Rohan',  40000, 3,    6),
(4, 'Sneha',  85000, 2,    NULL),
(5, 'Karan',  52000, 1,    NULL),
(6, 'Meera',  48000, 3,    NULL),
(7, 'Vikram', 70000, NULL, 4),   -- no department on purpose
(8, 'Anaya',  61000, 1,    5);

-- Q1. INNER JOIN: employee name with department name (7 rows)
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d ON d.dept_id = e.dept_id;

-- Q2. Employees in Pune-based departments, highest salary first
SELECT e.name, e.salary
FROM employees e
INNER JOIN departments d ON d.dept_id = e.dept_id
WHERE d.location = 'Pune'
ORDER BY e.salary DESC;

-- Q3. LEFT JOIN: every employee, even without a department (8 rows)
SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d ON d.dept_id = e.dept_id;

-- Q4. LEFT JOIN from departments: every department, even without employees
SELECT e.name, d.dept_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id;

-- Q5. Anti-join: departments that have no employees
SELECT d.dept_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

-- Q6. Employee count per department (Finance shows 0)
SELECT d.dept_name, COUNT(e.emp_id) AS emp_count
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Q7. Departments with average salary above 50000
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM departments d
INNER JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING AVG(e.salary) > 50000
ORDER BY AVG(e.salary) DESC;

-- Q8. Self join: employee and their manager (managers can be NULL)
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- Q9. Self join: employees who earn more than their manager
SELECT e.name AS employee, m.name AS manager
FROM employees e
INNER JOIN employees m ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- Q10. Managers with at least 2 direct reports
SELECT m.name AS manager, COUNT(e.emp_id) AS team_size
FROM employees e
INNER JOIN employees m ON e.manager_id = m.emp_id
GROUP BY m.name
HAVING COUNT(e.emp_id) >= 2;

-- Q11. FULL JOIN: unmatched rows from both tables (9 rows)
SELECT e.name AS employee_name, d.dept_name AS department_name
FROM employees e
FULL JOIN departments d ON e.dept_id = d.dept_id;

-- Q12. Total salary per department, 0 for departments with no employees
SELECT d.dept_name, COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_salary DESC;
