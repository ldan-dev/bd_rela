-- Leonardo Daniel Aviña Neri
# subquery

SELECT employee_id
     FROM employee_salary
     WHERE dept_id=1;

# select the employes with dept_id=1
SELECT *
FROM employee_demographics
WHERE employee_id IN
    (SELECT employee_id
     FROM employee_salary
     WHERE dept_id=1);

# if we wanted use JOINS:
SELECT *
FROM employee_demographics d
JOIN employee_salary s
ON d.employee_id = s.employee_id
WHERE s.dept_id = 1;

# compare salary vs global AVG
SELECT first_name, salary,
       (SELECT AVG(salary)
        FROM employee_salary) average
FROM employee_salary;


SELECT gender,
       AVG(age),
       MAX(age),
       MIN(age),
       COUNT(age)
FROM employee_demographics
GROUP BY gender;

# using it like a subquery
# if we use a subquery like a table, we must give it an alias

SELECT AVG(`AVG(age)`)
FROM (
    SELECT gender,
       AVG(age),
       MAX(age),
       MIN(age),
       COUNT(age)
FROM employee_demographics
GROUP BY gender
     ) subq;

SELECT AVG(mean_age) mean
FROM (
    SELECT gender,
       AVG(age) mean_age,
       MAX(age) max_age,
       MIN(age) min_age,
       COUNT(age) count_age
FROM employee_demographics
GROUP BY gender
     ) subq;