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