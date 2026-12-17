-- =====================================================================
--  HTP - Introduction to SQL
--  test_setup.sql  -  run in the Query Tool on the "library" database.
--  Highlight ONE query and press F5. Compare with "Expect:".
-- =====================================================================

-- Test 1 - patrons loaded.            Expect: 4
SELECT COUNT(*) FROM patrons;

-- Test 2 - books loaded.              Expect: 12
SELECT COUNT(*) FROM books;

-- Test 3 - checkouts loaded.          Expect: 6
SELECT COUNT(*) FROM checkouts;

-- Test 4 - the patrons table matches Notes 1.6.
-- Expect: Izzy 54378 2012 0.00 / Maham 94962 2020 0.00 /
--         Jasmin 45099 2022 2.05 / James 64007 2022 0.00
SELECT * FROM patrons;

-- Test 5 - an apostrophe was stored correctly.
-- Expect: 2 rows, author Ngugi wa Thiong'o
SELECT title, author FROM books WHERE author LIKE 'Ngugi%';

-- Test 6 - the tables are linked (relationships work).
-- Expect: Izzy 2
SELECT p.name, COUNT(*) AS books_borrowed
FROM checkouts AS c
JOIN patrons  AS p ON p.card_num = c.card_num
WHERE p.name = 'Izzy'
GROUP BY p.name;

-- Test 7 - the key protects the data.
-- Expect an ERROR: duplicate key value violates unique constraint
-- "patrons_pkey". That error is GOOD - card_num must be unique.
INSERT INTO patrons VALUES (54378, 'Copy of Izzy', 2024, 0.00);

-- Test 8 (only if you ran extra_tables_create.sql)
-- Expect: employees 6, students 5
SELECT (SELECT COUNT(*) FROM employees) AS employees,
       (SELECT COUNT(*) FROM students)  AS students;
