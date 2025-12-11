# Leonardo Daniel Aviña Neri

SELECT first_name, age,
CASE
    WHEN age <=30 THEN 'young'
END
FROM employee_demographics;

SELECT first_name, age,
CASE
    WHEN age <=30 THEN 'young'
    WHEN age BETWEEN 31 AND 60 THEN 'old'
    WHEN age >= 61 THEN 'On death\'s door'
END AS status
FROM employee_demographics;

# bonus
# < 50000 = 5%
# > 50000 = 7%
# Finance = 10%

SELECT *
FROM parks_departments; # Finance = 6

SELECT first_name, occupation, salary,
CASE
   WHEN dept_id = 6 THEN '10%'
   WHEN salary > 5000 THEN '7%'
   WHEN salary < 5000 THEN '5%'
END bonus
FROM employee_salary;

SELECT *
FROM employee_salary;