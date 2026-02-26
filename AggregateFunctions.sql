-- Aggregate Functions

-- COUNT

SELECT COUNT(*) FROM books; -- COUNT(*) counts rows : 22

INSERT INTO books()
VALUES();

INSERT INTO books()
VALUES();

SELECT COUNT(*) FROM books; -- we added some nulls andd now it's 24

SELECT title, author_lname, COUNT(*) FROM books; -- Wrong query

-- 13:56:54	SELECT title, author_lname, COUNT(*) FROM books LIMIT 0, 1000	
-- Error Code: 1140. In aggregated query without GROUP BY, expression #1 of SELECT list contains nonaggregated column 'book_shop.books.title'; this is incompatible with sql_mode=only_full_group_by	0.00050 sec

-- If you use COUNT(*) without GROUP BY, it’s a conflict — COUNT(*) gives one total, not per row.
-- Either use COUNT(*) alone for total rows, or add GROUP BY for grouped counts.

SELECT COUNT(author_lname) FROM books; -- 22 because it counts values in author_lname column. NULL doesn't specify any value so COUNT doesn't count them.

SELECT COUNT(DISTINCT author_lname) FROM books; -- Distinct author_lnames : 11

SELECT COUNT(*) FROM books WHERE title LIKE '%the%'; -- 7




-- GROUP BY

-- GROUP BY summarizes or aggregates identical data into single rows

SELECT author_lname FROM books GROUP BY title; -- wrong query

-- 14:14:05SELECT author_lname FROM books group BY title LIMIT 0, 1000	E
-- Error Code: 1055. Expression #1 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'book_shop.books.author_lname' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by	0.00074 sec

-- In MySQL (when sql_mode=only_full_group_by is enabled):
-- Every column that is not listed in the GROUP BY clause must either be used with an aggregate function (COUNT, SUM, AVG, MIN, MAX, etc.),
-- Or be included in the GROUP BY clause.

/*
The reason it doesn’t allow it is that MySQL’s `only_full_group_by` mode is enabled.

Details:
Logic:
- When you use GROUP BY, the database says, “I will return one row per group.”
- But if there’s a column in the SELECT that isn’t in the GROUP BY, the database cannot determine “which row should I take this column from?”
- This ambiguity can lead to inconsistent results.
*/

SELECT author_lname FROM books GROUP BY author_lname;

/*
The reason it behaves like DISTINCT:
When you use GROUP BY author_fname, MySQL returns one row for each distinct author_fname.
So even if the same name appears multiple times, only one row is shown.
Basically, GROUP BY column → returns the unique values of the column, just like SELECT DISTINCT column.
*/

SELECT author_lname, COUNT(*) AS book_written
FROM books
GROUP BY author_lname 
ORDER BY author_lname;


SELECT author_lname, COUNT(*) AS book_written
FROM books
GROUP BY author_lname 
ORDER BY book_written DESC;

/*
Columns using aggregate functions cannot be used directly in GROUP BY.
GROUP BY → normal columns are used for grouping.
Aggregate functions like COUNT(), SUM(), AVG(), MIN(), MAX() are used in the SELECT list or in HAVING/ORDER BY, not in the GROUP BY clause.
*/

-- WRONG example: aggregate function used in GROUP BY
/*
SELECT author_lname, COUNT(*)
FROM books
GROUP BY COUNT(*);  -- This is invalid 
*/
-- Error Code: 1056. Can't group on 'COUNT(*)'




-- MIN and MAX (without GROUP BY)

SELECT MAX(pages) FROM books;

SELECT MIN(released_year) FROM books;

SELECT MAX(author_fname),MIN(author_fname) FROM books; -- Alphabetically

SELECT MAX(pages), title FROM books; -- WRONG QUERY AGAIN : AS WE DID BEFORE
-- WHICH title ?? SQL doesn't know it.
-- Error Code: 1140. 
-- In aggregated query without GROUP BY, expression #2 of SELECT list contains nonaggregated column 'book_shop.books.title'; this is incompatible with sql_mode=only_full_group_by




