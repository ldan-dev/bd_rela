# string functions


# length: we can use it to validate phone numbers (10 chars)
SELECT LENGTH('daniel');

SELECT first_name, LENGTH(first_name) len
FROM employee_demographics
ORDER BY len DESC;


# upper
# lower

SELECT UPPER('daniel');
SELECT LOWER('DANIEL');


SELECT first_name, UPPER(first_name)
FROM employee_demographics;


# trim: remove spaces from right and left
SELECT TRIM('    sky     ');

# ltrim: remove spaces from left
SELECT LTRIM('    sky     ');

# rtrim: remove spaces from right
SELECT RTRIM('    sky     ');

# in SQL strings starts with 1 index (NO 0)
# LEFT(str, N): select the chars from left (1) to N
# RIGHT(str, N): select the chars from right (end) to N
# RIGHT(str, from, N): select the N chars starting in 'from'

SELECT first_name,
       LEFT(first_name, 3),
       RIGHT(first_name, 3),
       SUBSTR(first_name, 3, 2),
       SUBSTR(birth_date, 6, 2) month
FROM employee_demographics;

# REPLACE(str, old, new)
SELECT first_name, REPLACE(first_name, 'A', 'Z')
FROM employee_demographics;

# LOCATE('search', str): search 'search' in str, 0 if it's not founded
SELECT first_name, LOCATE('An', first_name)
FROM employee_demographics;

# concatenate N strings
SELECT first_name, last_name,
       CONCAT(first_name, ' ', last_name) full_name
FROM employee_demographics;