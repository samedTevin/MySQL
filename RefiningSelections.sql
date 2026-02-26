-- Refining Selections

SELECT DATABASE();

USE book_shop;

INSERT INTO books
    (title, author_fname, author_lname, released_year, stock_quantity, pages)
    VALUES ('10% Happier', 'Dan', 'Harris', 2014, 29, 256), 
           ('fake_book', 'Freida', 'Harris', 2001, 287, 428),
           ('Lincoln In The Bardo', 'George', 'Saunders', 2017, 1000, 367);
           
SELECT * FROM books;


-- DISTINCT

-- Removes duplicate values.

SELECT DISTINCT author_lname FROM books;

-- What about DISTINCT full names ?

-- Hard way
SELECT DISTINCT(CONCAT(author_fname, ' ', author_lname)) FROM books;
-- Easy way
SELECT DISTINCT author_fname, author_lname FROM books; -- Distinct combination of author_fname and author_lname. Not one by one distinct.



-- ORDER BY (Sorting Our Results)

-- DESC --- > Z to A : n to 1

-- ASC (default : no need to write) --- > A to Z : 1 to n

SELECT * FROM books 
ORDER BY author_lname;

SELECT * FROM books
ORDER BY author_lname DESC;

SELECT title,pages FROM books
ORDER BY pages;

SELECT title,pages FROM books
ORDER BY released_year ASC; -- You can write a column name on ORDER BY section while we are not selecting that column name but it's not usual thing. We usually provide a selecting column that exists on ORDER BY section


-- More on ORDER BY

-- We can use the column’s position number to get the result

SELECT book_id, author_fname, author_lname, pages FROM books
ORDER BY 2; -- ORDER BY author_fname

SELECT book_id, author_fname, author_lname, pages FROM books
ORDER BY 4 DESC; -- ORDER BY pages

-- We can also use more than one column in the ORDER BY clause.
-- This does not mean that the columns are sorted together as a single unit. 
-- The result is first sorted by the first column, then by the second column within the first, and so on.

SELECT book_id, author_fname, author_lname, pages FROM books
ORDER BY author_fname, pages; -- sorted by author_fname, then by the pages with author_fname

-- Sorting logic:
-- The result is first sorted by the first column (age).
-- Rows with the same value in the first column are then sorted by the second column (salary).
-- If there are ties in the second column, sorting can continue by the third column, and so on.


SELECT book_id, author_fname, author_lname, released_year FROM books
ORDER BY author_fname, released_year DESC;

-- We can sort a column that isn't part of the table.

SELECT CONCAT(author_fname, ' ', author_lname) as author FROM books
ORDER BY author;  -- author is not actual column in the table.


-- LIMIT

-- NOTE: Row count starts from 0 (usually), column count starts from 1

SELECT title FROM books LIMIT 5;

SELECT title, released_Year FROM books LIMIT 10;

SELECT title, released_Year FROM books ORDER BY released_year DESC LIMIT 10;

-- It gives same result as previous query.
SELECT title, released_year FROM books ORDER BY released_year DESC LIMIT 0,10;

SELECT title, released_year FROM books ORDER BY released_year ASC LIMIT 1,3; -- LIMIT starting_point, count. It starts at the second row (0-indexed) and returns 3 results.

SELECT title, released_year FROM books ORDER BY released_year DESC LIMIT 10,1; -- Returns one row : 11th row.

SELECT title FROM books LIMIT 5,214124124214; -- It does not produce an error even if the specified number of rows exceeds the total number of rows in the table.

-- LIKE (Better searching)

-- Wildcard characters:
-- % means anything zero or more characters. 
-- _ means exactly one character.

SELECT title, author_fname, author_lname, pages
FROM books
WHERE author_fname LIKE '%da%';  -- For example: Dan, Dave, David, Freida

SELECT title, author_fname, author_lname, pages
FROM books
WHERE author_fname LIKE '%da'; -- For example: Freida

SELECT title, author_fname, author_lname, pages
FROM books
WHERE author_fname LIKE 'da%'; -- For example: Dave, David, Dan

SELECT *
FROM books
WHERE author_fname LIKE '____'; -- For example: Neil, Dave, John

SELECT *
FROM books
WHERE author_fname LIKE '_a_'; -- For example: Dan

SELECT *
FROM books
WHERE author_fname LIKE 'd__'; -- For example: Dan, Don

SELECT *
FROM books
WHERE author_fname LIKE '___n'; -- For example: John

SELECT *
FROM books
WHERE author_fname LIKE '_a%'; -- For example: Dave, Patti, Raymond, David, Dan

SELECT * 
FROM books
WHERE author_fname LIKE '%'; -- For example : All results

-- Escaping Wildcards

-- We are using escape operator : \

-- To select books with '%' in their title:
SELECT * 
FROM books
WHERE title LIKE '%\%%'; -- It will search for % in the titles : For example ----> 10% Happier

-- To select books with an underscore '_' in title:
SELECT * 
FROM books
WHERE title LIKE '%\_%'; -- It will search for _ in the titles : For example ----> fake_book




-- Refining Selection Example

-- Select all story collections titles that contain 'stories'
SELECT title FROM books
WHERE title LIKE '%stories%';


-- Find the longest book : print out the title and page count
SELECT title, pages FROM books
ORDER BY pages DESC LIMIT 1; 

-- Print a summary containing the title and year, for the 3 most recent books
SELECT CONCAT(title, '-', released_year) AS summary 
FROM books
ORDER BY released_year DESC LIMIT 0,3;

-- Find all books with an author_lname that conatins a space(" ")
SELECT title, author_lname
FROM books
WHERE author_lname LIKE '% %';

-- Find the 3 books with the lowest stock : Select title, year and stock

SELECT title, released_year, stock_quantity
FROM books
ORDER BY stock_quantity
LIMIT 3;

-- Print title and author_lname, sorted first by author_lname and then by title

SELECT title, author_lname
FROM books
ORDER BY author_lname, title;

-- Sorted alphabetically by last name

SELECT CONCAT('MY FAVORITE AUTHOR IS ' , UPPER(author_fname), ' ', UPPER(author_lname), '!') AS yell
FROM books
ORDER BY author_lname ;

