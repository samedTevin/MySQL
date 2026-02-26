CREATE DATABASE data_types;
USE data_types;

-- Revisiting Data Types

-- CHAR vs VARCHAR

-- Char has a fixed length
-- Char(3) -> Only 3 Characters Allowed

/*
The length of CHAR column is fixed to the length that you declare when you create the table.
The length can be any value from 0 to 255.
When CHAR values are stored, they are righ-padded with spaces to the specified length.
When CHAR values retrieved, trailing spaces are removed unless the PAD_CHAR_TO_FULL_LENGTH SQL mode is enabled.
*/

-- CHAR is faster for fixed length text : - State abbrevations: CA,NY - Yes/No Flags: Y/N,  - zip codes: 59715,94924
-- Otherwise USE VARCHAR!

CREATE TABLE friends (name VARCHAR(10));

INSERT INTO friends VALUES ('tom'), ('juan pablo'), ('james');

SELECT * FROM friends;


CREATE TABLE states (abbr CHAR(2));

INSERT INTO states VALUES ('CA'), ('NY');
INSERT INTO states VALUES ('X');
SELECT * FROM states;
 -- We have one character: X but our length is 2, so CHAR will add one space near to X. 
 -- But if we retrieve the data, we will see only 'X' not 'X '
 -- However, memory will store the 'space'
 
 -- Summary:
 
 -- CHAR(n) = fixed length, right-padded with spaces, takes up the full size in memory.
 -- CHAR(n) adds space in storage.
-- On retrieval, DB hides that space (trims it), so you don’t see it.

-- VARCHAR(n) = variable length, stores only the actual string length.
-- VARCHAR(n) does not pad spaces.
-- Retrieval shows exactly the same string.

INSERT INTO friends VALUES ('Micheal Bendorn Hamilton'); -- Error Code: 1406. Data too long for column 'name' at row 1

INSERT INTO states VALUES ('TUR'); -- Error Code: 1406. Data too long for column 'abbr' at row 1

-- CHAR(n):
-- - Fixed length
-- - Shorter values → padded with spaces
-- - Longer values → error (Data too long)

-- VARCHAR(n):
-- - Variable length
-- - Shorter values → stored as is
-- - Longer values → error (or truncated in old DBs)

-- SQL_MODE (MySQL):
-- - Default (modern MySQL) → STRICT_TRANS_TABLES enabled
-- - STRICT mode ON  → inserting too long data → ERROR
-- - STRICT mode OFF → inserting too long data → TRUNCATE with warning





-- INT, TINYINT, BIGINT etc.

-- Tinyint --- > 1 byte, Min unsigned value: 0 , Max unsigned value: 255, Min signed value: -128, Max signed value: 127
-- Smallint --- > 2 byte, Min unsigned value: 0 , Max unsigned value: 65535, Min signed value: -32768, Max signed value: 32767
-- Mediumint --- > 3 byte, Min unsigned value: 0 , Max unsigned value: 16777215, Min signed value: -128, Max signed value: 127
-- int --- > 4 byte, Min unsigned value: 0 , Max unsigned value: 255, Min signed value: -8388608, Max signed value: 8388607
-- Bigint --- > 8 byte, Min unsigned value: 0 , Max unsigned value: ...., Min signed value: -....., Max signed value: ....


CREATE TABLE student (teacher TINYINT);

INSERT INTO student VALUES (2), (7), (0);

INSERT INTO student VALUES (200); -- Error Code: 1264. Out of range value for column 'teacher' at row 1


INSERT INTO student VALUES (-3);


DROP TABLE student;

CREATE TABLE student (teacher TINYINT UNSIGNED); -- Only positive values are valid

INSERT INTO student VALUES (-3); -- Error Code: 1264. Out of range value for column 'teacher' at row 1

INSERT INTO student VALUES (90.0008); -- It accepts floating numbers but the number will be rounded up to the nearest integer
-- For example : 90.0008 is 90 

SELECT * FROM student;



