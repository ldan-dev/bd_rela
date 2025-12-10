-- Leonardo Daniel Aviña Neri

SELECT * FROM employee_demographics;

SELECT first_name, last_name, birth_date FROM employee_demographics;

SELECT first_name, last_name, birth_date, age + 10 FROM employee_demographics;

SELECT first_name, last_name, birth_date, age + 10 AS age2 FROM employee_demographics;

# PEMDAS: Parentheses, Exponents, Multiplication, Division, Addition, Subtraction

SELECT first_name, last_name, birth_date, (age + 10) * 2 - 1 FROM employee_demographics;

# DISTINCT: unique values

SELECT gender from employee_demographics;

SELECT DISTINCT gender FROM employee_demographics;

SELECT DISTINCT gender, first_name FROM employee_demographics;


# --- WHERE clause ---

SELECT *
FROM employee_salary WHERE first_name = 'Leslie';

SELECT *
FROM employee_salary WHERE salary >= 50000;

SELECT *
FROM employee_salary WHERE salary < 50000;


SELECT *
FROM employee_demographics WHERE gender != 'Female';


SELECT *
FROM employee_demographics WHERE birth_date > '1985-01-01';

-- Logical Operators: AND, OR, NOT

SELECT *
FROM employee_demographics WHERE birth_date > '1985-01-01' AND gender = 'Male';


SELECT *
FROM employee_demographics WHERE birth_date > '1985-01-01' OR gender = 'Male';


SELECT *
FROM employee_demographics WHERE birth_date > '1985-01-01' AND NOT gender = 'Male';


SELECT *
FROM employee_demographics WHERE (birth_date > '1985-01-01' AND age = 29) OR age > 55;

-- LIKE operator: for pattern matching
-- %: zero or more characters (anything)
-- _: exactly one character

SELECT * FROM employee_demographics WHERE first_name LIKE 'A%'; # names that start with A

SELECT * FROM employee_demographics WHERE first_name LIKE 'An%'; # names that start with An

SELECT * FROM employee_demographics WHERE first_name LIKE 'A__'; # A + 2 characters

SELECT * FROM employee_demographics WHERE first_name LIKE 'A___%';

SELECT * FROM employee_demographics WHERE birth_date LIKE '1989%'; # born in 1989

