
# stored procedure in MySQL is a set of pre-compiled SQL statements with a unique name, stored on the database server,
#     that can be executed repeatedly by applications or users. They are primarily used to encapsulate common business logic,
#     reduce network traffic, and enhance security

# DELIMITER //
#
# CREATE PROCEDURE get_all_cars()
# BEGIN
#     SELECT * FROM cars ORDER BY make, value DESC;
# END //
#
# DELIMITER ;

CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >=5000;

CALL large_salaries();

# with "DELIMITER" we specify than ";" isn't the delimiter for the query, now it's the char that we define,
# it's common to use "$$" or "//". At the end we should go back of ";", otherwise we gotta use "$$" or "//" at the end
# of each query

DELIMITER $$
CREATE PROCEDURE large_salaries2()
BEGIN
    SELECT employee_id, first_name, salary
    FROM employee_salary
    WHERE salary >5000;
    SELECT employee_id, first_name, salary
    FROM employee_salary
    WHERE salary >1000;
end $$
DELIMITER ;


CALL large_salaries2();

DELIMITER $$
CREATE PROCEDURE get_salary(p_employee_id INT)
BEGIN
    SELECT salary
    FROM employee_salary
    WHERE employee_id = p_employee_id;
END $$
DELIMITER ;

CALL get_salary(1);