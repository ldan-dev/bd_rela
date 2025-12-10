-- Leonardo Daniel Aviña Neri

# LIMIT

SELECT *
FROM employee_demographics
LIMIT 5;  -- Get the first 5 rows

# the 3 oldest people
SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3;

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1; -- Skip the first 2 rows and get the next 1 row (3rd oldest)

-- ALIASING: change the name of a column or table in the output

SELECT gender, AVG(age) AS average_age
FROM employee_demographics
GROUP BY gender
HAVING average_age > 40;

SELECT gender, AVG(age) average_age
FROM employee_demographics
GROUP BY gender
HAVING average_age > 40;
