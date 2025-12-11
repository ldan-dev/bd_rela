-- Leonardo Daniel Aviña Neri
# UNION: allows to combine rows together # like adding in a queue
# SELECT1 + UNION + SELECT2


# the first rows are the age and gender (both from demogr) and the seconds are the first and last name (from) salary
# useless
SELECT age, gender
FROM employee_demographics
UNION
SELECT first_name, last_name
FROM employee_salary;


# UNION = UNION DISTINCT, by default, union just takes distinct values
# 12 rows:
SELECT first_name, last_name
FROM employee_demographics
UNION DISTINCT
SELECT first_name, last_name
FROM employee_salary;

# 23 rows:
SELECT first_name, last_name
FROM employee_demographics
UNION ALL
SELECT first_name, last_name
FROM employee_salary;


SELECT first_name, last_name, 'Old' As Label
FROM employee_demographics
WHERE age > 50
UNION
SELECT first_name, last_name, 'Highly Paid Employee' As Label
FROM employee_salary
WHERE salary > 70000
;


SELECT first_name, last_name, 'Old Man' As Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Lady' As Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' As Label
FROM employee_salary
WHERE salary > 70000
;


SELECT first_name, last_name, 'Old Man' As Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Lady' As Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' As Label
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name, last_name
;

# min 1:34