-- Views, Models, & More!
USE tv_db;
-- Introduction to Views
/*
MySQL View 
A view in MySQL is a virtual table based on a saved SELECT query.
It does not store physical data; it only shows the result of the query.

Purpose 
Simplifies complex queries
Restricts data for security
Reuses common SELECT queries
*/

-- Instead of typing this query all the time...
SELECT title, released_year, genre, rating, first_name, last_name
FROM reviews
JOIN reviewers ON reviews.reviewer_id = reviewers.id
JOIN series ON reviews.series_id = series.id;

-- WE CAN CREATE A VIEW:
CREATE VIEW full_reviews AS
SELECT title, released_year, genre, rating, first_name, last_name
FROM reviews
JOIN reviewers ON reviews.reviewer_id = reviewers.id
JOIN series ON reviews.series_id = series.id;

-- Now we can treat the view as a virtual table (At least when it comes to selection)

SELECT * FROM full_reviews;

SELECT title, COUNT(rating)
FROM full_reviews
GROUP BY title;



-- Updateable Views

DELETE FROM full_reviews WHERE released_year = 2010;
-- Error Code: 1395. Can not delete from join view 'tv_db.full_reviews'
-- MySQL views cannot be updated (UPDATE/INSERT/DELETE) if they contain:
/*
JOIN
DISTINCT
GROUP BY or HAVING
LIMIT
UNION / UNION ALL
Aggregate functions (SUM, COUNT, AVG, etc.)
Subqueries
Calculated or derived columns (e.g., salary * 0.1, CONCAT(), etc.)
*/

-- This view is valid for update/insert/delete: 
CREATE VIEW ordered_series AS SELECT * FROM series ORDER BY released_year ;

SELECT * FROM ordered_series;

-- The bellow query works...
INSERT INTO ordered_series(title, released_year, genre) VALUES('The Great', 2020, 'Comedy');

SELECT * FROM ordered_series;

-- A view does not store data.
-- So when you INSERT into a view, MySQL actually writes the data into the underlying base table, and the view simply shows it.
SELECT * FROM series; -- (It also added to the series table)

DELETE FROM ordered_series WHERE title = 'The Great';

-- Removed from the both tables
SELECT * FROM ordered_series;
SELECT * FROM series;


-- Replacing/Altering Views

CREATE VIEW ordered_series AS SELECT * FROM series ORDER BY released_year DESC; -- Error Code: 1050. Table 'ordered_series' already exists

-- Create a view if it doesnt exist or replace the current view if it exist
CREATE OR REPLACE VIEW ordered_series AS SELECT * FROM series ORDER BY released_year DESC ;

SELECT * FROM ordered_series;
-- Another way of replacing
ALTER VIEW ordered_series AS SELECT * FROM series ORDER BY released_year;

SELECT * FROM ordered_series;

DROP VIEW ordered_series;
-- View dropped but real data exists
SELECT * FROM series;


-- HAVING Clause 
-- HAVING clause in MySQL is used to filter the results of groups created by GROUP BY.
-- It works like WHERE, but for aggregated data (e.g., SUM, COUNT, AVG).

SELECT title, AVG(rating)
FROM full_reviews
GROUP BY title
HAVING title = 'Archer'; -- It's valid but makes no sense

SELECT title, AVG(rating), COUNT(rating) AS review_count FROM full_reviews
GROUP BY title
HAVING COUNT(rating) > 1;

-- WITH ROLLUP
/*
WITH ROLLUP is a MySQL extension that adds summary (subtotal and total) rows to a GROUP BY query.
It automatically calculates higher-level totals after the grouped results.
If you use one GROUP BY column, it adds a final row representing the grand total.
With multiple GROUP BY columns, it creates subtotals for each level and then the final total.
*/
SELECT title, AVG(rating)
FROM full_reviews
GROUP BY title
WITH ROLLUP;

SELECT title, COUNT(rating)
FROM full_reviews
GROUP BY title
WITH ROLLUP;

SELECT released_year, AVG(rating)
FROM full_reviews
GROUP BY released_year
WITH ROLLUP;

SELECT released_year, genre, AVG(rating)
FROM full_reviews
GROUP BY released_year, genre
WITH ROLLUP;

SELECT first_name, released_year, genre, AVG(rating)
FROM
full_reviews
GROUP BY released_year , genre , first_name WITH ROLLUP;


-- SQL Modes Basics
/*
SQL Modes control how MySQL behaves and validates queries.
SELECT @@GLOBAL.sql_mode; and @@SESSION.sql_mode; show the active modes, while SET GLOBAL/SESSION sql_mode = 'modes'; changes them.
These modes control things like error handling, GROUP BY rules, data validation, and safe updates.
*/

-- To View Modes:
SELECT @@GLOBAL.sql_mode;
SELECT @@SESSION.sql_mode;
 
-- To Set Them:
SET GLOBAL sql_mode = 'modes';
SET SESSION sql_mode = 'modes';


-- STRICT_TRANS_TABLES
/*
SET SESSION sql_mode = REPLACE(@@SESSION.sql_mode, 'STRICT_TRANS_TABLES', '');
SET GLOBAL  sql_mode = REPLACE(@@GLOBAL.sql_mode,  'STRICT_TRANS_TABLES', '');
*/
/*
When it is disabled, MySQL accepts invalid or out-of-range values instead of throwing errors.
When it is disabled, MySQL accepts invalid or out-of-range values instead of throwing errors.
Examples it will allow:
Invalid dates → stored as 0000-00-00
Overflow numbers → rounded to the nearest valid value
NULL into NOT NULL columns → replaced with default values
Too-long strings → automatically truncated
String inserted into INT → converted to 0
*/


-- More Modes
/*
ONLY_FULL_GROUP_BY → Requires all non-aggregated columns to be in GROUP BY.
NO_ZERO_IN_DATE → Disallows dates with zero month/day (strict mode errors).
NO_ZERO_DATE → Disallows '0000-00-00' dates (strict mode errors).
With strict mode ON → these rules are enforced; with strict mode OFF → MySQL accepts them.
*/