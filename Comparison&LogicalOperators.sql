-- COMPARISON & LOGICAL OPERATORS
USE book_shop;

USE pet_shop;

-- COMPARISON OPERATORS

-- Not Equal: !=   ---> Also (=) is comparison operator.

SELECT * FROM books WHERE released_year != 2017;

SELECT title, released_year FROM books WHERE author_lname != 'Gaiman';


-- NOT LIKE:

SELECT * FROM books WHERE title NOT LIKE '%e%';

SELECT title FROM books WHERE title NOT LIKE '% %';

SELECT title, author_fname, author_lname FROM books WHERE author_fname NOT LIKE 'da%';

-- GREATER THAN >

SELECT * FROM books WHERE pages > 500;

SELECT title FROM books WHERE released_year > 2015;

SELECT 10 > 5; -- 1

SELECT 1 > 5; -- 0

SELECT 10 > NULL; -- NULL


-- LESS THAN

SELECT title, released_year FROM books WHERE released_year < 2000;

SELECT title, released_year FROM books WHERE released_year < 2000 ORDER BY released_year;

SELECT title,pages FROM books WHERE pages < 200;

-- GREATER THAN OR EQUAL TO

SELECT title, released_year FROM books WHERE released_year >= 2010;

-- LESS THAN OR EQUAL TO

SELECT title, released_year FROM books WHERE released_year <= 1985;


-- Logical AND

SELECT title, author_lname, released_year FROM books
WHERE released_year > 2010
AND author_lname = 'Eggers';

SELECT title, author_lname, released_year FROM books
WHERE released_year > 2010
AND author_lname = 'Eggers'
AND title LIKE '%novel%';

SELECT 1 > 0 AND 8 = 8; -- 1

SELECT 1 > 0 AND 8 = 7; -- 0

SELECT title, pages FROM books
WHERE CHAR_LENGTH(title) > 30
AND pages > 500;

-- Logical OR

SELECT title, author_lname, released_year FROM books
WHERE author_lname = 'Eggers' OR
released_year > 2010;

SELECT 1 < 0 OR 4 = 5; -- 0

SELECT 1 < 3 OR 4 = 5; -- 1

SELECT 1 < 3 OR 5 = 5; -- 1

SELECT title, pages FROM books
WHERE pages < 200
OR title LIKE '%stories%';

-- BETWEEN

SELECT title, released_year FROM books
WHERE released_year BETWEEN 2004 AND 2014; -- It's inclusive on both sides of the range.

SELECT title, released_year FROM books
WHERE released_year <= 2014 AND released_year >= 2004; -- Same result as previous query.

SELECT title, pages FROM books
WHERE pages BETWEEN 200 AND 300;

-- NOT BETWEEN

SELECT title, released_year FROM books
WHERE released_year NOT BETWEEN 2004 AND 2014;

SELECT title, released_year FROM books
WHERE pages NOT BETWEEN 200 and 300;

-- COMPARING DATES

SELECT * FROM people;

SELECT * FROM people WHERE birthdate < '2005-01-01'; -- This will work most of the time, but it's not always guaranteed to work.

SELECT * FROM people WHERE YEAR(birthdate) < 2005;

SELECT * FROM people WHERE birthtime > '12:00:00';

SELECT * FROM people WHERE HOUR(birthtime) > 12;

-- CAST(): Converts a value from one data type to another.
-- CAST(expression AS data_type)

SELECT CAST('09:00:00' AS TIME);

SELECT * FROM people WHERE birthtime BETWEEN '18:00:00' AND '24:00:00';

SELECT * FROM people WHERE birthtime BETWEEN CAST('18:00:00' AS TIME) AND CAST('24:00:00' AS TIME); -- Correct way

SELECT * FROM people WHERE HOUR(birthtime) BETWEEN 18 AND 24; -- Simpler way : But if you want to be precise ( to consider minutes, seconds), previous way is good for this situations.


-- The IN Operator

SELECT title, author_lname FROM books
WHERE author_lname = 'Carver' 
OR author_lname = 'Lahiri'
OR author_lname = 'Smith';

SELECT title, author_lname FROM books
WHERE author_lname IN ('Carver', 'Lahiri', 'Smith'); -- Simple way instead of using lots of OR operator.

-- NOT IN
SELECT title, author_lname FROM books
WHERE author_lname NOT IN ('Carver', 'Lahiri', 'Smith');

SELECT title, released_year FROM books
WHERE released_year NOT IN (2000,2002,2004,2006,2008,2010,2012,2014,2016);

SELECT title, released_year FROM books
WHERE released_year >= 2000 AND released_year NOT IN (2000,2002,2004,2006,2008,2010,2012,2014,2016);

-- Side Note (Better way: Using Modulo):

SELECT  10 % 4 ; -- Remainder of two

SELECT title, released_year FROM books
WHERE released_year >= 2000 AND
released_year % 2 != 0;


-- CASE

SELECT title, released_year,
CASE
	WHEN released_year >= 2000 THEN 'modern lit'
    ELSE '20th century lit'
END AS genre
FROM books;


SELECT title, stock_quantity,
CASE
	WHEN stock_quantity BETWEEN 0 AND 50 THEN '*'
    WHEN stock_quantity BETWEEN 51 AND 100 THEN '**'
    ELSE '***'
END AS stock
FROM books;

SELECT title, stock_quantity,
CASE
	WHEN stock_quantity <= 50 THEN '*'
    WHEN stock_quantity <= 100 THEN '**'
    ELSE '***'
END AS stock
FROM books;


-- IS NULL / IS NOT NULL

SELECT * FROM books WHERE author_lname IS NULL;

SELECT * FROM books WHERE author_lname IS NOT NULL;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM books WHERE title IS NULL;

SELECT * FROM books WHERE title IS NULL;




-- EXERCISE

-- Select All Books Written Before 1980 (non inclusive)

SELECT * FROM books WHERE released_year < 1980;

-- Select All Books Written By Eggers Or Chabon

SELECT * FROM books WHERE author_lname = 'Eggers' OR author_lname = 'Chabon';

-- Select All Books Written By Lahiri, Published after 2000

SELECT * FROM books WHERE author_lname = 'Lahiri' AND released_year > 2000;

-- Select All Books with page counts between 100 and 200

SELECT * FROM books WHERE pages BETWEEN 100 AND 200;

-- Select All Books where author_lname starts with a 'C' or an 'S'

SELECT * FROM books WHERE author_lname LIKE 'C%' OR author_lname LIKE 'S%';

-- If title contains 'stories' -> Short Stories , Just Kids and A Heartbreaking Work -> Memoir, Everything else -> Novel

SELECT title, author_lname,
CASE
	WHEN title LIKE '%stories%' THEN 'Short Stories'
    WHEN title = 'Just Kids' OR title = 'A Heartbreaking Work of Staggering Genius' THEN 'Memoir'
    ELSE 'Novel'
END AS TYPE
FROM books;

-- Bonus:

SELECT author_fname, author_lname,
CASE 
	WHEN COUNT(*) > 1 THEN CONCAT(COUNT(*),' ','books')
    ELSE CONCAT(COUNT(*),' ','book')
END AS COUNT
FROM books
GROUP BY author_fname, author_lname;
