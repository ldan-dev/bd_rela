# min: 2:20

# CTE:
# In MySQL, a
# Common Table Expression (CTE) is a temporary, named result set that you can reference within the scope of a single
# SELECT, INSERT, UPDATE, or DELETE statement. CTEs were introduced in MySQL 8.0 to improve query readability,
# reusability, and enable recursive queries
# Key Benefits
# Improved Readability: CTEs break down complex queries into smaller, logical, and more manageable parts, making the SQL code easier to understand and maintain.
# Reusability: A single CTE can be referenced multiple times within the same query, avoiding code duplication.
# Recursion: Recursive CTEs are essential for handling hierarchical data structures, such as organizational charts or family trees, a feature not possible with
# standard subqueries.Alternative to Subqueries/Views: They provide an alternative to complex subqueries or temporary tables without the overhead
# of creating persistent database objectsk

# WITH cte_name (column1, column2, ...) AS (
#     -- CTE query definition (a SELECT statement)
#     SELECT ...
#     FROM ...
#     WHERE ...
# )
# -- Main query that uses the CTE
# SELECT ...
# FROM cte_name
# WHERE ...;

# before CTE:
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics as dem
JOIN employee_salary sal
ON dem.employee_id = sal.employee_id
GROUP BY gender;

# the same with CTE:
# cte_example -> the name of the cte
WITH cte_example AS (
    SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
    FROM employee_demographics as dem
    JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id
    GROUP BY gender
)
SELECT * FROM cte_example;

# the cte can change the column names without 'alias', even if there's an alias in the sql statement
WITH cte_example (Gender, AVG_sal, MAX_sal, MIN_sal, COUNT_sal) AS (
    SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
    FROM employee_demographics as dem
    JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id
    GROUP BY gender
)
SELECT * FROM cte_example;


# avg salary of men and women assemble
WITH cte_example AS (
    SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
    FROM employee_demographics as dem
    JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id
    GROUP BY gender
)
SELECT AVG(avg_sal) FROM cte_example;

# if we wanna make this with subqueries:

SELECT AVG(avg_sal) FROM (
    SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
    FROM employee_demographics as dem
    JOIN employee_salary sal
    ON dem.employee_id = sal.employee_id
    GROUP BY gender
) ex_subquery;

# more complex cte:
WITH cte1 AS
(
    SELECT employee_id, gender, birth_date
    FROM employee_demographics
    WHERE birth_date > '1985-01-01'
),
cte2 AS
(
    SELECT employee_id, salary
    FROM employee_salary
)
SELECT * FROM cte1
JOIN cte2
ON cte1.employee_id = cte2.employee_id;

# min: 2h30