-- SUBQUERIES

-- What if we want the title of the longest book ? ( previous wrong query )

-- Two ways exist : ORDER BY  or Subqueries

-- ORDER BY:

SELECT title, pages FROM books
ORDER BY pages DESC LIMIT 1;

-- Subquery

SELECT title, pages FROM books 
WHERE pages = (SELECT MAX(pages) FROM books);


-- New example : Title of the oldest book:
SELECT MIN(released_year) FROM books; -- 1945
 
SELECT title, released_year FROM books 
WHERE released_year = (SELECT MIN(released_year) FROM books); -- 'Cannery Row', '1945'




-- GROUPING BY With Multiple Columns

/*
Think of it like this:
- The first column in GROUP BY decides the big groups.
- The second column makes smaller groups inside each big group.
- So, the database first groups by the first column, then splits each of those groups by the second column, and so on for more columns.
*/

SELECT author_lname, COUNT(*) FROM books
GROUP BY author_lname, author_fname;


SELECT author_fname, author_lname, COUNT(*) FROM books
GROUP BY author_lname, author_fname;

/*
Think of it like this:
- First, the database groups all rows by the author's last name (author_lname).
- Then, inside each last name group, it further groups by the author's first name (author_fname).
- COUNT(*) counts how many books each full name (first + last) has.
- So basically, you get one row per author showing how many books they have.
*/


SELECT CONCAT(author_fname, ' ', author_lname) as AUTHOR, COUNT(*) FROM books
GROUP BY author;



-- MIN and MAX With GROUP BY

SELECT author_lname, MIN(released_year) FROM books 
GROUP BY author_lname;

SELECT author_lname, MAX(released_year), MIN(released_year) FROM books
GROUP BY author_lname;

SELECT 
author_lname, 
COUNT(*) AS books_written,
MAX(released_year) AS latest_release,
MIN(released_year) AS earliest_release,
MAX(pages) AS longest_page_count
FROM books
GROUP BY author_lname;

SELECT 
author_lname,
author_fname, 
COUNT(*) AS books_written,
MAX(released_year) AS latest_release,
MIN(released_year) AS earliest_release,
MAX(pages) AS longest_page_count
FROM books
GROUP BY author_lname, author_fname;


-- SUM


SELECT SUM(pages) FROM books;

SELECT author_lname, COUNT(*), SUM(pages)
FROM books
GROUP BY author_lname;

SELECT author_lname, COUNT(*), SUM(released_year)
FROM books
GROUP BY author_lname;

-- Note: If you sum up text-based things, result will be zero

SELECT SUM(author_lname)
FROM books; -- 0



-- AVG

SELECT AVG(pages) FROM books;

SELECT AVG(released_year) FROM books;

SELECT
	released_year,
    AVG(stock_quantity),
    COUNT(*) FROM books
GROUP BY released_year;



-- Agg Functions Exercise 


-- Print the total number of books in the database

SELECT COUNT(*) FROM books;

-- Print out how many books were released in each year

SELECT released_year,COUNT(*) FROM books
GROUP BY released_year;

-- Print out the total number of books in stock

SELECT SUM(stock_quantity) FROM books;

-- Find the average released_year for each author

SELECT author_fname, author_lname, AVG(released_year) FROM books
GROUP BY author_fname, author_lname;

-- Find the full name of the author who wrote the longest book

SELECT CONCAT(author_fname, ' ', author_lname) FROM books
WHERE pages = (SELECT MAX(pages) FROM books);

SELECT CONCAT(author_fname, ' ', author_lname) FROM books
ORDER BY pages DESC LIMIT 1;

-- Find the book_count and avg_pages for each year

SELECT released_year AS year, COUNT(*) AS '# books', AVG(pages) AS 'avg pages'
FROM books
GROUP BY released_year
ORDER BY released_year;
