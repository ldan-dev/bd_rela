# Window functions:
# Window functions perform calculations across a set of table rows that are related to the current row.
# They are often used for ranking, running totals, moving averages, and other cumulative calculations.
# OVER() clause is used to define the window or set of rows for the function to operate on.
# PARTITION BY clause divides the result set into partitions to which the window function is applied.


SELECT gender, AVG(salary)
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id
GROUP BY gender;

# mean salary of each employee (his own salary)
SELECT gender, AVG(salary) OVER()
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;

# salary of each employee vs mean salary
SELECT gender, AVG(salary) OVER(PARTITION BY gender)
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;


SELECT gender, d.first_name, salary, AVG(salary) OVER(PARTITION BY gender) avg_sal
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;

# rolling total: is the cumulative sum of salaries for each gender
SELECT d.employee_id, gender, d.first_name, salary,
       SUM(salary) OVER(PARTITION BY gender ORDER BY d.employee_id) rolling_total
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;


# ROW_NUMBER(): assigns a unique sequential integer to rows within a partition of a result set. NO duplicates
SELECT d.employee_id, gender, d.first_name, salary,
       ROW_NUMBER() OVER()
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;


SELECT d.employee_id, gender, salary,
       ROW_NUMBER() OVER(PARTITION BY gender)
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;


# RANK(): assigns a rank to each row within a partition of a result set. Duplicates get the same rank, and the next rank is skipped.
# For example, if two rows are tied for rank 1, the next rank will be 3.
# DENSE_RANK(): similar to RANK(), but does not skip ranks when there are ties.
SELECT d.employee_id, gender, salary,
       ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary) row_gender,
       RANK() OVER(PARTITION BY gender ORDER BY salary) rank_gender,
       DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary) drank_gender
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id;
