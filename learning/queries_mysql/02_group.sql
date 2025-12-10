-- Leonardo Daniel Aviña Neri
--  SELECT .. FROM .. WHERE column LIKE pattern;
-- aggregate functions: COUNT, SUM, AVG, MIN, MAX

SELECT * FROM employee_demographics;

-- if where selecting the same column as group by, it could works, otherwise, if there are other columns, it will throw an error
SELECT gender FROM employee_demographics GROUP BY gender;

SELECT gender, COUNT(*) FROM employee_demographics GROUP BY gender;

SELECT gender, AVG(age) FROM employee_demographics GROUP BY gender;


SELECT occupation FROM employee_salary GROUP BY occupation; # 11 rows

# we'll see 2 office managners, because they don't have the same salary
SELECT occupation, salary FROM employee_salary GROUP BY occupation, salary; # 12 rows

SELECT gender, MAX(age), MIN(age), AVG(age), SUM(age), COUNT(age) FROM employee_demographics GROUP BY gender;

-- ORDER BY clause

SELECT * FROM employee_demographics ORDER BY first_name ; # ascending order by default
SELECT * FROM employee_demographics ORDER BY first_name DESC ; # descending order

SELECT * FROM employee_demographics ORDER BY age; -- ascending order by default

SELECT * FROM employee_demographics ORDER BY gender, age; # ordering first the gender (A-Z), then by age (ascending). Like sorting grouped data

SELECT * FROM employee_demographics ORDER BY gender, age DESC ;
SELECT * FROM employee_demographics ORDER BY gender DESC , age ;


SELECT * FROM employee_demographics ORDER BY age, gender; # useless

#ordering by position of the column
# 5 = gender, 4 = age
SELECT * FROM employee_demographics ORDER BY 5, 4;

-- ----- HAVING -------
# WHERE: filters rows before grouping
# HAVING: filters groups after grouping

# bad:
# SELECT gender, AVG(age) FROM employee_demographics WHERE AVG(age) > 10 GROUP BY gender;

SELECT gender, AVG(age) FROM employee_demographics GROUP BY gender HAVING AVG(age) > 40;

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 50000;


