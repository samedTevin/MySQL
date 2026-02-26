-- Window Functions

CREATE DATABASE window_funcs;
USE window_funcs;

CREATE TABLE employees (
    emp_no INT PRIMARY KEY AUTO_INCREMENT,
    department VARCHAR(20),
    salary INT
);
 
INSERT INTO employees (department, salary) VALUES
('engineering', 80000),
('engineering', 69000),
('engineering', 70000),
('engineering', 103000),
('engineering', 67000),
('engineering', 89000),
('engineering', 91000),
('sales', 59000),
('sales', 70000),
('sales', 159000),
('sales', 72000),
('sales', 60000),
('sales', 61000),
('sales', 61000),
('customer service', 38000),
('customer service', 45000),
('customer service', 61000),
('customer service', 40000),
('customer service', 31000),
('customer service', 56000),
('customer service', 55000);

/*
Window functions perform aggregate
operations on groups of rows, but they
produce a result FOR EACH ROW.
*/

-- Using OVER()
-- AVG(salary) OVER()

-- The OVER() clause constructs a window. When it's empty, the window will include all records.

SELECT emp_no, department, salary, AVG(salary) OVER() FROM employees;

SELECT 
    emp_no, 
    department, 
    salary, 
    MIN(salary) OVER(),
    MAX(salary) OVER()
FROM employees;

 
 
 -- PARTITION BY
 -- AVG(salary) OVER(PARTITION BY department)
 
 -- Inside of the OVER(), use PARTITION BY to form rows into groups of row
 
SELECT 
    emp_no, 
    department, 
    salary, 
    AVG(salary) OVER(PARTITION BY department) AS dept_avg,
    AVG(salary) OVER() AS company_avg
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary, 
    COUNT(*) OVER(PARTITION BY department) as dept_count,
    COUNT(*) OVER() as total_count
FROM employees;

 
SELECT 
    emp_no, 
    department, 
    salary, 
    SUM(salary) OVER(PARTITION BY department) AS dept_payroll,
    SUM(salary) OVER() AS total_payroll
FROM employees;


-- ORDER BY with Windows
-- OVER(ORDER BY salary DESC)

-- Use ORDER BY inside of the OVER() clause to re-order rows within each window.

SELECT 
    emp_no, 
    department, 
    salary, 
    SUM(salary) OVER(PARTITION BY department ORDER BY salary) AS rolling_dept_salary,
    SUM(salary) OVER(PARTITION BY department) AS total_dept_salary
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary, 
    SUM(salary) OVER(PARTITION BY department ORDER BY salary DESC) AS rolling_dept_salary,
    SUM(salary) OVER(PARTITION BY department) AS total_dept_salary
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary, 
    MIN(salary) OVER(PARTITION BY department ORDER BY salary) as rolling_min
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary, 
    MIN(salary) OVER(PARTITION BY department ORDER BY salary DESC) as rolling_min
FROM employees;


-- RANK()
-- RANK() is a window function that assigns a rank based on ORDER BY.
-- Rows with the same value get the same rank, and gaps appear (1,2,2,4).
-- Used for leaderboards, top-N, analytics.
-- Does NOT need GROUP BY; window functions work per row, not aggregate.
-- Syntax: RANK() OVER (PARTITION BY col ORDER BY col2).

SELECT emp_no, department, salary, 
RANK() OVER(PARTITION BY department ORDER BY salary DESC) as dept_salary_rank,
RANK() OVER(ORDER BY salary DESC) AS overall_salary_rank
FROM employees;


SELECT emp_no, department, salary, 
RANK() OVER(PARTITION BY department ORDER BY salary DESC) as dept_salary_rank,
RANK() OVER(ORDER BY salary DESC) AS overall_salary_rank
FROM employees
ORDER BY department;


-- ROW_NUMBER()
-- ROW_NUMBER() is a window function that gives a unique sequential number
-- to each row based on ORDER BY (1,2,3,... no ties).
-- Useful for pagination, picking the first row per group, de-duplicating.
-- Does NOT require GROUP BY; works with OVER() and optional PARTITION BY.


SELECT emp_no, department, salary,
ROW_NUMBER() OVER(PARTITION BY department ORDER BY salary DESC) as dept_row_number, 
RANK() OVER(PARTITION BY department ORDER BY salary DESC) as dept_salary_rank,
RANK() OVER(ORDER BY salary DESC) AS overall_salary_rank
FROM employees
ORDER BY department;


