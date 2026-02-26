CREATE DATABASE book_shop;

USE book_shop;

CREATE TABLE books 
	(
		book_id INT NOT NULL AUTO_INCREMENT,
		title VARCHAR(100),
		author_fname VARCHAR(100),
		author_lname VARCHAR(100),
		released_year INT,
		stock_quantity INT,
		pages INT,
		PRIMARY KEY(book_id)
	);

INSERT INTO books (title, author_fname, author_lname, released_year, stock_quantity, pages)
VALUES
('The Namesake', 'Jhumpa', 'Lahiri', 2003, 32, 291),
('Norse Mythology', 'Neil', 'Gaiman',2016, 43, 304),
('American Gods', 'Neil', 'Gaiman', 2001, 12, 465),
('Interpreter of Maladies', 'Jhumpa', 'Lahiri', 1996, 97, 198),
('A Hologram for the King: A Novel', 'Dave', 'Eggers', 2012, 154, 352),
('The Circle', 'Dave', 'Eggers', 2013, 26, 504),
('The Amazing Adventures of Kavalier & Clay', 'Michael', 'Chabon', 2000, 68, 634),
('Just Kids', 'Patti', 'Smith', 2010, 55, 304),
('A Heartbreaking Work of Staggering Genius', 'Dave', 'Eggers', 2001, 104, 437),
('Coraline', 'Neil', 'Gaiman', 2003, 100, 208),
('What We Talk About When We Talk About Love: Stories', 'Raymond', 'Carver', 1981, 23, 176),
("Where I'm Calling From: Selected Stories", 'Raymond', 'Carver', 1989, 12, 526),
('White Noise', 'Don', 'DeLillo', 1985, 49, 320),
('Cannery Row', 'John', 'Steinbeck', 1945, 95, 181),
('Oblivion: Stories', 'David', 'Foster Wallace', 2004, 172, 329),
('Consider the Lobster', 'David', 'Foster Wallace', 2005, 92, 343);

SELECT * FROM books;

-- STRING FUNCTIONS (BUILT-N)


-- CONCAT

SELECT CONCAT('h','e','l');

SELECT 'hel';

SELECT CONCAT('My',NULL,'QL'); -- CONCAT RETURNS NULL IF ANY ARGUMENT IS NULL.

-- CONCAT ('ANKA','MER'); It's not valid. It must start with SELECT.

-- CONCAT (column, anotherColumn)

SELECT CONCAT(author_fname, '!!!') FROM books;

SELECT CONCAT(author_fname, author_lname) FROM books;

SELECT CONCAT(author_fname, ' ', author_lname) FROM books; -- Column name was : CONCAT (author_fname, ' ', author_lname)

SELECT CONCAT(author_fname, ' ', author_lname) AS author_name FROM books; -- Column name now : author_name (better column name)

-- CONCAT_WS : Concat with separator

SELECT CONCAT_WS('-','hi','bye','lol'); -- 'hi-bye-lol'

SELECT CONCAT('-','hi','bye','lol'); -- '-hibyelol'

SELECT CONCAT_WS(' and ','cheese','bread', 'coffee', 'milk');

SELECT CONCAT_WS('-', title, author_fname, author_lname) FROM books;


-- SUBSTRING

-- SELECT SUBSTRING (column name, position, length);

SELECT SUBSTRING('Hello World', 1, 4); -- Hell

SELECT SUBSTRING('Hello World', 7); -- World

SELECT SUBSTRING('Hello World', -3); -- rld

SELECT SUBSTRING('Hello World', -2, 1); -- l

SELECT SUBSTRING('foobarbar' FROM 4); -- barbar

SELECT SUBSTRING('Hello World' FROM 4 FOR 8); -- lo World

SELECT SUBSTRING(title, 1, 15) FROM books;

-- SUBSTR is same as SUBSTRING
SELECT SUBSTR(author_lname, 1, 1) AS initial, author_lname FROM books; 


-- Combining String Functions

SELECT CONCAT(SUBSTR(title, 1, 10), '...') as short_title FROM books;

SELECT CONCAT(SUBSTR(author_fname, 1, 1), '.', SUBSTR(author_lname, 1, 1), '.') as author_initials FROM books;

-- REPLACE

-- SELECT REPLACE(str, from_str, to_str);

SELECT REPLACE('cheese bread coffee milk', ' ', ' and ');