-- DECIMAL
-- Allows us to store precise decimals

-- DECIMAL(x,y) ---> x is total number of digits (including y), y is digits after decimal

-- 999.99 ---> total : 5 digits, after decimal : 2 digits

CREATE TABLE products (price DECIMAL(5,2));

INSERT INTO products VALUES (4.50);

INSERT INTO products VALUES (456.99);

-- Total number of digit is not 5 or lower than 5
INSERT INTO products VALUES (9035,33); -- Error Code: 1136. Column count doesn't match value count at row 1

-- After decimal : 1 digit so MySQL throws error
INSERT INTO products VALUES (8347.1); -- Error Code: 1264. Out of range value for column 'price' at row 1

-- After decimal : 3 digits but MySQL rounds up to the nearest number
INSERT INTO products VALUES (5.026); -- 1 row(s) affected, 1 warning(s): 1265 Data truncated for column 'price' at row 1

SELECT * FROM products;

SHOW WARNINGS;

/*
# price
'4.50'
'4.50'
'456.99'
'5.03'
*/


-- FLOAT & DOUBLE:

-- - Store larger numbers using less space
-- - Faster for calculations
-- - BUT comes at the cost of precision (possible rounding errors)

-- FLOAT ---> 4 Bytes, Precision Issues : 7 digits
-- DOUBLE ---> 8 Bytes, Precision Issues : 15 digits

CREATE TABLE numbers (x FLOAT, y DOUBLE);

INSERT INTO numbers VALUES (1.123, 1.123);
INSERT INTO numbers VALUES (1.12345678, 1.12345678);
INSERT INTO numbers VALUES (1.12345678, 1.123456789876543234567);

SELECT * FROM numbers;

/*

# x,       y
'1.123', '1.123'
'1.12346', '1.12345678'
'1.12346', '1.1234567898765433'

*/


-- DATE & TIMES

-- DATE:
-- Values With a Date But No Time
-- 'YYYY-MM-DD' Format

-- TIME:
-- Values With a Time But No Date
-- 'HH:MM:SS' Format

-- DATETIME:
-- Values With a Date AND Time
-- 'YYYY-MM-DD HH:MM:SS' Format

CREATE TABLE people(
name VARCHAR(100),
birthdate DATE,
birthtime TIME,
birthdt DATETIME
);

INSERT INTO people VALUES('Elton','2000-12-25', '11:00:00', '2000-12-25 11:00:00');

INSERT INTO people VALUES('Lulu','1985-04-11', '9:45:10', '1985-04-11 9:45:10');

INSERT INTO people VALUES('Juan','2020-08-15', '23:59:00', '2020-08-15 23:59:00');

SELECT * FROM people;


-- CURDATE, CURTIME, & NOW

SELECT CURTIME(); -- Synonymms for CURRENT_TIME()

SELECT CURDATE(); -- Synonymms for CURRENT_DATE()

SELECT NOW(); -- Synonymms for CURRENT_TIMESTAMP()

INSERT INTO people VALUES('Hazel',CURDATE(),CURTIME(),NOW());



-- Date Functions


-- DAY()
-- Return the day
SELECT birthdate, DAY(birthdate) FROM people;  -- Synonymms for DAYOFMONTH()

-- DAYOFWEEK() 
-- Returns the weekday index for date ( 1= Sunday, 2=Monday, ...,7=Saturday)
SELECT birthdate, DAY(birthdate), DAYOFWEEK(birthdate) FROM people;

-- DAYOFYEAR()
-- Returns the day of the year for date, in the range 1 to 366.
SELECT birthdate, DAY(birthdate), DAYOFWEEK(birthdate), DAYOFYEAR(birthdate) FROM people;

-- MONTHNAME()
-- Return the name of month
SELECT birthdate, MONTHNAME(birthdate) FROM people;

-- WEEK()
-- Return the week number
SELECT birthdate, WEEK(birthdate) FROM people;

