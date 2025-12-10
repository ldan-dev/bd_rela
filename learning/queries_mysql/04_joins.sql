-- Leonardo Daniel Aviña Neri

# joins: INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

-- INNER JOIN: returns only matching rows from both tables

# if we simply use JOIN, it will be an INNER JOIN by default. We can also write INNER JOIN for clarity

SELECT * FROM employee_demographics
JOIN employee_salary
    ON employee_demographics.employee_id = employee_salary.employee_id;

-- using table aliases for brevity
SELECT * FROM employee_demographics dem
JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id;

SELECT dem.employee_id, age, occupation
FROM employee_demographics dem
JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id;