SELECT REPLACE('I am Colt!', 'colt!', 'Mr. Yankee!'); -- 'I am Colt!' ---- > Case sensitive !

SELECT REPLACE('Hello World', 'Hell', '%$#@+&');

SELECT REPLACE(title, ' ', '-') FROM books;

-- REVERSE

SELECT REVERSE('Hello World');

SELECT REVERSE(author_fname) FROM books;

SELECT CONCAT('woof',REVERSE('woof'));

SELECT CONCAT(author_fname, REVERSE(author_fname)) FROM books;

-- CHAR_LENGTH

-- LENGTH is going to return a value in bytes.
-- CHAR_LENGTH tells us the number of characters.alter

SELECT CHAR_LENGTH('Hello World');

SELECT LENGTH('My World');

SELECT CHAR_LENGTH(title) as title_length, title FROM books;

SELECT CONCAT(author_lname, ' is ', CHAR_LENGTH(author_lname), ' characters long.') FROM books;



-- UPPER & LOWER

SELECT UPPER('Hello'); -- HELLO

SELECT UCASE('Hello'); -- HELLO : UCASE is same as  UPPER

SELECT LOWER('HELLO'); -- hello

SELECT LCASE('HELLO'); -- hello : LCASE is same as LOWER

SELECT UPPER(title) FROM books;

SELECT CONCAT('I LOVE ', UPPER(title), ' !!!') FROM books;

SELECT CONCAT('MY FAVORITE BOOK IS ', LOWER(title)) FROM books;


-- INSERT

-- INSERT(str, pos, len, new_str)

-- str → The original string.
-- pos → The position (1-based index) where replacement starts.
-- len → How many characters to remove.
-- new_str → The string to insert

-- NOTE : INSERT() is designed to modify a string in the middle or at a specific position, not to append something at the end. You should use CONCAT() instead.

SELECT INSERT('Hello Bobby', 6, 0, 'There '); -- 'HelloThere  Bobby'

SELECT INSERT('Hello Bobby', 6, 4, 'There'); -- 'HelloThereby'

SELECT INSERT('Hello Boby', 6, 6, 'There'); -- 'HelloThere'


-- LEFT

-- RETURNS the leftmost len characters from the string str, or NULL if any argument is NULL.

SELECT LEFT('foobarbar', 5); -- fooba

SELECT LEFT('omghahalol!', 3); -- omg

SELECT LEFT(author_lname, 1) FROM books;

-- RIGHT

-- RETURNS the rightmost len characters from the string str, or NULL if any argument is NULL.

SELECT RIGHT('omghahalol!', 4); -- lol!



-- TRIM 

-- It removes the leading and trailing spaces.

SELECT TRIM(' BOSTON   '); 

SELECT TRIM(' san antonio');

SELECT TRIM(LEADING '.' FROM '......san antonio...'); -- 'san antonio...'

SELECT TRIM(TRAILING '.' FROM '......san antonio...'); -- '......san antonio'

SELECT TRIM(BOTH '.' FROM '......san antonio...'); -- 'san antonio'


-- REPEAT
 
-- Returns a string consisting of the string str repeated count times. If count is less than 1, returns an empty string.

SELECT REPEAT('ha', 4); -- hahahaha 
	
    
-- STRING FUNCTON EXERCISE

-- "Why does my cat look at me with such hatred?" : REVERSE AND UPPER

SELECT REVERSE(UPPER('Why does my cat look at me with such hatred?'));

-- What does print out ? 

SELECT REPLACE(CONCAT('I', ' ', 'like', ' ', 'cats'), ' ', '-'); -- I-like-cats

-- Replace spaces in titles with '->'

SELECT REPLACE(title, ' ', '->') AS title FROM books;

-- Print out author_lname as forward and backward.

SELECT author_lname as forwards, REVERSE(author_lname) as backwards FROM books;

-- Print out  capitalized full name of the author 

SELECT UPPER(CONCAT_WS(' ', author_fname, author_lname)) AS full_name_in_caps FROM books;

-- Blurb

SELECT CONCAT(title, ' was released in ', released_year) AS blurb FROM books; 	

-- Title and each title's characters count

SELECT title, CHAR_LENGTH(title) AS 'character count' FROM books;

-- Short title, author and quantity

SELECT CONCAT(LEFT(title, 10), '...') AS short_title, CONCAT(author_lname, ',', author_fname) AS author, CONCAT(stock_quantity, ' in stock') AS quantity FROM books;