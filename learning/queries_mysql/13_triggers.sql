# In MySQL, a
# trigger is a specialized stored program that automatically executes (or "fires") in response to specific data modification
# events ( INSERT , UPDATE , or DELETE ) on a particular table. They are used for enforcing complex business rules, maintaining
# data integrity, and creating audit trails.

# CREATE TRIGGER trigger_name
# {BEFORE | AFTER} {INSERT | UPDATE | DELETE}
# ON table_name
# FOR EACH ROW
# BEGIN
#     -- SQL statements to execute
# END;

-- Refer to the old row's data using OLD.column_name
-- Refer to the new row's data using NEW.column_name

# BEFORE INSERT: Executes before a new row is inserted. Useful for validating or modifying new data (e.g., converting text to uppercase or capping a value).
# AFTER INSERT: Executes after a new row has been inserted. Useful for logging the change or updating data in related tables.
# BEFORE UPDATE: Executes before an existing row is updated. Useful for validation or preventing an update based on certain conditions.
# AFTER UPDATE: Executes after a row has been updated. Useful for logging changes (e.g., price changes to an audit table) or synchronizing summary tables.
# BEFORE DELETE: Executes before a row is deleted. Useful for archiving the deleted row's data to a separate log table before it's gone.
# AFTER DELETE: Executes after a row is deleted. Useful for updating counts in related tables

# DELIMITER //
#
# CREATE TRIGGER agecheck
# BEFORE INSERT ON people
# FOR EACH ROW
# BEGIN
#     IF NEW.age < 0 THEN
#         SET NEW.age = 0;
#     END IF;
# END;//
#
# DELIMITER ;


DELIMITER $$
CREATE TRIGGER employee_insert
    AFTER INSERT ON employee_salary
    FOR EACH ROW # the trigger's gonna be activated for each row that it's inserted
BEGIN
    INSERT INTO employee_demographics (employee_id, first_name, last_name)
        VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

# using the trigger:
INSERT INTO employee_salary( employee_id, first_name, last_name, occupation, salary, dept_id) VALUES
                           (13, 'Dani', 'Aviña','Data Engenieer',1000000,NULL);

SELECT *
FROM employee_salary;

SELECT *
FROM employee_demographics;


-- EVENTS

# In MySQL, an
# event is an automated task that the database server executes according to a defined schedule, similar
# to a cron job in Unix or a scheduled task in Windows. They are ideal for recurring database maintenance, d
# ata purging, or report generation tasks.

# Event Scheduler: A special background thread in the MySQL server that manages the scheduling and execution of events.
#   It must be enabled for events to run.
# One-time vs. Recurring: Events can be scheduled to run just once at a specific time (AT) or at regular intervals (EVERY).
# SQL Statements: An event's action is defined by one or more SQL statements within a DO clause.
# Event Lifecycle: Includes creation, activation, modification, deactivation, and removal using CREATE EVENT, ALTER EVENT,
#           and DROP EVENT statements

# DELIMITER $$
# CREATE EVENT retire_workers
# ON SCHEDULE <time>
# DO
# BEGIN
#
# end $$
# DELIMITER ;

SHOW VARIABLES WHERE VARIABLE_NAME = 'event_scheduler'; # Before you can use events, you must ensure the event scheduler is enabled.

# -- Enable for the current session/globally
# SET GLOBAL event_scheduler = ON;
#
# -- Disable
# SET GLOBAL event_scheduler = OFF;

# for instance, we wanna retire workers with at least 60 yo, so we gotta delete that workers

DELIMITER $$
CREATE EVENT retire_workers
ON SCHEDULE EVERY 1 MONTH
DO
BEGIN
    DELETE
        FROM employee_demographics
            WHERE age >=60;
end $$
DELIMITER ;

SELECT *
FROM employee_demographics;

DROP EVENT retire_workers;