-- DENSE_RANK
-- DENSE_RANK() is a window function that ranks rows like RANK() 
-- but WITHOUT gaps (1,2,2,3 instead of 1,2,2,4).
-- Used when ties should share rank but next rank should not skip.
-- Works with OVER() and optional PARTITION BY; no GROUP BY needed.

SELECT 
    emp_no, 
    department, 
    salary,
    ROW_NUMBER() OVER(PARTITION BY department ORDER BY SALARY DESC) as dept_row_number,
    RANK() OVER(PARTITION BY department ORDER BY SALARY DESC) as dept_salary_rank,
    RANK() OVER(ORDER BY salary DESC) as overall_rank,
    DENSE_RANK() OVER(ORDER BY salary DESC) as overall_dense_rank,
    ROW_NUMBER() OVER(ORDER BY salary DESC) as overall_num
FROM employees ORDER BY overall_rank;


-- NTILE()
-- NTILE(n) divides rows into n equal-sized groups (buckets) based on ORDER BY.
-- Useful for quartiles, percentiles, segmentation (e.g., NTILE(4) = quartiles).
-- Assigns bucket numbers 1..n to each row.
-- Works with OVER() and optional PARTITION BY; no GROUP BY required.
-- Note:
-- If not divisible (e.g., 21 rows), early groups get the extra rows first.

SELECT 
    emp_no, 
    department, 
    salary,
    NTILE(4) OVER(PARTITION BY department ORDER BY salary DESC) AS dept_salary_quartile,
	NTILE(4) OVER(ORDER BY salary DESC) AS salary_quartile
FROM employees;

-- FIRST_VALUE, LAST_VALUE AND NTH_VALUE
-- FIRST_VALUE(col): returns the first value in the window frame
-- LAST_VALUE(col): returns the last value in the window frame
-- NTH_VALUE(col, n): returns the nth value in the window frame
-- ORDER BY defines the value order for all three.
-- Useful for baseline, latest value, or a specific position lookup.
-- Works with OVER(); no GROUP BY needed.


SELECT 
    emp_no, 
    department, 
    salary,
    FIRST_VALUE(emp_no) OVER(PARTITION BY department ORDER BY salary DESC) as highest_paid_dept,
    FIRST_VALUE(emp_no) OVER(ORDER BY salary DESC) as highest_paid_overall
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary,
    LAST_VALUE(emp_no) OVER(PARTITION BY department ORDER BY salary DESC) as highest_paid_dept,
    LAST_VALUE(emp_no) OVER(ORDER BY salary DESC) as highest_paid_overall
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary,
    NTH_VALUE(emp_no,2) OVER(PARTITION BY department ORDER BY salary DESC) as highest_paid_dept,
    NTH_VALUE(emp_no,2) OVER(ORDER BY salary DESC) as highest_paid_overall
FROM employees;

-- LEAD and LAG

-- LEAD(col, offset) returns the value from the next row (or nth next row)
-- based on the ORDER BY in the window.
-- Used to compare current row with the following row (trend, change, gaps).
-- If next row doesn't exist, returns NULL unless a default value is provided.
-- Works with OVER(ORDER BY ...); no GROUP BY needed.

-- LAG(col, offset) returns the value from the previous row (or nth previous row)
-- according to the window ORDER BY.
-- Useful for comparing current row to the previous one (differences, trends).
-- If previous row doesn't exist, returns NULL unless a default is provided.
-- Works with OVER(ORDER BY ...); no GROUP BY required.

SELECT 
    emp_no, 
    department, 
    salary,
    LAG(salary) OVER(ORDER BY salary DESC) as salary_diff
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary,
    LEAD(salary) OVER(ORDER BY salary DESC) as salary_diff
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary,
    salary - LAG(salary) OVER(ORDER BY salary DESC) as salary_diff
FROM employees;
 
SELECT 
    emp_no, 
    department, 
    salary,
    salary - LAG(salary) OVER(PARTITION BY department ORDER BY salary DESC) as dept_salary_diff
FROM employees;

SELECT 
    emp_no, 
    department, 
    salary,
    salary - LEAD(salary) OVER(PARTITION BY department ORDER BY salary DESC) as dept_salary_diff
FROM employees;