-- DAYNAME()
-- Return the name of day
SELECT birthdate, DAYNAME(birthdate) FROM people;

-- YEAR()
-- Return the year
SELECT name, MONTHNAME(birthdt), YEAR(birthdt) FROM people;

-- Note : All of these functions can be used with datetime


-- TIME functions

-- HOUR()
-- Return the hour
SELECT name, birthtime, HOUR(birthtime) FROM people;

-- MINUTE()
-- Return the minute
SELECT name, birthtime, MINUTE(birthtime) FROM people;

-- SECOND()
-- Return the second
SELECT name, birthtime, SECOND(birthtime) FROM people;

-- TIME & DATE : This functions extracts the information from datetime. Time gives full-time and Date gives the full-date
SELECT birthdt, TIME(birthdt), DATE(birthdt) FROM people;

-- Note : All of these functions can be used with datetime



-- FORMATTING DATES
-- MySQL stores DATE as YYYY-MM-DD and DATETIME as YYYY-MM-DD HH:MM:SS by default.
-- To change how they display, you use the DATE_FORMAT() function.

-- DATE_FORMAT(date, format)

-- %d	Day (2 digits)	11
-- %e	Day (1-2 digits)	1, 11
-- %m	Month (2 digits)	09
-- %c	Month (1-2 digits)	9, 12
-- %b	Abbreviated month name	Sep
-- %M	Full month name	September
-- %y	Year (2 digits)	25
-- %Y	Year (4 digits)	2025
-- %W	Full weekday name	Thursday
-- %a	Abbreviated weekday	Thu
-- %H	Hour (00–23)	14
-- %i	Minutes (00–59)	30
-- %s	Seconds (00–59)	05
-- %D	Day of the month with English suffix (st, nd, rd, th)	1st, 2nd, 3rd, 11th, 21st
-- %r	12-hour time format (hh:mm:ss AM/PM)	02:35:22 PM
-- %T 	24 hour time format (hh:mm:ss)          23:52:05

SELECT birthdate, DATE_FORMAT(birthdate, '%a %b %d') FROM people;

SELECT birthdt, DATE_FORMAT(birth_dt, '%H:%i') FROM people;

SELECT birthdt, DATE_FORMAT(birthdt, 'BORN ON: %r') FROM people;


-- TIME_FORMAT
-- Used to display a TIME or DATETIME value in a specific format.
-- Works like DATE_FORMAT(), but only for the time portion.
-- TIME_FORMAT(time, format)


-- %H	Hour (00–23)	14
-- %h or %I	Hour (01–12)	02
-- %i	Minutes (00–59)	35
-- %s or %S	Seconds (00–59)	22
-- %p    AM or PM 

SELECT birthdt, TIME_FORMAT(birthdt, 'Born at : %H:%i') FROM people;




-- DATE MATH

-- DATEDIFF (expr1, expr2)
-- Returns expr1- expr2 expressed as value in days from one date to the other.
-- expr1 and expr2 are date or date-time expressions.
-- Only the dates parts of the values are used in calculations.

SELECT birthdate, DATEDIFF(CURDATE(),birthdate) FROM people;

SELECT birthdate, DATEDIFF(CURDATE(),birthdt) FROM people;

SELECT birthdate, DATEDIFF(CURDATE(),birthtime) FROM people; -- Invalid, it will give zeros as DATEDIFF

-- DATE_ADD(date, INTERVAL expr unit)  & DATE_SUB(date, INTERVAL expr unit)

SELECT DATE_ADD(CURDATE(), INTERVAL 1 YEAR);

SELECT DATE_ADD(CURDATE(), INTERVAL 1 MONTH);

SELECT DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

SELECT DATE_SUB(NOW(), INTERVAL 1 SECOND);

SELECT birthdate, DATE_ADD(birthdate, INTERVAL 18 YEAR) FROM people;

