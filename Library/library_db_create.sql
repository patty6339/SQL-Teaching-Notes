-- =====================================================================
--  HerTech Pathway (HTP) - Introduction to SQL
--  library_db_create.sql
--
--  Builds the "library" running example from the Student Notes:
--      patrons    - people who have joined the library
--      books      - every book the library owns
--      checkouts  - which books are borrowed, and by whom
--
--  HOW TO RUN (pick one):
--    A) pgAdmin PSQL Tool, with the "library" database selected:
--         \cd 'C:/HTP/sql/library'
--         \i library_db_create.sql
--    B) pgAdmin Query Tool: open this file (folder icon), press F5.
--
--  Safe to run again: it drops and rebuilds the three tables,
--  so it also works as a "reset" if learners change the data.
-- =====================================================================

-- 1. Clear out any old copy (child table first, because of the links).
--    CASCADE also removes any views learners built on these tables.
DROP TABLE IF EXISTS checkouts CASCADE;
DROP TABLE IF EXISTS books     CASCADE;
DROP TABLE IF EXISTS patrons   CASCADE;

-- 2. Create the tables (schema from Notes section 3.4)
CREATE TABLE patrons (
    card_num     INT           PRIMARY KEY,   -- the key: unique per patron
    name         VARCHAR(50)   NOT NULL,
    member_year  INT           NOT NULL,
    total_fine   NUMERIC(6,2)  NOT NULL DEFAULT 0.00
);

CREATE TABLE books (
    id      INT           PRIMARY KEY,        -- the key: unique per book
    title   VARCHAR(150)  NOT NULL,
    author  VARCHAR(100)  NOT NULL,
    genre   VARCHAR(50)   NOT NULL
);

CREATE TABLE checkouts (
    id          INT   PRIMARY KEY,            -- the key: unique per checkout
    start_date  DATE  NOT NULL,
    due_date    DATE  NOT NULL,
    card_num    INT   NOT NULL REFERENCES patrons (card_num),  -- who borrowed
    book_id     INT   NOT NULL REFERENCES books (id)           -- what was borrowed
);

-- 3. Load the data
-- patrons: exactly the four rows in Notes section 1.6
INSERT INTO patrons (card_num, name, member_year, total_fine) VALUES
    (54378, 'Izzy',   2012, 0.00),
    (94962, 'Maham',  2020, 0.00),
    (45099, 'Jasmin', 2022, 2.05),
    (64007, 'James',  2022, 0.00);

-- books: includes ids 117, 205 and 312 used in Notes section 2.5
-- (note the doubled '' inside Ngugi wa Thiong''o - that is how SQL
--  stores an apostrophe inside text)
INSERT INTO books (id, title, author, genre) VALUES
    (101, 'Things Fall Apart',        'Chinua Achebe',             'fiction'),
    (117, 'The River Between',        'Ngugi wa Thiong''o',        'fiction'),
    (128, 'Half of a Yellow Sun',     'Chimamanda Ngozi Adichie',  'fiction'),
    (134, 'Unbowed',                  'Wangari Maathai',           'memoir'),
    (142, 'Born a Crime',             'Trevor Noah',               'memoir'),
    (155, 'Becoming',                 'Michelle Obama',            'memoir'),
    (176, 'Atomic Habits',            'James Clear',               'self-help'),
    (189, 'Rich Dad Poor Dad',        'Robert Kiyosaki',           'finance'),
    (205, 'Storytelling with Data',   'Cole Nussbaumer Knaflic',   'data'),
    (218, 'Naked Statistics',         'Charles Wheelan',           'data'),
    (312, 'Factfulness',              'Hans Rosling',              'data'),
    (327, 'Weep Not, Child',          'Ngugi wa Thiong''o',        'fiction');

-- checkouts: Izzy borrowed 205 and 312, Jasmin borrowed 117,
-- Maham has none (Notes section 2.5). James has two in 2022 and one
-- in 2023, so "Which books did James check out in 2022?" has an answer.
INSERT INTO checkouts (id, start_date, due_date, card_num, book_id) VALUES
    (1, '2021-11-03', '2021-11-17', 54378, 205),
    (2, '2022-02-14', '2022-02-28', 54378, 312),
    (3, '2022-04-20', '2022-05-04', 45099, 117),
    (4, '2022-06-02', '2022-06-16', 64007, 101),
    (5, '2022-08-19', '2022-09-02', 64007, 176),
    (6, '2023-01-09', '2023-01-23', 64007, 134);

-- 4. Check it worked: you should see patrons 4, books 12, checkouts 6
SELECT 'patrons'   AS table_name, COUNT(*) AS row_count FROM patrons
UNION ALL
SELECT 'books',     COUNT(*) FROM books
UNION ALL
SELECT 'checkouts', COUNT(*) FROM checkouts;
