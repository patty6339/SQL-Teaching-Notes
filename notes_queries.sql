-- =====================================================================
--  HTP - Introduction to SQL
--  notes_queries.sql - every query from the Student Notes, in order.
--  Database: library   (needs library_db_create.sql and
--                       extra_tables_create.sql to have been run)
--
--  In the Query Tool, highlight one query and press F5.
--  Running the whole file at once only shows the LAST result.
-- =====================================================================


-- ---------- Part 1 - the library database ---------------------------

-- 1.6  The patrons table
SELECT * FROM patrons;

-- 1.7  The other two tables in the library database
SELECT * FROM books;
SELECT * FROM checkouts;


-- ---------- Part 4 - your first SQL queries -------------------------

-- 4.3  Your first query: every patron's name
SELECT name
FROM patrons;

-- 4.4  Selecting several fields
SELECT card_num, name
FROM patrons;

SELECT name, card_num, total_fine
FROM patrons;

-- 4.4  Watch out: the trailing comma. Run it to SEE the error, then fix it.
-- SELECT name, card_num, FROM patrons;

-- 4.5  Selecting all fields with *
SELECT *
FROM patrons;

-- 4.5  Check yourself: each book's title and author
SELECT title, author
FROM books;


-- ---------- Part 5 - AS, DISTINCT and views (employees table) -------

-- 5.1  Aliasing with AS
SELECT name AS first_name, year_hired
FROM employees;

-- 5.2  Without DISTINCT (6 rows, with repeats)
SELECT year_hired
FROM employees;

-- 5.2  With DISTINCT (4 rows)
SELECT DISTINCT year_hired
FROM employees;

-- 5.3  Several fields without DISTINCT (6 rows)
SELECT dept_id, year_hired
FROM employees;

-- 5.3  Unique combinations (5 rows)
SELECT DISTINCT dept_id, year_hired
FROM employees;

-- 5.4  Save a query as a view (returns no result set).
--      Run it a second time and you get "relation already exists" -
--      the view is saved. To redo it: DROP VIEW employee_hire_years;
CREATE VIEW employee_hire_years AS
SELECT id, name, year_hired
FROM employees;

-- 5.5  Use the view like a table
SELECT id, name
FROM employee_hire_years;

-- 5.5  Check yourself: each unique genre, renamed book_genre
SELECT DISTINCT genre AS book_genre
FROM books;


-- ---------- Part 6 - SQL flavors -------------------------------------

-- 6.3  PostgreSQL: first 2 employees
SELECT id, name
FROM employees
LIMIT 2;

-- 6.3  SQL Server version - this will ERROR in PostgreSQL. Try it
--      to see that TOP is a T-SQL keyword, not a PostgreSQL one.
-- SELECT TOP(2) id, name FROM employees;

-- Cheat sheet: first few rows of patrons
SELECT * FROM patrons LIMIT 2;


-- ---------- Trainer preview - questions the notes promise ------------
-- These use WHERE, JOIN and COUNT, which come later in the course.
-- Use them as a demo of WHY related tables matter (Notes 1.7 and 4.1).

-- "How many books did Izzy check out?"   -> 2
SELECT p.name, COUNT(*) AS books_checked_out
FROM checkouts AS c
JOIN patrons  AS p ON p.card_num = c.card_num
WHERE p.name = 'Izzy'
GROUP BY p.name;

-- "Which books did James check out in 2022?"
--  -> Things Fall Apart, Atomic Habits
SELECT p.name, b.title, c.start_date
FROM checkouts AS c
JOIN patrons  AS p ON p.card_num = c.card_num
JOIN books    AS b ON b.id       = c.book_id
WHERE p.name = 'James'
  AND c.start_date BETWEEN '2022-01-01' AND '2022-12-31'
ORDER BY c.start_date;

-- Notes 2.5: the "one big table" - see the repeats and the gap for Maham
SELECT p.card_num, p.name, p.member_year, p.total_fine, c.book_id
FROM patrons AS p
LEFT JOIN checkouts AS c ON c.card_num = p.card_num
ORDER BY p.name;