-- DAY_SECOND => Format: D H:MM:SS, Example: '2 05:30:15' (2 days, 5 hours, 30 mins, 15 secs)
-- HOUR_SECOND => Format: H:MM:SS, Example: '05:30:15' (5 hours, 30 mins, 15 secs)
-- MINUTE_SECOND => Format: MM:SS, Example: '30:15' (30 mins, 15 secs)
-- DAY_MINUTE => Format: D H:MM, Example: '2 05:30' (2 days, 5 hours, 30 mins)


SELECT DATE_SUB(NOW(), INTERVAL '1:1' MINUTE_SECOND);

SELECT DATE_SUB(NOW(), INTERVAL '1 1:1:1' DAY_SECOND);

SELECT DATE_ADD(NOW(), INTERVAL '-1 10' DAY_HOUR);

-- For times we have same functions: TIMEDIFF(), ADDTIME(), SUBTIME()

SELECT TIMEDIFF(CURTIME(), '07:00:00');

-- Using math operators:

SELECT NOW() - INTERVAL 18 YEAR;

SELECT name, birthdate, birthdate + INTERVAL 21 YEAR FROM people;

SELECT name, birthdate, YEAR(birthdate + INTERVAL 21 YEAR) FROM people;




-- TIMESTAMPS

-- TIMESTAMP is similar to DATETIME
-- Differences: 
-- TIMESTAMP takes up less storage but it supports smaller range of dates ---> 1970-01-01 to 2038-01-19
-- DATETIME support 1000-01-01 to 9999:12:31

-- TIMESTAMP functions: CURRENT_TIMESTAMP() synonyms for NOW(), TIMESTAMPADD(), TIMESTAMPDIFF()

-- Use DATETIME when the value is fixed (birthdate, appointment).
-- Use TIMESTAMP when the value should auto-update or reflect time zone changes.



-- DEFAULT & ON UPDATE TIMESTAMPS

CREATE TABLE captions(
text VARCHAR(50),
created_at TIMESTAMP default CURRENT_TIMESTAMP
);

/*

-- Automatic  Initialization can be used on DATETIME

CREATE TABLE captions(
text VARCHAR(50),
created_at DATETIME default CURRENT_TIMESTAMP
);
*/

INSERT INTO captions (text) VALUES ('just me');

INSERT INTO captions (text) VALUES ('beautiful sunset');

SELECT * FROM captions;

CREATE TABLE captions2(
text VARCHAR(50),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 -- created_at column
    -- DEFAULT CURRENT_TIMESTAMP: 
    --   When a new row is inserted and no value is given, 
    --   it automatically sets the current date & time.
updated_at TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
 -- updated_at column
    -- ON UPDATE CURRENT_TIMESTAMP: 
    --   Whenever this row is updated, this column automatically
    --   updates to the current date & time.
);

/*
CREATE TABLE captions2(
text VARCHAR(50),
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE captions2(
text VARCHAR(50),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
*/

INSERT INTO captions2(text) VALUES('i love life!!');

UPDATE captions2 SET text = ' i love life!!!!!!';

SELECT * FROM captions2;

UPDATE captions2 SET text = ' i love life!!!!!!!!!';

SELECT * FROM captions2;




-- DATA TYPES EXERCISE

-- Print out current time
SELECT CURTIME();

-- Print out curent date
SELECT CURDATE();

-- Print out the current day of the week
SELECT DAYOFWEEK(CURDATE());
-- and The Day Name
SELECT DAYNAME(CURDATE());

-- Print out the current day and time using this format : mm/dd/yyyy
SELECT DATE_FORMAT(CURDATE(),'%m/%d/%Y');
-- and this format: January 2nd at 3:15
SELECT DATE_FORMAT(NOW(),'%M %D at %k:%i');

-- Create a tweets table that stores:
-- The tweet content
-- A Username
-- Time it was created

CREATE TABLE tweets(
tweet_content VARCHAR(180),
username VARCHAR(50),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Or NOW() : they are synonyms
);

INSERT INTO tweets (tweet_content, username) VALUES('this is my first tweet', 'john doe');

SELECT * FROM tweets;
