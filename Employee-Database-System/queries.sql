-- All employees with department names
SELECT e.emp_name, e.salary, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

-- Employees earning more than 50,000
SELECT emp_name, salary
FROM employees
WHERE salary > 50000;

-- Average salary by department
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Highest paid employee
SELECT emp_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 1;
