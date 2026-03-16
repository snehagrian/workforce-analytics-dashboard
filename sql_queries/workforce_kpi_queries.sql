-- Total employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Active employees
SELECT COUNT(*) AS active_employees
FROM employees
WHERE status = 'Active';

-- Exited employees
SELECT COUNT(*) AS exited_employees
FROM employees
WHERE status IN ('Resigned', 'Terminated');

-- Attrition rate
SELECT 
    ROUND(
        (COUNT(*) FILTER (WHERE status IN ('Resigned', 'Terminated')) * 100.0) / COUNT(*),
        2
    ) AS attrition_rate_percent
FROM employees;

-- Headcount by department
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC;

-- Average salary by department
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
ORDER BY avg_salary DESC;

-- Hiring trend by month
SELECT DATE_TRUNC('month', hire_date) AS hire_month,
       COUNT(*) AS hires
FROM employees
GROUP BY hire_month
ORDER BY hire_month;

-- Exit trend by month
SELECT DATE_TRUNC('month', exit_date) AS exit_month,
       COUNT(*) AS exits
FROM employees
WHERE exit_date IS NOT NULL
GROUP BY exit_month
ORDER BY exit_month;

/*
===========================================
Workforce Analytics KPI Queries
Project: Workforce Analytics Dashboard
===========================================
Dataset Table: employees
Columns:
employee_id
employee_name
department
location
hire_date
exit_date
status
salary
performance_rating
===========================================
*/

------------------------------------------------
-- 1. Total Employees
------------------------------------------------
SELECT COUNT(*) AS total_employees
FROM employees;


------------------------------------------------
-- 2. Active Employees
------------------------------------------------
SELECT COUNT(*) AS active_employees
FROM employees
WHERE status = 'Active';


------------------------------------------------
-- 3. Exited Employees
------------------------------------------------
SELECT COUNT(*) AS exited_employees
FROM employees
WHERE status IN ('Resigned', 'Terminated');


------------------------------------------------
-- 4. Attrition Rate
------------------------------------------------
SELECT 
ROUND(
    (COUNT(*) FILTER (WHERE status IN ('Resigned','Terminated')) * 100.0) 
    / COUNT(*),
2
) AS attrition_rate_percent
FROM employees;


------------------------------------------------
-- 5. Headcount by Department
------------------------------------------------
SELECT department,
COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC;


------------------------------------------------
-- 6. Average Salary by Department
------------------------------------------------
SELECT department,
AVG(salary) AS avg_salary
FROM employees
GROUP BY department
ORDER BY avg_salary DESC;


------------------------------------------------
-- 7. Employees by Location
------------------------------------------------
SELECT location,
COUNT(*) AS employee_count
FROM employees
GROUP BY location
ORDER BY employee_count DESC;


------------------------------------------------
-- 8. Hiring Trend by Month
------------------------------------------------
SELECT DATE_TRUNC('month', hire_date) AS hire_month,
COUNT(*) AS hires
FROM employees
GROUP BY hire_month
ORDER BY hire_month;


------------------------------------------------
-- 9. Exit Trend by Month
------------------------------------------------
SELECT DATE_TRUNC('month', exit_date) AS exit_month,
COUNT(*) AS exits
FROM employees
WHERE exit_date IS NOT NULL
GROUP BY exit_month
ORDER BY exit_month;


------------------------------------------------
-- 10. Performance Rating Distribution
------------------------------------------------
SELECT performance_rating,
COUNT(*) AS employee_count
FROM employees
GROUP BY performance_rating
ORDER BY performance_rating;