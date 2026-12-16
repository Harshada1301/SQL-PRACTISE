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


-- =====================================================================
-- SQL Practice 03: JOINs on customers / orders / products
-- Author: Harshada Borse
-- Topics: INNER / LEFT JOIN, anti-join, 3-table joins, GROUP BY, HAVING,
--         COUNT vs SUM, COUNT(DISTINCT), COALESCE, arithmetic in SUM
-- Database: PostgreSQL
-- =====================================================================

-- ---------- Setup ----------
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(50),
    city        VARCHAR(30)
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(50),
    price        INT
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),  -- NULL = guest order
    product_id  INT REFERENCES products(product_id),
    quantity    INT,
    order_date  DATE
);

INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Aarav', 'Pune'),
(2, 'Diya',  'Mumbai'),
(3, 'Rohan', 'Delhi'),
(4, 'Sneha', 'Pune'),
(5, 'Karan', 'Mumbai');   -- has no orders on purpose

INSERT INTO products (product_id, product_name, price) VALUES
(1, 'Keyboard', 1500),
(2, 'Mouse',     800),
(3, 'Monitor', 12000),
(4, 'Webcam',   3000);    -- never ordered on purpose

INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(101, 1,    1, 2, '2026-01-05'),
(102, 2,    2, 1, '2026-01-12'),
(103, 1,    3, 1, '2026-02-03'),
(104, 3,    1, 3, '2026-02-14'),
(105, 4,    2, 2, '2026-03-01'),
(106, NULL, 3, 1, '2026-03-09'),   -- guest order, no customer
(107, 2,    1, 1, '2026-03-20');

-- =====================================================================
-- WARM-UP
-- =====================================================================

-- W1. INNER JOIN: customer name with each order (6 rows)
SELECT c.name, o.order_id
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- W2. Every order, even guest orders with no customer (7 rows)
SELECT o.order_id, c.name
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id;

-- W3. Anti-join: customers who never placed an order
SELECT c.name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- =====================================================================
-- NO-HINT TEST (10 questions)
-- =====================================================================

-- Q1. Every customer with their order ids; customers without orders too
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Q2. Products that have never been ordered
SELECT p.product_name
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;

-- Q3. Every order with customer name and product name (3 tables)
--     orders is the "keep everything" table, so it goes after FROM
SELECT o.order_id, c.name, p.product_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN products  p ON o.product_id  = p.product_id;

-- Q4. Number of orders per customer, 0 for customers with none
--     COUNT(column) ignores NULLs, so Karan gets 0
SELECT c.name, COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

-- Q5. Total quantity ordered per product, 0 for unordered, highest first
--     SUM adds quantities (COUNT would only count rows)
SELECT p.product_name, COALESCE(SUM(o.quantity), 0) AS total_quantity
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC;

-- Q6. Total amount spent per customer (quantity x price), 0 if none
SELECT c.name, COALESCE(SUM(p.price * o.quantity), 0) AS total_spent
FROM customers c
LEFT JOIN orders   o ON c.customer_id = o.customer_id
LEFT JOIN products p ON o.product_id  = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- Q7. Customers who spent more than 2000 in total (HAVING filters groups)
SELECT c.name, SUM(p.price * o.quantity) AS total_spent
FROM customers c
INNER JOIN orders   o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id  = p.product_id
GROUP BY c.customer_id, c.name
HAVING SUM(p.price * o.quantity) > 2000
ORDER BY total_spent DESC;

-- Q8. Number of orders placed by customers of each city
SELECT c.city, COUNT(o.order_id) AS order_count
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY order_count DESC;

-- Q9. Customers who ordered a Keyboard or a Mouse, each only once
SELECT DISTINCT c.name
FROM customers c
INNER JOIN orders   o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id  = p.product_id
WHERE p.product_name IN ('Keyboard', 'Mouse');

-- Q10. Products ordered by at least 2 different customers
--      COUNT(DISTINCT ...) counts unique customers and ignores the NULL
--      customer of order 106
SELECT p.product_name, COUNT(DISTINCT o.customer_id) AS customer_count
FROM products p
INNER JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING COUNT(DISTINCT o.customer_id) >= 2
ORDER BY customer_count DESC;
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_salary DESC;
