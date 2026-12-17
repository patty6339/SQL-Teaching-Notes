-- =====================================================================
--  HerTech Pathway (HTP) - Introduction to SQL
--  extra_tables_create.sql
--
--  Adds the two other tables the Student Notes use, so every example
--  can be run in the same "library" database:
--      employees - Part 5 (AS, DISTINCT, views) and Part 6 (LIMIT)
--      students  - Practice exercises 1-10
--
--  Run AFTER library_db_create.sql, in the same "library" database:
--         \cd 'C:/HTP/sql/library'
--         \i extra_tables_create.sql
--  Safe to run again (drops and rebuilds both tables and their views).
-- =====================================================================

DROP TABLE IF EXISTS employees CASCADE;   -- also drops employee_hire_years
DROP TABLE IF EXISTS students  CASCADE;   -- also drops fee_report

-- employees: exactly the six rows in Notes Part 5
CREATE TABLE employees (
    id          INT          PRIMARY KEY,
    name        VARCHAR(50)  NOT NULL,
    dept_id     INT          NOT NULL,
    year_hired  INT          NOT NULL
);

INSERT INTO employees (id, name, dept_id, year_hired) VALUES
    (1, 'Darius',  1, 2020),
    (2, 'Raven',   2, 2018),
    (3, 'Tom',     3, 2021),
    (4, 'Akinyi',  3, 2021),
    (5, 'Nia',     1, 2019),
    (6, 'Wanjiku', 2, 2020);

-- students: exactly the five rows in the Practice exercises
CREATE TABLE students (
    admission_no  INT            PRIMARY KEY,
    first_name    VARCHAR(50)    NOT NULL,
    county        VARCHAR(50)    NOT NULL,
    year_joined   INT            NOT NULL,
    fee_balance   NUMERIC(10,2)  NOT NULL DEFAULT 0.00
);

INSERT INTO students (admission_no, first_name, county, year_joined, fee_balance) VALUES
    (1001, 'Achieng', 'Siaya',  2024, 1500.00),
    (1002, 'Faith',   'Kisumu', 2025,    0.00),
    (1003, 'Mercy',   'Siaya',  2025,  750.50),
    (1004, 'Achieng', 'Busia',  2024,    0.00),
    (1005, 'Grace',   'Siaya',  2026, 3200.00);

-- Check: employees 6, students 5
SELECT 'employees' AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL
SELECT 'students',  COUNT(*) FROM students;
