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


-- Outer joins: LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN

# LEFT JOIN = LEFT OUTER JOIN: returns all rows from the left table and matching rows from the right table

# select all from demographics, even if they don't have a salary record
SELECT *
FROM employee_demographics dem
LEFT JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id;

# RIGHT JOIN = RIGHT OUTER JOIN: returns all rows from the right table and matching rows from the left table

# Ron (id=2) has no demographics record, but has a salary record
SELECT *
FROM employee_demographics dem
RIGHT JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id;

-- SELF JOIN: joining a table to itself

SELECT *
FROM employee_salary em1
JOIN employee_salary em2
    ON em1.employee_id = em2.employee_id
;

# for instance, find the secret's santa:
SELECT *
FROM employee_salary em1
JOIN employee_salary em2
    ON em1.employee_id + 1 = em2.employee_id
;

SELECT em1.employee_id AS santa_id, em1.first_name AS santa,
       em2.employee_id AS receiver_id, em2.first_name AS receiver
FROM employee_salary em1
JOIN employee_salary em2
    ON em1.employee_id + 1 = em2.employee_id
;

-- Joining multiple tables

SELECT * FROM parks_departments; # reference table

SELECT dem.employee_id, age, occupation, department_id, department_name
FROM employee_demographics dem
JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id
JOIN parks_departments pd
    ON sal.dept_id = pd.department_id;

#(min 1:27)