# a temporary table is a special type of table that stores data only for the duration of a specific database session or connection.
# They are automatically dropped when the session ends
# Data Manipulation: You can perform most SQL operations on them just like regular tables,
# including SELECT, INSERT, UPDATE, DELETE, and adding indexes for performance.

CREATE TEMPORARY TABLE temp_table
(
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    fav_movie VARCHAR(100)
);

SELECT * FROM temp_table;

INSERT INTO temp_table VALUES ('Dani', 'Aviña', 'The Prestige');

SELECT *
FROM employee_salary;

# more complex temp_table

CREATE TEMPORARY TABLE sal_over_50k
SELECT *
FROM employee_salary
WHERE salary >=50000;

SELECT * FROM sal_over_50k;