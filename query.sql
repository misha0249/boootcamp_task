-- Q1
SELECT customer_id, COUNT(order_id) AS order_count
FROM orders
GROUP BY customer_id;

-- Q2
SELECT product_id, SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_id;

-- Q3
SELECT category, AVG(price) AS avg_price
FROM products
GROUP BY category;

-- Q4
SELECT category, MAX(price) AS most_expensive, MIN(price) AS cheapest
FROM products
GROUP BY category;

-- Q5
SELECT dept_id, COUNT(emp_id) AS employee_count
FROM employees
GROUP BY dept_id;

-- Q6
SELECT dept_id, SUM(salary) AS total_salary
FROM employees
GROUP BY dept_id
HAVING SUM(salary) > 150000;

-- Q7
SELECT *
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

-- Q8
SELECT *
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- Q9
SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Q10
SELECT *
FROM exam_scores
WHERE subject_id = 1
AND marks = (SELECT MAX(marks) FROM exam_scores WHERE subject_id = 1);

-- Q11
SELECT *
FROM products
WHERE product_id IN (SELECT DISTINCT product_id FROM orders);

-- Q12
SELECT o.*, c.name, c.city
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Q13
SELECT p.product_name, p.category, o.quantity * p.price AS total_amount
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id;

-- Q14
SELECT c.*, o.order_id, o.product_id, o.quantity
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Q15
SELECT s.student_name, sub.subject_name, e.marks
FROM exam_scores e
JOIN students s ON e.student_id = s.student_id
JOIN subjects sub ON e.subject_id = sub.subject_id;

-- Q16
SELECT e.emp_name, d.dept_name, d.location
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

-- Q17
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Q18
SELECT c.name, SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 1;

-- Q19
SELECT s.class, AVG(e.marks) AS avg_marks
FROM exam_scores e
JOIN students s ON e.student_id = s.student_id
WHERE e.subject_id = 1
GROUP BY s.class;

-- Q20
SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE dept_id = e.dept_id
);
