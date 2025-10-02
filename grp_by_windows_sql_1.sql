--Assumptions:
--The employees table has 100 records
--There are 7 distinct dept_id values

SELECT dept_id, SUM(salary)
FROM employees
GROUP BY dept_id;
--Query 1 returns 7 records → GROUP BY aggregates and groups

SELECT dept_id, SUM(salary) OVER (PARTITION BY dept_id)
FROM employees;
--Query 2 returns 100 records → Window function maintains row-level granularity

